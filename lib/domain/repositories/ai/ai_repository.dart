import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/domain/models/ai/openrouter_model.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_sensei_model.dart';

abstract class AIRepository {
  /// Generate smart VocabSensei explanation for a vocabulary entry.
  Future<VocabSenseiExplanation> getVocabSenseiExplanation({
    required String word,
    required String meaning,
    required String kana,
    required String romaji,
    bool forceRefresh = false,
  });

  /// Generate quiz questions using AI.
  /// [topicInstruction] is the pre-built instruction string from the cubit.
  /// [seed] is a random string to ensure variety between batches.
  Future<List<QuizModel>> generateQuestions({
    required String level,
    required int count,
    required String topicInstruction,
    required Set<String> modes,
    required String seed,
  });

  Future<List<OpenRouterModel>> getCachedModels();
  Future<List<OpenRouterModel>> refreshModels();

  /// Send a conversational turn to the AI sensei tutor.
  /// [history] is the raw chat history as role/content pairs.
  /// [extraInstructions] are mode-specific instructions appended to the system prompt.
  /// Returns the raw JSON string for the cubit to parse.
  Future<String> chatWithSensei({
    required List<Map<String, String>> history,
    required String scenario,
    required String level,
    String extraInstructions = '',
  });

  /// Translate a list of subtitle lines into a target language.
  /// Returns a map of original text to translated text.
  Future<Map<String, String>> translateSubtitles({
    required List<String> lines,
    required String sourceLanguage,
    required String targetLanguage,
    required String sourceLevel,
  });

  /// Analyze a manga speech bubble: translation, romaji, furigana word chips.
  Future<MangaBubbleAnalysis> analyzeMangaBubble(
    String rawText, {
    String? mangaTitle,
  });

  /// Generate encouraging feedback for shadowing session.
  Future<String> generateShadowingFeedback({
    required String originalText,
    required double score,
    required List<String> feedbackPills,
  });
}

