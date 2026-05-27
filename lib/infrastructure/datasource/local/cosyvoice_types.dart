part of 'cosyvoice_onnx_datasource.dart';

class _CosyVoiceTask {
  final String text;
  final String voice;
  final double speed;
  final Map<String, String> assetPaths;
  final SendPort replyPort;

  _CosyVoiceTask({
    required this.text,
    required this.voice,
    required this.speed,
    required this.assetPaths,
    required this.replyPort,
  });
}

const int _kSpeechEos = 6760;
const int _kMaxSpeechTokens = 100;
const int _kMaxValidSpeechTokens = 75; // stop early to avoid OOM from KV cache growth
const int _kLlmHiddenDim = 896; // Qwen2-0.5B
const int _kSpeakerDim = 192;   // CampPlus output
const int _kMelDim = 80;        // Mel spectrogram bins
const int _kSampleRate = 24000;
