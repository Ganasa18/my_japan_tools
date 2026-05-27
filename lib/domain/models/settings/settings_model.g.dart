// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SettingsModel _$SettingsModelFromJson(Map<String, dynamic> json) =>
    _SettingsModel(
      openRouterApiKey: json['openRouterApiKey'] as String?,
      geminiApiKey: json['geminiApiKey'] as String?,
      nvidiaApiKey: json['nvidiaApiKey'] as String?,
      groqApiKey: json['groqApiKey'] as String?,
      aiProvider: json['aiProvider'] as String? ?? 'openrouter',
      aiModel: json['aiModel'] as String? ?? 'gpt-4o-mini',
      nvidiaModel: json['nvidiaModel'] as String? ?? '',
      geminiModel: json['geminiModel'] as String? ?? 'gemini-2.0-flash',
      useLocalModel: json['useLocalModel'] as bool? ?? true,
      soundEnabled: json['soundEnabled'] as bool? ?? true,
      aiBaseUrl: json['aiBaseUrl'] as String? ?? 'https://openrouter.ai/api/v1',
      openRouterBaseUrl:
          json['openRouterBaseUrl'] as String? ??
          'https://openrouter.ai/api/v1',
      ttsEngine: json['ttsEngine'] as String? ?? 'kokoro',
      kokoroApiUrl: json['kokoroApiUrl'] as String? ?? '',
      kokoroVoice: json['kokoroVoice'] as String? ?? 'jf_alpha',
      kokoroSpeed: (json['kokoroSpeed'] as num?)?.toDouble() ?? 1.0,
      kokoroModel: json['kokoroModel'] as String? ?? 'model_quantized.onnx',
    );

Map<String, dynamic> _$SettingsModelToJson(_SettingsModel instance) =>
    <String, dynamic>{
      'openRouterApiKey': instance.openRouterApiKey,
      'geminiApiKey': instance.geminiApiKey,
      'nvidiaApiKey': instance.nvidiaApiKey,
      'groqApiKey': instance.groqApiKey,
      'aiProvider': instance.aiProvider,
      'aiModel': instance.aiModel,
      'nvidiaModel': instance.nvidiaModel,
      'geminiModel': instance.geminiModel,
      'useLocalModel': instance.useLocalModel,
      'soundEnabled': instance.soundEnabled,
      'aiBaseUrl': instance.aiBaseUrl,
      'openRouterBaseUrl': instance.openRouterBaseUrl,
      'ttsEngine': instance.ttsEngine,
      'kokoroApiUrl': instance.kokoroApiUrl,
      'kokoroVoice': instance.kokoroVoice,
      'kokoroSpeed': instance.kokoroSpeed,
      'kokoroModel': instance.kokoroModel,
    };
