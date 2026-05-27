import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'interaction/choice_area.dart';
import 'interaction/listening_area.dart';
import 'interaction/text_input_area.dart';
import 'interaction/matching_area.dart';
import 'interaction/writing_area.dart';
import 'interaction/speaking_area.dart';

class QuizInteractionArea extends StatelessWidget {
  final QuizModel question;
  final String? selectedAnswer;
  final bool showExplanation;
  final Function(String) onAnswerSelected;
  final Future<void> Function(String) onSpeak;
  final TextEditingController textController;
  final bool isListening;
  final String recognizedText;
  final VoidCallback onStartListening;
  final VoidCallback onStopListening;
  final String? matchingJpSelected;
  final Map<String, String> matchedPairs;
  final List<String> shuffledMatchIds;
  final Function(String) onMatchingJpSelected;
  final Function(String) onMatchingIdSelected;

  final double speed;

  const QuizInteractionArea({
    super.key,
    required this.question,
    required this.selectedAnswer,
    required this.showExplanation,
    required this.onAnswerSelected,
    required this.onSpeak,
    required this.textController,
    required this.isListening,
    required this.recognizedText,
    required this.onStartListening,
    required this.onStopListening,
    required this.matchingJpSelected,
    required this.matchedPairs,
    required this.shuffledMatchIds,
    required this.onMatchingJpSelected,
    required this.onMatchingIdSelected,
    this.speed = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    switch (question.type) {
      case 'multiple_choice':
      case 'kana_to_romaji':
      case 'dokkai':
        return ChoiceArea(
          question: question,
          selectedAnswer: selectedAnswer,
          showExplanation: showExplanation,
          onSelected: onAnswerSelected,
        );
      case 'listening':
        return ListeningArea(
          question: question,
          selectedAnswer: selectedAnswer,
          showExplanation: showExplanation,
          speed: speed,
          onSelected: onAnswerSelected,
          onSpeak: onSpeak,
        );
      case 'translation':
      case 'fill_blank':
        return TextInputArea(
          question: question,
          selectedAnswer: selectedAnswer,
          showExplanation: showExplanation,
          controller: textController,
          onChanged: onAnswerSelected,
        );
      case 'matching':
        return MatchingArea(
          question: question,
          showExplanation: showExplanation,
          matchingJpSelected: matchingJpSelected,
          matchedPairs: matchedPairs,
          shuffledMatchIds: shuffledMatchIds,
          onJpSelected: onMatchingJpSelected,
          onIdSelected: onMatchingIdSelected,
        );
      case 'drawing':
      case 'kanji_write':
        return WritingArea(question: question);
      case 'speaking':
        return SpeakingArea(
          isListening: isListening,
          recognizedText: recognizedText,
          onStart: onStartListening,
          onStop: onStopListening,
        );
      default:
        if (question.options != null && question.options!.isNotEmpty) {
          return ChoiceArea(
            question: question,
            selectedAnswer: selectedAnswer,
            showExplanation: showExplanation,
            onSelected: onAnswerSelected,
          );
        }
        return TextInputArea(
          question: question,
          selectedAnswer: selectedAnswer,
          showExplanation: showExplanation,
          controller: textController,
          onChanged: onAnswerSelected,
        );
    }
  }
}
