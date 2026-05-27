part of 'cosyvoice_onnx_datasource.dart';

Future<Float32List> _runTextEmbedding(
  OrtSession session,
  List<int> tokenIds,
) async {
  final inputTensor = await OrtValue.fromList(
    Int64List.fromList(tokenIds),
    [1, tokenIds.length],
  );
  final outputs = await session.run({'input_ids': inputTensor});
  await inputTensor.dispose();

  final embTensor = outputs['embeddings']!;
  final raw = await embTensor.asList();
  await embTensor.dispose();

  return Float32List.fromList(_flatten(raw));
}

Future<int> _getSpeechToken(
  OrtSession decoderSession,
  OrtValue hiddenTensor,
  int seqPos,
  SendPort mainSendPort, {
  bool sampling = false,
}) async {
  final raw = _flatten(await hiddenTensor.asList());
  final shape = hiddenTensor.shape;
  final hiddenDim = shape[2];
  final offset = seqPos * hiddenDim;

  final hiddenSlice = Float32List.fromList(
    raw.sublist(offset, offset + hiddenDim),
  );

  final inputTensor = await OrtValue.fromList(hiddenSlice, [1, 1, hiddenDim]);
  final outputs = await decoderSession.run({'hidden_state': inputTensor});
  await inputTensor.dispose();

  final logitsTensor = outputs['logits']!;
  final logits = _flatten(await logitsTensor.asList());
  await logitsTensor.dispose();

  if (!sampling) {
    double best = double.negativeInfinity;
    int bestIdx = 0;
    for (int i = 0; i < logits.length; i++) {
      if (logits[i] > best) {
        best = logits[i];
        bestIdx = i;
      }
    }
    return bestIdx.clamp(0, _kSpeechEos);
  }

  const temp = 0.8;
  final expLogits = logits.map((l) => math.exp(l / temp)).toList();
  final sum = expLogits.reduce((a, b) => a + b);
  final probs = expLogits.map((e) => e / sum).toList();

  double r = math.Random().nextDouble();
  double accum = 0.0;
  for (int i = 0; i < probs.length; i++) {
    accum += probs[i];
    if (r <= accum) return i.clamp(0, _kSpeechEos);
  }
  return logits.length - 1;
}



List<double> _flatten(dynamic list) {
  if (list is double) return [list];
  if (list is num) return [list.toDouble()];
  if (list is List) {
    final result = <double>[];
    for (var item in list) {
      result.addAll(_flatten(item));
    }
    return result;
  }
  return [];
}

// Swaps dim-1 and dim-2 of a rank-3 tensor: [b, T, mel] -> [b, mel, T].
Future<OrtValue> _transposeMel(OrtValue tensor) async {
  final data = _flatten(await tensor.asList());
  final s = tensor.shape; // [b, d1, d2]
  final out = Float32List(data.length);
  for (int b = 0; b < s[0]; b++) {
    for (int i = 0; i < s[1]; i++) {
      for (int j = 0; j < s[2]; j++) {
        out[b * s[2] * s[1] + j * s[1] + i] = data[b * s[1] * s[2] + i * s[2] + j];
      }
    }
  }
  return OrtValue.fromList(out, [s[0], s[2], s[1]]);
}

// Inverse Short-Time Fourier Transform.
// shape is the OrtValue shape: [batch, freqBins, nFrames] (PyTorch convention)
// or [batch, nFrames, freqBins] — auto-detected by which dim is smaller.
List<double> _istft(
  List<double> magnitude,
  List<double> phase,
  List<int> shape,
  SendPort port, {
  int nFft = 16,
  int hopLength = 4,
}) {
  if (shape.length < 3) {
    port.send('ISTFT: unexpected shape $shape, returning empty');
    return [];
  }

  // Auto-detect layout: dim that equals nFft//2+1 is the freq axis
  final freqBins = nFft ~/ 2 + 1; // 9
  final int nFrames;
  final bool freqFirst; // [batch, freq, time] vs [batch, time, freq]
  if (shape[1] == freqBins) {
    freqFirst = true;
    nFrames = shape[2];
  } else if (shape[2] == freqBins) {
    freqFirst = false;
    nFrames = shape[1];
  } else {
    // Unknown layout — log and guess freq-first
    port.send('ISTFT: shape $shape, freqBins=$freqBins — assuming freq-first');
    freqFirst = true;
    nFrames = shape[2];
  }
  port.send('ISTFT: nFrames=$nFrames freqBins=$freqBins freqFirst=$freqFirst');

  // Hann window
  final window = List.generate(nFft, (n) =>
      0.5 * (1.0 - math.cos(2.0 * math.pi * n / (nFft - 1))));

  final outputLen = (nFrames - 1) * hopLength + nFft;
  final output = Float64List(outputLen);
  final windowSum = Float64List(outputLen);

  for (int frame = 0; frame < nFrames; frame++) {
    // IDFT: x[n] = (1/nFft) * [ X[0] + 2*sum(k=1..N/2-1, mag[k]*cos(2pi*k*n/N+ph[k])) + X[N/2]*cos(pi*n+ph[N/2]) ]
    for (int n = 0; n < nFft; n++) {
      double val = 0.0;
      for (int k = 0; k < freqBins; k++) {
        final idx = freqFirst
            ? frame + k * nFrames   // [freq, time] flattened
            : frame * freqBins + k; // [time, freq] flattened
        final mag = magnitude[idx];
        final ph = phase[idx];
        final angle = 2.0 * math.pi * k * n / nFft + ph;
        // DC and Nyquist contribute once; others contribute twice (real symmetry)
        final weight = (k == 0 || k == freqBins - 1) ? 1.0 : 2.0;
        val += weight * mag * math.cos(angle);
      }
      final s = frame * hopLength + n;
      output[s] += (val / nFft) * window[n];
      windowSum[s] += window[n] * window[n];
    }
  }

  // Normalize overlap-add by window power sum
  return List.generate(outputLen, (i) =>
      windowSum[i] > 1e-8 ? output[i] / windowSum[i] : 0.0);
}

// CPU STFT matching torch.stft(center=True, onesided=True, periodic Hann window).
// Returns (data, shape=[1, 2*freqBins, nFrames]) — real bins first, then imag bins (rank-3).
(Float32List, List<int>) _computeStft(
  List<double> source, {
  int nFft = 16,
  int hopLength = 4,
}) {
  final padLen = nFft ~/ 2;

  // Reflect-pad: torch.nn.functional.pad with mode='reflect'
  final paddedLen = source.length + padLen * 2;
  final padded = Float64List(paddedLen);
  for (int i = 0; i < padLen; i++) {
    final srcIdx = padLen - i; // reflect left: signal[padLen], signal[padLen-1], ..., signal[1]
    padded[i] = srcIdx < source.length ? source[srcIdx] : 0.0;
  }
  for (int i = 0; i < source.length; i++) { padded[padLen + i] = source[i]; }
  for (int i = 0; i < padLen; i++) {
    final srcIdx = source.length - 2 - i; // reflect right
    padded[padLen + source.length + i] = srcIdx >= 0 ? source[srcIdx] : 0.0;
  }

  // Periodic Hann window: 0.5*(1 - cos(2*pi*k/N)), k in [0, N)
  final window = List.generate(nFft, (n) =>
      0.5 * (1.0 - math.cos(2.0 * math.pi * n / nFft)));

  final freqBins = nFft ~/ 2 + 1;
  final nFrames = (paddedLen - nFft) ~/ hopLength + 1;
  final out = Float32List(freqBins * nFrames * 2);

  for (int frame = 0; frame < nFrames; frame++) {
    final start = frame * hopLength;
    for (int k = 0; k < freqBins; k++) {
      double r = 0.0, im = 0.0;
      for (int n = 0; n < nFft; n++) {
        final x = padded[start + n] * window[n];
        final angle = 2.0 * math.pi * k * n / nFft;
        r += x * math.cos(angle);
        im -= x * math.sin(angle);
      }
      // Layout: [2*freqBins, nFrames] — real part in rows 0..freqBins-1, imag in rows freqBins..2*freqBins-1
      out[k * nFrames + frame] = r;
      out[(freqBins + k) * nFrames + frame] = im;
    }
  }

  return (out, [1, 2 * freqBins, nFrames]);
}

Future<OrtValue> _concatBatch2(OrtValue original) async {
  final data = _flatten(await original.asList());
  final shape = original.shape;
  final doubled = Float32List(data.length * 2);
  doubled.setAll(0, data);
  doubled.setAll(data.length, data);
  final newShape = List<int>.from(shape)..[0] = 2;
  return OrtValue.fromList(doubled, newShape);
}
