import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:my_japan_tools/domain/models/podcast/sentence_segment.dart';
import 'package:my_japan_tools/domain/repositories/settings/settings_repository.dart';
import 'package:my_japan_tools/utils/logger/logger.dart';

class WhisperTranscriptionService {
  final SettingsRepository _settingsRepo;
  final Dio _dio = Dio();

  WhisperTranscriptionService(this._settingsRepo);

  Future<List<SentenceSegment>> transcribe(
    String audioPath,
    String episodeId, {
    int durationSeconds = 0,
  }) async {
    final settings = await _settingsRepo.getSettings();
    final provider = settings.aiProvider;

    // Groq uses its own key; others use provider-mapped key
    final apiKey = switch (provider) {
      'groq'       => settings.groqApiKey,
      'openrouter' => settings.openRouterApiKey,
      'gemini'     => settings.geminiApiKey,
      'nvidia'     => settings.nvidiaApiKey,
      _            => settings.openRouterApiKey,
    };

    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('[$provider] API Key belum diset');
    }

    final audioFile = File(audioPath);
    if (!await audioFile.exists()) {
      throw Exception('Audio file not found: $audioPath\nPlease re-download the episode.');
    }
    final fileSize = await audioFile.length();
    if (fileSize < 1024) {
      throw Exception('Audio file is empty or corrupt ($fileSize bytes).\nDelete the episode and re-download it.');
    }

    AppLogger.debug('[Transcribe] provider=$provider, audioPath=$audioPath, size=${(fileSize / 1024 / 1024).toStringAsFixed(1)}MB, duration=${durationSeconds}s');

    if (provider == 'groq') {
      return _transcribeWithGroq(
        audioPath: audioPath,
        episodeId: episodeId,
        apiKey: apiKey,
        durationSeconds: durationSeconds,
      );
    }

    // OpenRouter / other providers: JSON + base64
    return _transcribeWithOpenRouterFormat(
      audioPath: audioPath,
      episodeId: episodeId,
      apiKey: apiKey,
      baseUrl: settings.aiBaseUrl,
      durationSeconds: durationSeconds,
    );
  }

  // ── Groq: multipart/form-data, supports m4a, returns verbose_json ──────────

  Future<List<SentenceSegment>> _transcribeWithGroq({
    required String audioPath,
    required String episodeId,
    required String apiKey,
    required int durationSeconds,
  }) async {
    const endpoint = 'https://api.groq.com/openai/v1/audio/transcriptions';
    const model = 'whisper-large-v3-turbo';

    final audioFile = File(audioPath);
    final fileSize = await audioFile.length();
    AppLogger.debug('[Groq] Sending ${(fileSize / 1024 / 1024).toStringAsFixed(1)} MB to $endpoint, model=$model');

    final formData = FormData.fromMap({
      'model': model,
      'file': await MultipartFile.fromFile(audioPath, filename: 'audio.m4a'),
      'response_format': 'verbose_json',
      'language': 'ja',
    });

    try {
      final response = await _dio.post(
        endpoint,
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
          },
          sendTimeout: const Duration(minutes: 5),
          receiveTimeout: const Duration(minutes: 5),
        ),
      );

      AppLogger.debug('[Groq] Response status: ${response.statusCode}');

      if (response.statusCode != 200) {
        throw Exception('[Groq] Transcription failed (${response.statusCode}): ${response.data}');
      }

      final data = response.data as Map<String, dynamic>;
      final segments = data['segments'] as List? ?? [];
      final allWords = data['words'] as List? ?? [];

      AppLogger.debug('[Groq] Got ${segments.length} segments, ${allWords.length} words');

      if (segments.isEmpty) {
        final text = (data['text'] as String? ?? '').trim();
        return _splitIntoSegments(text, episodeId, durationSeconds);
      }

      return segments.asMap().entries.map((entry) {
        final i = entry.key;
        final s = entry.value as Map<String, dynamic>;
        final startTime = (s['start'] as num).toDouble();
        final endTime = (s['end'] as num).toDouble();
        return SentenceSegment(
          episodeId: episodeId,
          index: i,
          text: s['text'] as String,
          startTime: startTime,
          endTime: endTime,
        );
      }).toList();
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final body = e.response?.data;
      final message = e.message;
      AppLogger.debug('[Groq] DioException: status=$status, body=$body, message=$message');
      throw Exception('[Groq] Transcription failed ($status): $body');
    }
  }

  // ── OpenRouter: JSON + base64 ──────────────────────────────────────────────

  Future<List<SentenceSegment>> _transcribeWithOpenRouterFormat({
    required String audioPath,
    required String episodeId,
    required String apiKey,
    required String baseUrl,
    required int durationSeconds,
  }) async {
    final endpoint = '$baseUrl/audio/transcriptions';

    final audioFile = File(audioPath);
    final audioBytes = await audioFile.readAsBytes();
    final fileSizeMB = (audioBytes.length / 1024 / 1024).toStringAsFixed(1);
    final audioBase64 = base64Encode(audioBytes);
    final rawExt = audioPath.split('.').last.toLowerCase();
    final format = rawExt == 'm4a' ? 'mp4' : rawExt;

    AppLogger.debug('[OpenRouter] Sending $fileSizeMB MB (base64) to $endpoint, format=$format');

    final requestBody = {
      'input_audio': {'data': audioBase64, 'format': format},
      'model': 'openai/whisper-large-v3',
      'language': 'ja',
    };

    try {
      final response = await _dio.post(
        endpoint,
        data: requestBody,
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
            'HTTP-Referer': 'https://github.com/my_japan_tools',
          },
          sendTimeout: const Duration(minutes: 5),
          receiveTimeout: const Duration(minutes: 5),
        ),
      );

      AppLogger.debug('[OpenRouter] Response status: ${response.statusCode}');
      AppLogger.debug('[OpenRouter] Response keys: ${(response.data as Map?)?.keys.toList()}');

      if (response.statusCode != 200) {
        throw Exception('[OpenRouter] Failed (${response.statusCode}): ${response.data}');
      }

      final text = (response.data['text'] as String? ?? '').trim();
      AppLogger.debug('[OpenRouter] Got ${text.length} chars of text');

      if (text.isEmpty) return [];
      return _splitIntoSegments(text, episodeId, durationSeconds);
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final body = e.response?.data;
      final message = e.message;
      AppLogger.debug('[OpenRouter] DioException: status=$status, message=$message');
      AppLogger.debug('[OpenRouter] Response body: $body');
      throw Exception('[OpenRouter] Transcription failed ($status): $body');
    }
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  List<SentenceSegment> _splitIntoSegments(String text, String episodeId, int totalSeconds) {
    final sentences = text
        .split(RegExp(r'(?<=[。！？…])\s*'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    if (sentences.isEmpty) {
      return [
        SentenceSegment(
          episodeId: episodeId,
          index: 0,
          text: text,
          startTime: 0,
          endTime: totalSeconds.toDouble(),
        ),
      ];
    }

    final totalChars = sentences.fold(0, (sum, s) => sum + s.length);
    final segments = <SentenceSegment>[];
    double currentTime = 0;

    for (int i = 0; i < sentences.length; i++) {
      final fraction = totalSeconds > 0
          ? sentences[i].length / totalChars * totalSeconds.toDouble()
          : 0.0;

      segments.add(SentenceSegment(
        episodeId: episodeId,
        index: i,
        text: sentences[i],
        startTime: currentTime,
        endTime: currentTime + fraction,
      ));
      currentTime += fraction;
    }

    return segments;
  }
}
