import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_model.freezed.dart';
part 'quiz_model.g.dart';

// ------------------------------------------------------------------
// QuizPair — for matching questions
// ------------------------------------------------------------------
@freezed
abstract class QuizPair with _$QuizPair {
  const factory QuizPair({
    required String jp,
    required String id,
  }) = _QuizPair;

  factory QuizPair.fromJson(Map<String, dynamic> json) => _$QuizPairFromJson(json);
}

// ------------------------------------------------------------------
// QuizModel — single question, mirroring the TS QuizQuestion shape
// ------------------------------------------------------------------
@freezed
abstract class QuizModel with _$QuizModel {
  const factory QuizModel({
    required String id,
    // type: multiple_choice | translation | word_order | kana_to_romaji |
    //        fill_blank | listening | matching | drawing
    required String type,
    required String prompt,
    String? hint,
    List<String>? options,
    String? audioPrompt,
    List<QuizPair>? pairs,
    @JsonKey(name: 'targetKanji') String? targetKanji,
    @JsonKey(name: 'correctAnswer') required String correctAnswer,
    required String explanation,
    String? passage,
    String? detailExplanation,
  }) = _QuizModel;

  factory QuizModel.fromJson(Map<String, dynamic> json) => _$QuizModelFromJson(json);
}

// ------------------------------------------------------------------
// QuizSession (in-memory only, no JSON serialization needed)
// ------------------------------------------------------------------
@freezed
abstract class QuizSession with _$QuizSession {
  const factory QuizSession({
    required String id,
    required List<QuizModel> questions,
    required int currentIndex,
    required Map<int, String> userAnswers,
    required DateTime startTime,
    DateTime? endTime,
    @Default(false) bool isFinished,
  }) = _QuizSession;
}
