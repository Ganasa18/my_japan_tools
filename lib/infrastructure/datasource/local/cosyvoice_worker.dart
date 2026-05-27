part of 'cosyvoice_onnx_datasource.dart';

void _inferenceWorker((RootIsolateToken, SendPort) args) async {
  final (token, mainSendPort) = args;
  BackgroundIsolateBinaryMessenger.ensureInitialized(token);

  final workerPort = ReceivePort();
  mainSendPort.send(workerPort.sendPort);

  final ort = OnnxRuntime();

  // ── Persistent small sessions (loaded once, kept between calls) ──────────
  // Combined size ~110 MB — safe to keep in memory permanently.
  OrtSession? llmDecoderSession;    // 12 MB
  OrtSession? llmSpeechEmbSession;  // 12 MB
  OrtSession? flowEmbSession;       //  1 MB
  OrtSession? flowPreLookaheadSession; // 1 MB
  OrtSession? flowSpeakerProjSession;  // ~0 MB
  OrtSession? hiftF0Session;        // 13 MB
  OrtSession? hiftDecoderSession;   // 70 MB
  CosyVoiceTokenizer? tokenizer;

  // ── Large sequential sessions (loaded per-call, closed immediately after) ─
  // Never all in memory at the same time.
  OrtSession? textEmbSession;   // 544 MB — closed after text embedding
  OrtSession? llmInitSession;   // 717 MB — closed after KV-cache init
  OrtSession? llmDecSession;    // 717 MB — closed after AR loop
  OrtSession? flowSession;      // 664 MB — closed after flow Euler loop
  OrtSession? hiftSession;      // 259 MB — closed after source generation

  await for (final message in workerPort) {
    if (message is! _CosyVoiceTask) {
      if (message == 'dispose') {
        await llmDecoderSession?.close();
        await llmSpeechEmbSession?.close();
        await flowEmbSession?.close();
        await flowPreLookaheadSession?.close();
        await flowSpeakerProjSession?.close();
        await hiftF0Session?.close();
        await hiftDecoderSession?.close();
        await textEmbSession?.close();
        await llmInitSession?.close();
        await llmDecSession?.close();
        await flowSession?.close();
        await hiftSession?.close();
        Isolate.current.kill();
      }
      continue;
    }

    try {
      // ── 0. Lazy load persistent small models (once) ──────────────────────
      if (tokenizer == null) {
        mainSendPort.send('Loading models...');
        llmDecoderSession    = await ort.createSession(message.assetPaths['llm_decoder']!);
        llmSpeechEmbSession  = await ort.createSession(message.assetPaths['llm_speech_embedding']!);
        flowEmbSession       = await ort.createSession(message.assetPaths['flow_embedding']!);
        flowPreLookaheadSession = await ort.createSession(message.assetPaths['flow_pre_lookahead']!);
        flowSpeakerProjSession  = await ort.createSession(message.assetPaths['flow_speaker_projection']!);
        hiftF0Session        = await ort.createSession(message.assetPaths['hift_f0']!);
        hiftDecoderSession   = await ort.createSession(message.assetPaths['hift_decoder']!);
        _logSessionSchemas(mainSendPort, null, null, null,
            llmDecoderSession, llmSpeechEmbSession,
            flowEmbSession, flowPreLookaheadSession, flowSpeakerProjSession,
            null, hiftF0Session, null, hiftDecoderSession, null);
        tokenizer = await CosyVoiceTokenizer.load(
          vocabPath: message.assetPaths['vocab']!,
          mergesPath: message.assetPaths['merges']!,
        );
        mainSendPort.send('Models loaded.');
      }

      // ── 1. Tokenize ──────────────────────────────────────────────────────
      // Persistent sessions were set inside `if (tokenizer == null)` and never
      // nulled — use '!' once here, then work with non-nullable locals throughout.
      final tok        = tokenizer;
      final llmDec_    = llmDecoderSession!;
      final speechEmb_ = llmSpeechEmbSession!;
      final flowEmb_   = flowEmbSession!;
      final flowPre_   = flowPreLookaheadSession!;
      final flowSpk_   = flowSpeakerProjSession!;
      final hiftF0_    = hiftF0Session!;
      final hiftDec_   = hiftDecoderSession!;

      final textTokens = tok.encode(message.text);
      mainSendPort.send('TEXT TOKENS (${textTokens.length}): $textTokens');

      // ── 2. Text Embedding  (+544 MB, freed immediately after) ────────────
      final textEmb = textEmbSession ??= await ort.createSession(message.assetPaths['text_embedding']!);
      final textEmbeds = await _runTextEmbedding(textEmb, textTokens);
      await textEmb.close(); textEmbSession = null; // 544 MB freed

      // ── 3. LLM Initial: seed KV cache  (+717 MB, freed after init) ───────
      final llmInit = llmInitSession ??= await ort.createSession(message.assetPaths['llm_initial']!);
      final ctxLen = textTokens.length;
      final attMask = Float32List(ctxLen)..fillRange(0, ctxLen, 1.0);
      final inputsEmbedsTensor = await OrtValue.fromList(textEmbeds, [1, ctxLen, _kLlmHiddenDim]);
      final attMaskTensor = await OrtValue.fromList(attMask, [1, ctxLen]);
      final initOutputs = await llmInit.run({
        'inputs_embeds': inputsEmbedsTensor,
        'attention_mask': attMaskTensor,
      });
      await inputsEmbedsTensor.dispose();
      await attMaskTensor.dispose();
      await llmInit.close(); llmInitSession = null; // 717 MB freed

      final hiddenStates = initOutputs['hidden_states']!;
      OrtValue pastKV = initOutputs['past_key_values']!;

      // ── 4. Autoregressive speech token generation  (+717 MB, freed after) ─
      final llmDec = llmDecSession ??= await ort.createSession(message.assetPaths['llm_decode']!);
      final speechTokens = <int>[];
      int nextToken = await _getSpeechToken(
        llmDec_, hiddenStates, ctxLen - 1, mainSendPort, sampling: true,
      );
      await hiddenStates.dispose();

      int repeatCount = 0;
      int lastToken = -1;

      for (int step = 0; step < _kMaxSpeechTokens; step++) {
        if (nextToken == _kSpeechEos) break;
        if (nextToken == lastToken) {
          if (++repeatCount > 20) {
            mainSendPort.send('DEBUG: Force stop — repetition at step $step');
            break;
          }
        } else {
          repeatCount = 0;
          lastToken = nextToken;
        }
        if (nextToken < 4096) {
          speechTokens.add(nextToken);
          if (speechTokens.length >= _kMaxValidSpeechTokens) break;
        }

        final tokenTensor = await OrtValue.fromList(Int64List.fromList([nextToken]), [1, 1]);
        final embOut = await speechEmb_.run({'token': tokenTensor});
        await tokenTensor.dispose();

        final maskTensor = await OrtValue.fromList(Float32List.fromList([1.0]), [1, 1]);
        final decOutputs = await llmDec.run({
          'inputs_embeds': embOut['embedded']!,
          'attention_mask': maskTensor,
          'past_key_values': pastKV,
        });
        await (embOut['embedded'] as OrtValue).dispose();
        await maskTensor.dispose();
        await pastKV.dispose();

        final decHidden = decOutputs['hidden_states']!;
        pastKV = decOutputs['new_past_key_values']!;
        nextToken = await _getSpeechToken(llmDec_, decHidden, 0, mainSendPort, sampling: true);
        await decHidden.dispose();

        if (step % 50 == 0) mainSendPort.send('LLM step $step, token: $nextToken');
      }
      await pastKV.dispose();
      await llmDec.close(); llmDecSession = null; // 717 MB freed
      mainSendPort.send('SPEECH TOKENS (${speechTokens.length}): $speechTokens');

      if (speechTokens.isEmpty) {
        message.replyPort.send(<double>[]);
        continue;
      }

      // ── 5. Speaker projection ────────────────────────────────────────────
      final speakerEmbData = Float32List(_kSpeakerDim); // zero = neutral speaker
      final speakerEmbTensor = await OrtValue.fromList(speakerEmbData, [1, _kSpeakerDim]);
      final spkProjOut = await flowSpk_.run({'embedding': speakerEmbTensor});
      await speakerEmbTensor.dispose();
      final projectedSpk = spkProjOut['projected']!;
      mainSendPort.send('DEBUG: Projected Spk shape: ${projectedSpk.shape}');

      // ── 6. Flow embedding & pre-lookahead ────────────────────────────────
      final speechTokenTensor = await OrtValue.fromList(
        Int64List.fromList(speechTokens), [1, speechTokens.length],
      );
      final flowEmbOut = await flowEmb_.run({'token': speechTokenTensor});
      final mu = flowEmbOut['embedded']!;
      final preLookOut = await flowPre_.run({'token_embedded': mu});
      final muRaw = preLookOut['h']!;
      await speechTokenTensor.dispose();

      // FLOW_PRE outputs [1, T_up, 80] (time-first); flow.onnx expects [batch, 80, T]
      mainSendPort.send('DEBUG: muRaw shape: ${muRaw.shape}');
      final muProcessed = await _transposeMel(muRaw); // [1, 80, T_up]
      await muRaw.dispose();

      // ── 7. Flow decoder: 10-step Euler with CFG  (+664 MB, freed after) ───
      final flow = flowSession ??= await ort.createSession(message.assetPaths['flow']!);
      const tSteps = 10;
      const cfgStrength = 1.2;
      final tLen = muProcessed.shape[2]; // T_up = 2 × N_tokens

      final xData = Float32List(tLen * _kMelDim);
      final rng = math.Random();
      for (int i = 0; i < xData.length; i++) {
        double u1 = rng.nextDouble();
        if (u1 < 1e-9) u1 = 1e-9;
        final u2 = rng.nextDouble();
        xData[i] = math.sqrt(-2.0 * math.log(u1)) * math.cos(2.0 * math.pi * u2);
      }

      OrtValue x = await OrtValue.fromList(xData, [1, _kMelDim, tLen]);
      final maskData = Float32List(tLen)..fillRange(0, tLen, 1.0);
      OrtValue mask = await OrtValue.fromList(maskData, [1, 1, tLen]);

      for (int i = 0; i < tSteps; i++) {
        final tVal = 1.0 - (i / tSteps);
        final tTensor = await OrtValue.fromList(Float32List.fromList([tVal, tVal]), [2]);
        final x2    = await _concatBatch2(x);
        final mask2 = await _concatBatch2(mask);
        final mu2   = await _concatBatch2(muProcessed);
        final cond2 = await _concatBatch2(muProcessed);
        final spks2 = await _concatBatch2(projectedSpk);

        final flowOutputs = await flow.run({
          'x': x2, 'mask': mask2, 'mu': mu2, 't': tTensor, 'spks': spks2, 'cond': cond2,
        });
        await x2.dispose(); await mask2.dispose(); await mu2.dispose();
        await cond2.dispose(); await spks2.dispose(); await tTensor.dispose();

        final estRaw = _flatten(await flowOutputs['estimator_out']!.asList());
        await flowOutputs['estimator_out']!.dispose();

        final currentX = _flatten(await x.asList());
        final newXData = Float32List(currentX.length);
        const stepSize = 1.0 / tSteps;
        final half = estRaw.length ~/ 2;
        for (int j = 0; j < half; j++) {
          final condV = estRaw[j];
          final uncondV = estRaw[j + half];
          newXData[j] = currentX[j] - (condV + cfgStrength * (condV - uncondV)) * stepSize;
        }
        await x.dispose();
        x = await OrtValue.fromList(newXData, [1, _kMelDim, tLen]);
        if (i % 3 == 0) mainSendPort.send('Flow step $i/$tSteps');
      }
      await flow.close(); flowSession = null; // 664 MB freed

      // ── 8. HiFT vocoder ──────────────────────────────────────────────────
      mainSendPort.send('DEBUG: flow x shape: ${x.shape}');

      final f0Out = await hiftF0_.run({'mel': x});
      final f0Raw = f0Out['f0']!;
      mainSendPort.send('DEBUG: f0 shape: ${f0Raw.shape}');
      final f0Data = _flatten(await f0Raw.asList());
      await f0Raw.dispose();
      final f0 = await OrtValue.fromList(Float32List.fromList(f0Data), [1, 1, f0Data.length]);

      // Load hift source generator (+259 MB), freed immediately after
      final hift = hiftSession ??= await ort.createSession(message.assetPaths['hift']!);
      final sourceOut = await hift.run({'f0': f0});
      await f0.dispose();
      await hift.close(); hiftSession = null; // 259 MB freed
      final source = sourceOut['source']!;
      mainSendPort.send('DEBUG: source shape: ${source.shape}');

      // CPU STFT: source waveform → [1, 18, nFrames] for hift_decoder
      final sourceData = _flatten(await source.asList());
      await source.dispose();
      final (stftData, stftShape) = _computeStft(sourceData);
      mainSendPort.send('DEBUG: source_stft shape: $stftShape');
      final sourceStftTensor = await OrtValue.fromList(stftData, stftShape);

      final hiftOut = await hiftDec_.run({'mel': x, 'source_stft': sourceStftTensor});
      await sourceStftTensor.dispose();
      final magTensor   = hiftOut['magnitude']!;
      final phaseTensor = hiftOut['phase']!;
      mainSendPort.send('HIFT_DEC shapes: mag=${magTensor.shape}, phase=${phaseTensor.shape}');
      final magData   = _flatten(await magTensor.asList());
      final phaseData = _flatten(await phaseTensor.asList());
      final audio = _istft(magData, phaseData, magTensor.shape, mainSendPort);

      await x.dispose();
      await mask.dispose();
      await magTensor.dispose();
      await phaseTensor.dispose();
      await projectedSpk.dispose();
      await mu.dispose();
      await muProcessed.dispose();

      mainSendPort.send('Vocoder done. Audio samples: ${audio.length}');
      message.replyPort.send(audio);
    } catch (e, stack) {
      mainSendPort.send('PIPELINE ERROR: $e');
      mainSendPort.send(stack.toString());
      message.replyPort.send(<double>[]);
    }
  }
}

void _logSessionSchemas(
  SendPort port,
  OrtSession? textEmb,
  OrtSession? llmInit,
  OrtSession? llmDec,
  OrtSession? llmDecoder,
  OrtSession? llmSpeechEmb,
  OrtSession? flowEmb,
  OrtSession? flowPre,
  OrtSession? flowSpkProj,
  OrtSession? flow,
  OrtSession? hiftF0,
  OrtSession? hift,
  OrtSession? hiftDec,
  OrtSession? speechTok,
) {
  port.send('DEBUG: TEXT_EMB: ${textEmb?.inputNames} -> ${textEmb?.outputNames}');
  port.send('DEBUG: LLM_INIT: ${llmInit?.inputNames} -> ${llmInit?.outputNames}');
  port.send('DEBUG: LLM_DEC: ${llmDec?.inputNames} -> ${llmDec?.outputNames}');
  port.send('DEBUG: LLM_DECODER: ${llmDecoder?.inputNames} -> ${llmDecoder?.outputNames}');
  port.send('DEBUG: LLM_SPEECH_EMB: ${llmSpeechEmb?.inputNames} -> ${llmSpeechEmb?.outputNames}');
  port.send('DEBUG: FLOW_EMB: ${flowEmb?.inputNames} -> ${flowEmb?.outputNames}');
  port.send('DEBUG: FLOW_PRE: ${flowPre?.inputNames} -> ${flowPre?.outputNames}');
  port.send('DEBUG: FLOW_SPK_PROJ: ${flowSpkProj?.inputNames} -> ${flowSpkProj?.outputNames}');
  port.send('DEBUG: FLOW: ${flow?.inputNames} -> ${flow?.outputNames}');
  port.send('DEBUG: HIFT_F0: ${hiftF0?.inputNames} -> ${hiftF0?.outputNames}');
  port.send('DEBUG: HIFT: ${hift?.inputNames} -> ${hift?.outputNames}');
  port.send('DEBUG: HIFT_DEC: ${hiftDec?.inputNames} -> ${hiftDec?.outputNames}');
  port.send('DEBUG: SPEECH_TOK: ${speechTok?.inputNames} -> ${speechTok?.outputNames}');
}
