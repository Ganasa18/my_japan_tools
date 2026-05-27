// lib/bloc/quiz/quiz_generator_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';

part 'quiz_generator_state.freezed.dart';

@freezed
class QuizGeneratorState with _$QuizGeneratorState {
  const factory QuizGeneratorState.idle() = QuizGeneratorIdle;

  const factory QuizGeneratorState.generating() = QuizGeneratorGenerating;

  const factory QuizGeneratorState.success({
    required List<QuizModel> questions,
    required String level,
  }) = QuizGeneratorSuccess;

  const factory QuizGeneratorState.failure({
    required String message,
  }) = QuizGeneratorFailure;
}
