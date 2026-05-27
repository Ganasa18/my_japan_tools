import 'dart:convert';
import 'package:flutter/rendering.dart';
import 'package:my_japan_tools/core/error/exceptions.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';
import 'package:my_japan_tools/core/database/database_helper.dart';
import 'package:my_japan_tools/domain/models/ai/openrouter_model.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/domain/repositories/ai/ai_repository.dart';
import 'package:my_japan_tools/domain/models/settings/settings_model.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_sensei_model.dart';
import 'package:my_japan_tools/domain/repositories/settings/settings_repository.dart';
import 'package:my_japan_tools/infrastructure/datasource/remote/gemini_datasource.dart';
import 'package:my_japan_tools/infrastructure/datasource/remote/openrouter_datasource.dart';
import 'ai_prompt_builder.dart';


class AIRepositoryImpl implements AIRepository {
  final OpenRouterDatasource _openRouter;
  final GeminiDatasource _gemini;
  final SettingsRepository _settingsRepo;
  final DatabaseHelper _dbHelper;

  AIRepositoryImpl(
    this._openRouter,
    this._gemini,
    this._settingsRepo,
    this._dbHelper,
  );

  @override
  Future<VocabSenseiExplanation> getVocabSenseiExplanation({
    required String word,
    required String meaning,
    required String kana,
    required String romaji,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh) {
      final cachedJson = await _dbHelper.getVocabSenseiCache(word);
      if (cachedJson != null) {
        try {
          final decoded = jsonDecode(cachedJson) as Map<String, dynamic>;
          return VocabSenseiExplanation.fromJson(decoded);
        } catch (e) {
          debugPrint('Failed to parse cached VocabSenseiExplanation: $e');
        }
      }
    }

    final systemPrompt = AiPromptBuilder.buildVocabSenseiPrompt(
      word: word,
      meaning: meaning,
      kana: kana,
      romaji: romaji,
    );

    final String userPrompt = 'Analyze word: "$word" with meaning: "$meaning".';

    final settings = await _settingsRepo.getSettings();
    final rawResponse = await _generate(
      system: systemPrompt,
      user: userPrompt,
      settings: settings,
      maxTokens: 1024,
      temperature: 0.3,
    );

    try {
      var cleaned = rawResponse.replaceAll(RegExp(r'```[\w]*\n?'), '').trim();
      
      // Isolate the JSON object from any conversational filler or trailing remarks
      final firstBrace = cleaned.indexOf('{');
      final lastBrace = cleaned.lastIndexOf('}');
      if (firstBrace != -1 && lastBrace != -1 && lastBrace > firstBrace) {
        cleaned = cleaned.substring(firstBrace, lastBrace + 1);
      }
      
      // Repair common AI JSON syntax and naming issues:
      // 1. Fix missing opening double quote for keys e.g., '  sealDesc":' -> '  "sealDesc":'
      cleaned = cleaned.replaceAllMapped(
        RegExp(r'(\n\s*)([a-zA-Z0-9_]+)":'), 
        (match) => '${match.group(1)}"${match.group(2)}":'
      );
      
      // 2. Normalize common shorthand keys the AI outputs instead of full timeline keys
      cleaned = cleaned.replaceAll(RegExp(r'\"?sealDesc\"?\s*:'), '"timelineSealDesc":');
      cleaned = cleaned.replaceAll(RegExp(r'\"?bronzeDesc\"?\s*:'), '"timelineBronzeDesc":');
      cleaned = cleaned.replaceAll(RegExp(r'\"?oracleDesc\"?\s*:'), '"timelineOracleDesc":');
      cleaned = cleaned.replaceAll(RegExp(r'\"?modernDesc\"?\s*:'), '"timelineModernDesc":');
      
      final decoded = jsonDecode(cleaned) as Map<String, dynamic>;
      
      // Save valid JSON to local cache
      await _dbHelper.saveVocabSenseiCache(word, cleaned);
      
      return VocabSenseiExplanation.fromJson(decoded);
    } catch (e) {
      debugPrint('Failed to parse VocabSensei AI response: $e\nraw: $rawResponse');
      throw AIException('Gagal memproses penjelasan AI: $e');
    }
  }

  // ----------------------------------------------------------------
  // Provider-aware generation helper
  // ----------------------------------------------------------------
  Future<String> _generate({
    required String system,
    required String user,
    int maxTokens = 2048,
    double temperature = 0.7,
    SettingsModel? settings,
  }) async {
    final s = settings ?? await _settingsRepo.getSettings();
    switch (s.aiProvider) {
      case 'gemini':
        if ((s.geminiApiKey ?? '').isEmpty) throw const AIException('Gemini API key belum diatur');
        return _gemini.generate(
          apiKey: s.geminiApiKey!,
          model: s.geminiModel,
          prompt: '$system\n\n$user',
        );
      case 'nvidia':
        if ((s.nvidiaApiKey ?? '').isEmpty) throw const AIException('NVIDIA API key belum diatur');
        return _openRouter.generate(
          apiKey: s.nvidiaApiKey!,
          baseUrl: 'https://integrate.api.nvidia.com/v1',
          model: s.nvidiaModel.isNotEmpty ? s.nvidiaModel : 'nvidia/llama-3.3-nemotron-super-49b-v1',
          system: system,
          user: user,
          maxTokens: maxTokens,
          temperature: temperature,
        );
      default: // openrouter
        if ((s.openRouterApiKey ?? '').isEmpty) throw const AIException('OpenRouter API key belum diatur');
        return _openRouter.generate(
          apiKey: s.openRouterApiKey!,
          baseUrl: s.openRouterBaseUrl,
          model: s.aiModel.isNotEmpty ? s.aiModel : 'openai/gpt-4o-mini',
          system: system,
          user: user,
          maxTokens: maxTokens,
          temperature: temperature,
        );
    }
  }

  // ----------------------------------------------------------------
  // Model cache
  // ----------------------------------------------------------------
  @override
  Future<List<OpenRouterModel>> getCachedModels() async {
    final cached = await _dbHelper.getAiModels();
    if (cached.isEmpty) return refreshModels();

    final lastCachedAt = DateTime.parse(cached.first['cached_at']);
    if (DateTime.now().difference(lastCachedAt).inHours >= 24) {
      return refreshModels();
    }

    return cached
        .map(
          (m) => OpenRouterModel(
            id: m['id'],
            name: m['name'],
            canonicalSlug: m['canonical_slug'],
          ),
        )
        .toList();
  }

  @override
  Future<List<OpenRouterModel>> refreshModels() async {
    final settings = await _settingsRepo.getSettings();
    if (settings.openRouterApiKey == null ||
        settings.openRouterApiKey!.isEmpty) {
      return [];
    }

    final models = await _openRouter.listModels(
      apiKey: settings.openRouterApiKey!,
      baseUrl: settings.openRouterBaseUrl,
    );

    final now = DateTime.now().toIso8601String();
    final maps = models
        .map(
          (m) => {
            'id': m.id,
            'name': m.name,
            'canonical_slug': m.canonicalSlug,
            'provider': 'openrouter',
            'cached_at': now,
          },
        )
        .toList();

    await _dbHelper.clearAiModels();
    await _dbHelper.saveAiModels(maps);

    return models;
  }

  // ----------------------------------------------------------------
  // Quiz generation
  // ----------------------------------------------------------------
  @override
  Future<List<QuizModel>> generateQuestions({
    required String level,
    required int count,
    required String topicInstruction,
    required Set<String> modes,
    required String seed,
  }) async {
    final settings = await _settingsRepo.getSettings();
    final systemPrompt =
        AiPromptBuilder.buildQuizSystemPrompt(level, count, modes, seed);
    final userMsg =
        'Generate tepat $count soal. Level: $level. $topicInstruction '
        'Pastikan distractor (pilihan salah) sangat mirip/tricky agar user teliti. '
        'Variation key: $seed — pastikan soal berbeda dari batch sebelumnya.';

    final response = await _generate(settings: settings, system: systemPrompt, user: userMsg);
    return _safeParseQuiz(response, count);
  }

  // ----------------------------------------------------------------
  // Sensei Chat
  // ----------------------------------------------------------------
  @override
  Future<String> chatWithSensei({
    required List<Map<String, String>> history,
    required String scenario,
    required String level,
    String extraInstructions = '',
  }) async {
    final s = await _settingsRepo.getSettings();
    final system = AiPromptBuilder.buildSenseiSystemPrompt(scenario, level, extraInstructions);

    final String userMsg;
    if (s.aiProvider == 'gemini') {
      final historyText = history
          .map((m) => '${m['role'] == 'user' ? 'User' : 'Sensei'}: ${m['content']}')
          .join('\n');
      userMsg = '$historyText\nSensei:';
    } else {
      userMsg = history.lastWhere(
        (m) => m['role'] == 'user',
        orElse: () => {'content': 'こんにちは'},
      )['content']!;
    }

    return _generate(settings: s, system: system, user: userMsg, maxTokens: 600, temperature: 0.75);
  }

  // ----------------------------------------------------------------
  // Subtitle translation
  // ----------------------------------------------------------------
  @override
  Future<Map<String, String>> translateSubtitles({
    required List<String> lines,
    required String sourceLanguage,
    required String targetLanguage,
    required String sourceLevel,
  }) async {
    if (lines.isEmpty) return {};

    final s = await _settingsRepo.getSettings();
    final Map<String, String> results = {};

    const int batchSize = 25;
    for (int i = 0; i < lines.length; i += batchSize) {
      final end = (i + batchSize < lines.length) ? i + batchSize : lines.length;
      final batch = lines.sublist(i, end);

      const system = '''
You are a professional translator specializing in Japanese anime and drama.
RULES:
1. Return ONLY a JSON object where keys are the ORIGINAL lines and values are the TRANSLATED lines.
2. Maintain the tone and context of the scene.
3. Do NOT include any explanation or markdown.
4. If a line is just punctuation or sounds (like "Eh!?"), keep it as is or adapt naturally.
''';

      final user = jsonEncode(batch);
      final String response = await _generate(settings: s, system: system, user: user);

      try {
        final Map<String, dynamic> decoded = jsonDecode(
          response.replaceAll(RegExp(r'```[\w]*\n?'), '').trim(),
        );
        decoded.forEach((key, value) {
          results[key] = value.toString();
        });
      } catch (e) {
        debugPrint('TRANSLATE SUBTITLES BATCH ERROR: $e');
        for (var line in batch) {
          results.putIfAbsent(line, () => '[Translation Failed]');
        }
      }
    }

    return results;
  }

  // ----------------------------------------------------------------
  // Manga bubble analysis
  // ----------------------------------------------------------------
  @override
  Future<MangaBubbleAnalysis> analyzeMangaBubble(
    String rawText, {
    String? mangaTitle,
  }) async {
    final s = await _settingsRepo.getSettings();

    const system = '''
You are a Japanese language tutor for manga learners. Analyze the given speech bubble text and return ONLY a valid JSON object — no markdown fences.

JSON structure:
{
  "romaji": "<romaji reading of the full text>",
  "translation": "<natural Indonesian translation>",
  "contextNote": "<grammar pattern + usage context in Indonesian, 1 sentence>",
  "furigana": [
    {"surface": "<word/char>", "reading": "<hiragana reading>", "meaning": "<short English meaning>", "jlpt": "<N5/N4/N3/N2/N1 or null>", "grammarRole": "<noun/verb/particle/adjective/adverb/imperative/exclamation/other>"}
  ]
}

Rules:
- Split text into meaningful tokens (1-3 chars each)
- For pure kana tokens: surface == reading
- grammarRole must be one of: noun, verb, particle, adjective, adverb, imperative, exclamation, conjunction, other
- translation in Bahasa Indonesia, natural and contextual
- Output ONLY valid JSON, nothing else
''';

    final user = mangaTitle != null
        ? 'Manga: "$mangaTitle"\nText: "$rawText"'
        : 'Text: "$rawText"';

    final String raw = await _generate(
      settings: s,
      system: system,
      user: user,
      maxTokens: 1024,
      temperature: 0.3,
    );

    try {
      final cleaned = raw.replaceAll(RegExp(r'```[\w]*\n?'), '').trim();
      final Map<String, dynamic> json = jsonDecode(cleaned);

      final furigana = (json['furigana'] as List? ?? []).map((t) {
        return FuriganaToken(
          surface: t['surface'] as String? ?? '',
          reading: t['reading'] as String? ?? '',
          jlptLevel: t['jlpt'] as String?,
          meaning: t['meaning'] as String?,
          grammarRole: t['grammarRole'] as String?,
        );
      }).toList();

      return MangaBubbleAnalysis(
        romaji: json['romaji'] as String? ?? '',
        translation: json['translation'] as String? ?? rawText,
        contextNote: json['contextNote'] as String? ?? '',
        furigana: furigana,
      );
    } catch (e) {
      debugPrint('analyzeMangaBubble parse error: $e\nraw: $raw');
      throw AIException('Failed to parse bubble analysis: $e');
    }
  }

  // ----------------------------------------------------------------
  // JSON parsing helpers
  // ----------------------------------------------------------------
  Map<String, dynamic> _normalizeQuestion(Map<String, dynamic> raw) {
    final map = Map<String, dynamic>.from(raw);
    if (!map.containsKey('correctAnswer') && map.containsKey('answer')) {
      map['correctAnswer'] = map['answer'];
    }
    if (!map.containsKey('prompt') && map.containsKey('question')) {
      map['prompt'] = map['question'];
    }
    map['correctAnswer'] = map['correctAnswer']?.toString() ?? '';
    map['explanation'] = map['explanation']?.toString() ?? '';
    map['prompt'] = map['prompt']?.toString() ?? '';
    map.putIfAbsent(
      'id',
      () => DateTime.now().millisecondsSinceEpoch.toString(),
    );
    return map;
  }

  List<QuizModel> _safeParseQuiz(String raw, int count) {
    final s = raw.replaceAll(RegExp(r'```[\w]*\n?'), '').trim();

    try {
      final d = jsonDecode(s);
      if (d is Map && d['questions'] is List) {
        final list = (d['questions'] as List)
            .map(
              (q) => QuizModel.fromJson(
                _normalizeQuestion(q as Map<String, dynamic>),
              ),
            )
            .toList();
        return list.take(count).toList();
      }
    } catch (_) {}

    final qIdx = s.indexOf('"questions"');
    final arrOpen = s.indexOf('[', qIdx >= 0 ? qIdx : 0);
    if (arrOpen >= 0) {
      final items = _extractCompleteObjects(s.substring(arrOpen + 1));
      if (items.isNotEmpty) {
        final results = <QuizModel>[];
        for (final raw in items) {
          if (raw is Map<String, dynamic>) {
            results.add(QuizModel.fromJson(_normalizeQuestion(raw)));
          }
        }
        return results.take(count).toList();
      }
    }

    throw AIException(
      'Gagal parse response AI — coba generate ulang.\nResponse: $s',
    );
  }

  List<dynamic> _extractCompleteObjects(String arrStr) {
    final results = <dynamic>[];
    int depth = 0;
    int start = -1;
    bool inStr = false;
    bool esc = false;

    for (int i = 0; i < arrStr.length; i++) {
      final ch = arrStr[i];
      if (esc) { esc = false; continue; }
      if (ch == '\\' && inStr) { esc = true; continue; }
      if (ch == '"') { inStr = !inStr; continue; }
      if (inStr) continue;

      if (ch == '{') {
        if (depth == 0) start = i;
        depth++;
      } else if (ch == '}') {
        depth--;
        if (depth == 0 && start != -1) {
          try {
            results.add(jsonDecode(arrStr.substring(start, i + 1)));
          } catch (_) {}
          start = -1;
        }
      }
    }
    return results;
  }

  @override
  Future<String> generateShadowingFeedback({
    required String originalText,
    required double score,
    required List<String> feedbackPills,
  }) async {
    final s = await _settingsRepo.getSettings();

    const system = '''
You are a supportive Japanese pronunciation coach. A student just finished a shadowing practice for a sentence.
Provide a very brief (max 2 sentences), encouraging, and specific feedback based on their score and identified issues.
Tone: Warm, expert, motivational.
Language: Bahasa Indonesia mixed with a bit of Japanese (e.g. "Sugoi!", "Ganbare!").
''';

    final user = '''
Sentence: "$originalText"
Score: ${score.toStringAsFixed(1)}%
Feedback Pills (Issues/Strengths identified): ${feedbackPills.join(', ')}
''';

    return _generate(
      settings: s,
      system: system,
      user: user,
      maxTokens: 200,
      temperature: 0.8,
    );
  }
}
