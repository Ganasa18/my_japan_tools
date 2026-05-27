import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';

class SystemTtsDatasource implements TtsRepository {
  final FlutterTts _tts = FlutterTts();
  bool _voiceSelected = false;

  SystemTtsDatasource() {
    _initTts();
  }

  Future<void> _initTts() async {
    // Try Google Neural TTS engine first (WaveNet quality on high-end Android)
    try {
      await _tts.setEngine('com.google.android.tts');
    } catch (_) {}

    await _tts.setLanguage("ja-JP");
    await _tts.setSpeechRate(0.52);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.1); // slightly higher = more natural female Japanese voice
    await _tts.awaitSpeakCompletion(true);

    await _selectBestJapaneseVoice();
  }

  // Picks the highest-quality Japanese voice available on the device.
  // On Snapdragon 8 Elite / Dimensity 9400, Google WaveNet voices (quality=400)
  // or Samsung Neural TTS voices are typically available.
  Future<void> _selectBestJapaneseVoice() async {
    if (_voiceSelected) return;
    try {
      final raw = await _tts.getVoices;
      final voices = raw as List?;
      if (voices == null || voices.isEmpty) return;

      Map? bestVoice;
      int bestQuality = 0;

      for (final v in voices) {
        final map = v as Map?;
        if (map == null) continue;
        final locale = (map['locale'] ?? map['language'])?.toString() ?? '';
        if (!locale.toLowerCase().startsWith('ja')) continue;
        final quality = int.tryParse(map['quality']?.toString() ?? '0') ?? 0;
        final name = map['name']?.toString() ?? '';

        // Network/WaveNet voices report quality=400; embedded report 300.
        // Prefer the highest quality; break ties by preferring "network" in name.
        if (quality > bestQuality ||
            (quality == bestQuality && name.contains('network'))) {
          bestQuality = quality;
          bestVoice = map;
        }
      }

      if (bestVoice != null) {
        await _tts.setVoice({
          'name': bestVoice['name'].toString(),
          'locale': (bestVoice['locale'] ?? bestVoice['language']).toString(),
        });
        _voiceSelected = true;
        debugPrint('TTS: Selected Japanese voice: ${bestVoice['name']} (quality: $bestQuality)');
      }
    } catch (e) {
      debugPrint('TTS: Voice selection failed: $e');
    }
  }

  Future<void> setSpeechRate(double rate) async {
    // FlutterTts rate is usually 0.0 to 1.0.
    // Kokoro rate is 0.5 to 2.0.
    // We map 1.0 Kokoro -> 0.52 System (natural conversation speed)
    double systemRate = (rate * 0.52).clamp(0.1, 1.0);
    await _tts.setSpeechRate(systemRate);
  }

  @override
  Future<void> speak(String text, {String voice = 'ja-JP', bool smooth = false}) async {
    // Ensure best voice is selected (lazy init if constructor call was too early)
    if (!_voiceSelected) await _selectBestJapaneseVoice();
    await _tts.setLanguage(voice);
    await _tts.speak(text);
  }

  @override
  Future<void> stop() async {
    await _tts.stop();
  }

  @override
  Future<bool> isModelReady() async => true; // System TTS is always ready

  @override
  Future<void> downloadModel() async {} // Nothing to download
}
