import 'dart:developer';
import 'package:speech_to_text/speech_to_text.dart';

class SttLocalDatasource {
  final SpeechToText _stt = SpeechToText();

  bool _isInitialized = false;

  Future<bool> init() async {
    if (_isInitialized && _stt.isAvailable) return true;
    _isInitialized = await _stt.initialize(
      onError: (err) => log('STT Error: ${err.errorMsg}'),
      onStatus: (status) => log('STT Status: $status'),
    );
    return _isInitialized;
  }

  Future<void> listen({
    required void Function(String text) onResult,
    String localeId = 'ja_JP',
  }) async {
    log('STT: listen() called. isAvailable: ${_stt.isAvailable}');
    if (!_stt.isAvailable) {
      log('STT: Speech recognition not available. Re-initializing...');
      final ok = await init();
      if (!ok) {
        log('STT: Failed to re-initialize.');
        return;
      }
    }
    log('STT: Starting to listen with locale: $localeId');
    await _stt.listen(
      localeId: localeId,
      pauseFor: const Duration(seconds: 3),
      listenFor: const Duration(seconds: 30),
      onResult: (result) {
        if (result.recognizedWords.isNotEmpty) {
          log('STT Result: ${result.recognizedWords} (Final: ${result.finalResult})');
          onResult(result.recognizedWords);
        }
      },
      onSoundLevelChange: (level) {
        if (level > 3) log('STT Sound Level: $level');
      },
      listenOptions: SpeechListenOptions(
        listenMode: ListenMode.dictation,
        partialResults: true,
        cancelOnError: false,
      ),
    );
  }

  /// Continuous conversation listen — 2.5 s silence auto-finalises for a
  /// natural turn-based flow. Fires [onFinalResult] when speech ends so the
  /// caller can auto-submit without a button press.
  Future<void> listenContinuous({
    required void Function(String text) onPartialResult,
    required void Function(String text) onFinalResult,
    String localeId = 'ja_JP',
  }) async {
    if (!_stt.isAvailable) {
      final ok = await init();
      if (!ok) return;
    }
    await _stt.listen(
      localeId: localeId,
      // 3 s silence window — gives natural Japanese speech pauses room to breathe
      // without waiting too long after the user finishes speaking.
      pauseFor: const Duration(milliseconds: 3000),
      listenFor: const Duration(seconds: 45),
      onResult: (result) {
        if (result.recognizedWords.isNotEmpty) {
          log('STT Continuous: ${result.recognizedWords} (final=${result.finalResult})');
          onPartialResult(result.recognizedWords);
          if (result.finalResult) {
            onFinalResult(result.recognizedWords);
          }
        }
      },
      onSoundLevelChange: (level) {
        if (level > 3) log('STT Level: $level');
      },
      listenOptions: SpeechListenOptions(
        listenMode: ListenMode.dictation,
        partialResults: true,
        cancelOnError: false,
      ),
    );
  }

  Future<void> stop() async {
    await _stt.stop();
  }

  Future<void> cancel() async {
    await _stt.cancel();
  }

  bool get isListening => _stt.isListening;
}
