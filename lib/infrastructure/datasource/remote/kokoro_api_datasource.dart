import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:http/http.dart' as http;
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';

/// Sends text to a Kokoro-FastAPI or OpenedAI-Speech compatible endpoint.
/// Compatible servers:
///   - https://github.com/remsky/Kokoro-FastAPI  (POST /tts, OpenAI-compat POST /v1/audio/speech)
///   - hexgrad/Kokoro-82M + simple FastAPI wrapper
class KokoroApiDatasource implements TtsRepository {
  final String baseUrl; // e.g. "http://192.168.1.100:8880"
  final String voice; // "jf_alpha" | "jm_kumo"
  final double speed;

  final AudioPlayer _player = AudioPlayer();

  KokoroApiDatasource({
    required this.baseUrl,
    this.voice = 'jf_alpha',
    this.speed = 1.0,
  });

  /// OpenAI-compatible speech endpoint used by Kokoro-FastAPI
  Uri get _speechEndpoint => Uri.parse('$baseUrl/v1/audio/speech');

  @override
  Future<void> speak(String text, {String voice = 'ja-JP', bool smooth = false}) async {
    final response = await http.post(
      _speechEndpoint,
      headers: {'Content-Type': 'application/json'},
      body:
          '{"model":"kokoro","input":${_jsonEncode(text)},"voice":"${this.voice}","speed":$speed,"response_format":"mp3"}',
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Kokoro API error ${response.statusCode}: ${response.body}',
      );
    }

    final bytes = response.bodyBytes;
    await _player.stop();

    final completer = Completer<void>();
    final sub = _player.onPlayerComplete.listen((_) {
      if (!completer.isCompleted) completer.complete();
    });

    try {
      await _player.play(BytesSource(bytes));
      await completer.future.timeout(const Duration(seconds: 30));
    } finally {
      await sub.cancel();
    }
  }

  @override
  Future<void> stop() => _player.stop();

  @override
  Future<bool> isModelReady() async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/v1/models'),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 3));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> downloadModel() async {} // On server, no client download needed

  String _jsonEncode(String text) {
    // Minimal JSON string encoding
    return '"${text.replaceAll(r'\', r'\\').replaceAll('"', r'\"')}"';
  }
}
