import 'package:my_japan_tools/core/database/database_helper.dart';
import 'package:my_japan_tools/domain/models/settings/settings_model.dart';
import 'package:my_japan_tools/domain/repositories/settings/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final DatabaseHelper _dbHelper;
  SettingsRepositoryImpl(this._dbHelper);

  @override
  Future<SettingsModel> getSettings() async {
    final map = await _dbHelper.getSettings();
    if (map == null) return const SettingsModel();
    
    return SettingsModel(
      openRouterApiKey: map['openrouter_api_key'],
      geminiApiKey: map['gemini_api_key'],
      nvidiaApiKey: map['nvidia_api_key'],
      groqApiKey: map['groq_api_key'],
      nvidiaModel: map['nvidia_model'] ?? '',
      geminiModel: map['gemini_model'] ?? 'gemini-2.0-flash',
      aiBaseUrl: map['ai_base_url'] ?? 'https://openrouter.ai/api/v1',
      openRouterBaseUrl: map['openrouter_base_url'] ?? 'https://openrouter.ai/api/v1',
      aiProvider: map['ai_provider'] ?? 'openrouter',
      aiModel: map['ai_model'] ?? 'gpt-4o-mini',
      useLocalModel: (map['use_local_model'] ?? 1) == 1,
      soundEnabled: (map['sound_enabled'] ?? 1) == 1,
      kokoroApiUrl: map['kokoro_api_url'] ?? '',
      kokoroVoice: map['kokoro_voice'] ?? 'jf_alpha',
      kokoroSpeed: (map['kokoro_speed'] as num?)?.toDouble() ?? 1.0,
      kokoroModel: map['kokoro_model'] ?? 'model_quantized.onnx',
      ttsEngine: map['tts_engine'] ?? 'kokoro',
    );
  }

  @override
  Future<void> saveSettings(SettingsModel settings) async {
    await _dbHelper.saveSettings({
      'openrouter_api_key': settings.openRouterApiKey,
      'gemini_api_key': settings.geminiApiKey,
      'nvidia_api_key': settings.nvidiaApiKey,
      'groq_api_key': settings.groqApiKey,
      'nvidia_model': settings.nvidiaModel,
      'gemini_model': settings.geminiModel,
      'ai_base_url': settings.aiBaseUrl,
      'openrouter_base_url': settings.openRouterBaseUrl,
      'ai_provider': settings.aiProvider,
      'ai_model': settings.aiModel,
      'use_local_model': settings.useLocalModel ? 1 : 0,
      'sound_enabled': settings.soundEnabled ? 1 : 0,
      'kokoro_api_url': settings.kokoroApiUrl,
      'kokoro_voice': settings.kokoroVoice,
      'kokoro_speed': settings.kokoroSpeed,
      'kokoro_model': settings.kokoroModel,
      'tts_engine': settings.ttsEngine,
    });
  }
}
