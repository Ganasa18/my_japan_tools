import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_model.freezed.dart';
part 'settings_model.g.dart';

@freezed
abstract class SettingsModel with _$SettingsModel {
  const factory SettingsModel({
    String? openRouterApiKey,
    String? geminiApiKey,
    String? nvidiaApiKey,
    String? groqApiKey,
    @Default('openrouter') String aiProvider,
    @Default('gpt-4o-mini') String aiModel,
    @Default('') String nvidiaModel,
    @Default('gemini-2.0-flash') String geminiModel,
    @Default(true) bool useLocalModel,
    @Default(true) bool soundEnabled,
    @Default('https://openrouter.ai/api/v1') String aiBaseUrl,
    @Default('https://openrouter.ai/api/v1') String openRouterBaseUrl,
    // TTS Engine selection
    @Default('kokoro') String ttsEngine, // "kokoro" | "cosyvoice" | "system"
    // Kokoro TTS settings
    @Default('') String kokoroApiUrl,   // e.g. "http://192.168.1.x:8880"
    @Default('jf_alpha') String kokoroVoice, // "jf_alpha" | "jm_kumo"
    @Default(1.0) double kokoroSpeed,
    @Default('model_quantized.onnx') String kokoroModel,
  }) = _SettingsModel;

  factory SettingsModel.fromJson(Map<String, dynamic> json) => _$SettingsModelFromJson(json);
}
