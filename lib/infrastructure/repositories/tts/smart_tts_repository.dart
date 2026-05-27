import 'package:flutter/material.dart';
import 'package:kana_kit/kana_kit.dart';
import 'package:my_japan_tools/domain/repositories/settings/settings_repository.dart';
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/system_tts_datasource.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/kokoro_onnx_datasource.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/cosyvoice_onnx_datasource.dart';
import 'package:my_japan_tools/infrastructure/datasource/remote/kokoro_api_datasource.dart';
import 'package:my_japan_tools/infrastructure/services/kokoro_assets_manager.dart';
import 'package:my_japan_tools/infrastructure/services/cosyvoice_assets_manager.dart';
import 'package:my_japan_tools/utils/logger/logger.dart';

class SmartTtsRepository implements TtsRepository {
  final SettingsRepository _settingsRepo;
  final SystemTtsDatasource _systemTts = SystemTtsDatasource();
  final _kanaKit = const KanaKit();

  TtsRepository? _cachedEngine;
  String _cachedEngineKey = '';

  DateTime? _lastResolveTime;
  TtsRepository? _resolvedEngine;

  SmartTtsRepository(this._settingsRepo);

  Future<TtsRepository> _resolve() async {
    final settings = await _settingsRepo.getSettings();

    // Cache resolution for 30 seconds to avoid repeated HTTP checks for API engines
    // But ignore cache if the current resolved engine is just the fallback System TTS
    // OR if the engine type in settings has changed
    final currentEngineKey = settings.ttsEngine;
    if (_resolvedEngine != null &&
        _resolvedEngine != _systemTts &&
        _cachedEngineKey.split(':')[0] == currentEngineKey &&
        _lastResolveTime != null &&
        DateTime.now().difference(_lastResolveTime!) < const Duration(seconds: 30)) {
      return _resolvedEngine!;
    }
    debugPrint("TTS RESOLVE: Current Engine = ${settings.ttsEngine}");

    // Always update system TTS rate for mixed-language support
    await _systemTts.setSpeechRate(settings.kokoroSpeed);

    // 0. Manual System Overide
    if (settings.ttsEngine == 'system') {
      _resolvedEngine = _systemTts;
      _lastResolveTime = DateTime.now();
      return _systemTts;
    }

    // 1. Try CosyVoice if selected and ready
    if (settings.ttsEngine == 'cosyvoice') {
      final ready = await CosyVoiceAssetsManager.isEngineReady();
      debugPrint("TTS RESOLVE: CosyVoice Ready Check = $ready");
      if (ready) {
        final key = 'cosyvoice:${settings.kokoroSpeed}';
        if (_cachedEngine is CosyVoiceOnnxDatasource && _cachedEngineKey == key) {
          _resolvedEngine = _cachedEngine;
          _lastResolveTime = DateTime.now();
          return _resolvedEngine!;
        }
        _cachedEngine = CosyVoiceOnnxDatasource(speed: settings.kokoroSpeed);
        _cachedEngineKey = key;
        _resolvedEngine = _cachedEngine;
        _lastResolveTime = DateTime.now();
        return _resolvedEngine!;
      }
    }

    // 2. Try Kokoro (Default/Selected)
    if (settings.ttsEngine == 'kokoro' || settings.ttsEngine == 'cosyvoice') {
      // Try On-Device Kokoro first
      final localReady = await KokoroAssetsManager.isModelReady(settings.kokoroModel);
      if (localReady) {
        final key = 'onnx:${settings.kokoroModel}:${settings.kokoroVoice}:${settings.kokoroSpeed}';
        if (_cachedEngine is KokoroOnnxDatasource && _cachedEngineKey == key) {
          _resolvedEngine = _cachedEngine;
          _lastResolveTime = DateTime.now();
          return _resolvedEngine!;
        }
        _cachedEngine = KokoroOnnxDatasource(
          voice: settings.kokoroVoice,
          speed: settings.kokoroSpeed,
          modelName: settings.kokoroModel,
        );
        _cachedEngineKey = key;
        _resolvedEngine = _cachedEngine;
        _lastResolveTime = DateTime.now();
        return _resolvedEngine!;
      }

      // Fallback to Kokoro API
      if (settings.kokoroApiUrl.isNotEmpty) {
        final key = 'api:${settings.kokoroApiUrl}:${settings.kokoroVoice}:${settings.kokoroSpeed}';
        if (_cachedEngine is KokoroApiDatasource && _cachedEngineKey == key) {
          _resolvedEngine = _cachedEngine;
          _lastResolveTime = DateTime.now();
          return _resolvedEngine!;
        }
        final kokoroApi = KokoroApiDatasource(
          baseUrl: settings.kokoroApiUrl,
          voice: settings.kokoroVoice,
          speed: settings.kokoroSpeed,
        );
        if (await kokoroApi.isModelReady()) {
          _cachedEngine = kokoroApi;
          _cachedEngineKey = key;
          _resolvedEngine = _cachedEngine;
          _lastResolveTime = DateTime.now();
          return _resolvedEngine!;
        }
      }
    }

    // 3. Final fallback to System TTS
    _resolvedEngine = _systemTts;
    _lastResolveTime = DateTime.now();
    return _systemTts;
  }

  static String _cleanForTts(String text, bool isJapanese, bool smooth) {
    if (isJapanese) {
      if (smooth) {
        // Keep periods/commas for pauses in Japanese
        return text
            .replaceAll(RegExp(r'[「」『』【】〔〕（）〜～]'), '')
            .replaceAll(RegExp(r'[！？!?]'), '.')
            .trim();
      } else {
        // Aggressive cleaning for quizzes
        return text
            .replaceAll(RegExp(r'[「」『』【】〔〕（）。、！？…・〜～]'), '')
            .replaceAll(RegExp(r'''[!?,.;:'"()\[\]{}<>@#$%^&*+=|/\\`~\-]'''), '')
            .trim();
      }
    } else {
      // Indonesian/Latin cleaning: Remove punctuation that causes engines to speak the symbol name
      // Replace with space to maintain timing/pause.
      return text
          .replaceAll(RegExp(r'[！？!?.;:。、]'), ' ')
          .replaceAll(RegExp(r'''['"()\[\]{}<>@#$%^&*+=|/\\`~\-]'''), '')
          .trim();
    }
  }
  /// Convert Japanese grammatical particles to their spoken pronunciation.
  static String _adjustParticles(String text) {
    return text
        .replaceAll('は', 'わ')
        .replaceAll('を', 'お')
        .replaceAll('へ', 'え');
  }

  // Split text into (segmentText, isJapanese) pairs.
  // We only switch language when we see a strong indicator (Kana/Kanji vs Latin).
  // Spaces and punctuation stay with the current segment to avoid extra TTS calls.
  List<(String, bool)> _splitByLanguage(String text) {
    final segments = <(String, bool)>[];
    if (text.isEmpty) return segments;

    final buffer = StringBuffer();
    bool isCurrentJp = false;
    bool hasMode = false;

    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      
      // Check for strong indicators
      final bool isStrongJp = _kanaKit.isKana(char) || _kanaKit.isKanji(char);
      final bool isStrongLatin = RegExp(r'[a-zA-Z]').hasMatch(char);

      if (!hasMode) {
        if (isStrongJp) {
          isCurrentJp = true;
          hasMode = true;
        } else if (isStrongLatin) {
          isCurrentJp = false;
          hasMode = true;
        }
      } else {
        // Switch mode only on strong opposing indicator
        if (isCurrentJp && isStrongLatin) {
          final part = buffer.toString().trim();
          if (part.isNotEmpty) segments.add((part, true));
          buffer.clear();
          isCurrentJp = false;
        } else if (!isCurrentJp && isStrongJp) {
          final part = buffer.toString().trim();
          if (part.isNotEmpty) segments.add((part, false));
          buffer.clear();
          isCurrentJp = true;
        }
      }
      buffer.write(char);
    }

    final part = buffer.toString().trim();
    if (part.isNotEmpty) segments.add((part, isCurrentJp));
    return segments;
  }

  // Merge consecutive segments of the same type so spaces don't cause extra TTS calls
  List<(String, bool)> _mergeSegments(List<(String, bool)> raw) {
    final merged = <(String, bool)>[];
    for (final seg in raw) {
      if (merged.isNotEmpty && merged.last.$2 == seg.$2) {
        // No space for Japanese, space for Latin languages
        final separator = seg.$2 ? '' : ' ';
        merged[merged.length - 1] = ('${merged.last.$1}$separator${seg.$1}', seg.$2);
      } else {
        merged.add(seg);
      }
    }
    return merged;
  }

  @override
  Future<void> speak(String text, {String voice = 'ja-JP', bool smooth = false}) async {
    AppLogger.debug('SmartTtsRepository: Requesting sound (smooth=$smooth) for text: "${text.length > 50 ? '${text.substring(0, 50)}...' : text}"');
    final adjusted = _adjustParticles(text);
    final segments = _mergeSegments(_splitByLanguage(adjusted));

    // Pure non-Japanese → system TTS id-ID
    if (segments.every((s) => !s.$2)) {
      debugPrint("TTS: Non-Japanese text, using System TTS (id-ID)");
      await _systemTts.speak(adjusted, voice: 'id-ID', smooth: smooth);
      return;
    }

    TtsRepository japaneseEngine = _systemTts;
    String kokoroVoice = 'ja-JP';
    try {
      japaneseEngine = await _resolve();
      final settings = await _settingsRepo.getSettings();
      if ((japaneseEngine is KokoroOnnxDatasource || japaneseEngine is KokoroApiDatasource) &&
          (voice.contains('-') || voice == 'ja-JP')) {
        kokoroVoice = settings.kokoroVoice;
      } else {
        kokoroVoice = voice;
      }
      debugPrint("TTS: ${segments.length} segment(s), Japanese engine: ${japaneseEngine.runtimeType}");
    } catch (e) {
      debugPrint("TTS: Failed to resolve Japanese engine, fallback ja-JP: $e");
    }

    for (final segment in segments) {
      final isJapanese = segment.$2;
      final segText = SmartTtsRepository._cleanForTts(segment.$1, isJapanese, smooth);
      
      if (segText.isEmpty) continue;
      
      if (isJapanese) {
        try {
          await japaneseEngine.speak(segText, voice: kokoroVoice, smooth: smooth);
        } catch (e) {
          debugPrint("TTS: Japanese segment failed, fallback: $e");
          await _systemTts.speak(segText, voice: 'ja-JP', smooth: smooth);
        }
      } else {
        await _systemTts.speak(segText, voice: 'id-ID', smooth: smooth);
      }
    }
  }


  @override
  Future<bool> isModelReady() async {
    final settings = await _settingsRepo.getSettings();
    if (settings.ttsEngine == 'cosyvoice') {
      return await CosyVoiceAssetsManager.isEngineReady();
    }
    final localReady = await KokoroAssetsManager.isModelReady(
      settings.kokoroModel,
    );
    if (localReady) return true;

    if (settings.kokoroApiUrl.isNotEmpty) {
      final api = KokoroApiDatasource(
        baseUrl: settings.kokoroApiUrl,
        voice: settings.kokoroVoice,
        speed: settings.kokoroSpeed,
      );
      return api.isModelReady();
    }
    return false;
  }

  @override
  Future<void> stop() async => _systemTts.stop();

  @override
  Future<void> downloadModel() async {
    final settings = await _settingsRepo.getSettings();
    await KokoroAssetsManager.downloadModel(settings.kokoroModel);
  }
}
