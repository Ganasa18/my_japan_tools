import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/infrastructure/repositories/user/user_progress_repository.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/application/user/user_progress_bloc.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';
import 'package:my_japan_tools/domain/repositories/settings/settings_repository.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:my_japan_tools/config/app_config.dart';

import 'widgets/quiz_header.dart';
import 'widgets/quiz_progress.dart';
import 'widgets/quiz_question_card.dart';
import 'widgets/quiz_interaction_area.dart';
import 'widgets/quiz_explanation_banner.dart';
import 'widgets/quiz_footer.dart';
import 'widgets/quiz_detail_popup.dart';

@RoutePage()
class QuizScreen extends StatefulWidget {
  final List<QuizModel> questions;
  final String category;

  const QuizScreen({
    super.key,
    required this.questions,
    required this.category,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  String? _selectedAnswer;
  bool _showExplanation = false;
  bool _isCorrect = false;
  final TextEditingController _textController = TextEditingController();
  final SpeechToText _speech = SpeechToText();
  bool _isSpeechAvailable = false;
  bool _isListening = false;
  String _recognizedText = '';
  double _speed = 1.0;

  // Furigana progression — kanji seen in previous questions
  final Set<String> _seenKanji = {};

  // For matching quiz
  String? _matchingJpSelected;
  final Map<String, String> _matchedPairs = {};
  List<String> _shuffledMatchIds = [];

  // ignore: annotate_overrides
  void initState() {
    super.initState();
    _loadSettings();
    _initSpeech();
    _setupMatching();
  }

  void _loadSettings() async {
    final s = await inject<SettingsRepository>().getSettings();
    setState(() => _speed = s.kokoroSpeed);
  }

  String _adjustTextForTTS(String text) {
    if (!text.contains(' ')) return text;
    return text
        .replaceAll(' は ', ' わ ')
        .replaceAll(' を ', ' お ')
        .replaceAll(' へ ', ' え ')
        .replaceAll(RegExp(r'^は '), 'わ ')
        .replaceAll(RegExp(r' は$'), ' わ')
        .replaceAll(RegExp(r'^を '), 'お ')
        .replaceAll(RegExp(r' を$'), ' お')
        .replaceAll(RegExp(r'^へ '), 'え ')
        .replaceAll(RegExp(r' へ$'), ' え');
  }

  void _initSpeech() async {
    _isSpeechAvailable = await _speech.initialize();
    setState(() {});
  }

  void _setupMatching() {
    if (widget.questions[_currentIndex].type == 'matching') {
      final pairs = widget.questions[_currentIndex].pairs ?? [];
      _shuffledMatchIds = pairs.map((p) => p.id).toList()..shuffle();
      _matchedPairs.clear();
      _matchingJpSelected = null;
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _onAnswerSelected(String answer) {
    if (_showExplanation) return;
    setState(() => _selectedAnswer = answer);

    final type = widget.questions[_currentIndex].type.toLowerCase().trim();
    if (type == 'listening' ||
        type == 'multiple_choice' ||
        type == 'kana_to_romaji' ||
        type == 'dokkai') {
      _checkAnswer();
    }
  }

  void _onJpSelected(String jp) {
    setState(() => _matchingJpSelected = jp);
  }

  void _onIdSelected(String id) {
    if (_matchingJpSelected == null) return;
    setState(() {
      _matchedPairs[_matchingJpSelected!] = id;
      _matchingJpSelected = null;
    });

    final currentQ = widget.questions[_currentIndex];
    if (_matchedPairs.length == currentQ.pairs!.length) {
      _checkAnswer();
    }
  }

  void _checkAnswer() {
    final currentQ = widget.questions[_currentIndex];
    bool correct = false;

    if (currentQ.type == 'matching') {
      correct = true;
      for (final pair in currentQ.pairs!) {
        if (_matchedPairs[pair.jp] != pair.id) {
          correct = false;
          break;
        }
      }
    } else if (currentQ.type == 'fill_blank' ||
        currentQ.type == 'translation') {
      correct = _textController.text.trim().toLowerCase() ==
          currentQ.correctAnswer.toLowerCase();
    } else {
      correct = _selectedAnswer != null &&
          _selectedAnswer!.trim().toLowerCase() ==
              currentQ.correctAnswer.trim().toLowerCase();
    }

    setState(() {
      _isCorrect = correct;
      _showExplanation = true;
    });

    if (correct) {
      inject<UserProgressRepository>().addXp(10);
      context.read<UserProgressBloc>().add(const UserProgressEvent.started());
    }
  }

  void _nextQuestion() {
    // Extract kanji from the current question before moving on
    final q = widget.questions[_currentIndex];
    _seenKanji.addAll(
      QuizQuestionCard.extractKanji('${q.prompt} ${q.passage ?? ''}'),
    );

    if (_currentIndex < widget.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _showExplanation = false;
        _textController.clear();
        _setupMatching();
      });
    } else {
      _showResult();
    }
  }

  void _showResult() {
    context.router.pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sesi Selesai! Kamu dapat XP baru.'),
        backgroundColor: AppColors.mint,
      ),
    );
  }

  void _showDetail() {
    QuizDetailPopup.show(
      context,
      question: widget.questions[_currentIndex],
      userAnswer: _selectedAnswer ?? _textController.text,
      isCorrect: _isCorrect,
    );
  }

  void _startListening() async {
    if (_isSpeechAvailable) {
      setState(() => _isListening = true);
      await _speech.listen(
        onResult: (result) {
          setState(() {
            _recognizedText = result.recognizedWords;
            if (result.finalResult) _onAnswerSelected(_recognizedText);
          });
        },
      );
    }
  }

  void _stopListening() async {
    await _speech.stop();
    setState(() => _isListening = false);
  }

  @override
  Widget build(BuildContext context) {
    final currentQ = widget.questions[_currentIndex];
    final canCheck = currentQ.type == 'matching'
        ? _matchedPairs.length == currentQ.pairs?.length
        : (_selectedAnswer != null || _textController.text.isNotEmpty);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: QuizHeader(
              onClose: () => context.router.pop(),
              question: currentQ,
            ),
          ),
          QuizProgress(
            currentIndex: _currentIndex,
            totalQuestions: widget.questions.length,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSetting.setWidth(24),
                vertical: AppSetting.setHeight(16),
              ),
              child: Column(
                children: [
                  if (currentQ.type.toLowerCase().trim() != 'listening') ...[
                    QuizQuestionCard(
                      question: currentQ,
                      seenKanji: _seenKanji,
                      onSpeak: (text) => inject<TtsRepository>()
                          .speak(_adjustTextForTTS(text)),
                    ),
                    Space.h(24),
                  ],
                  QuizInteractionArea(
                    question: currentQ,
                    selectedAnswer: _selectedAnswer,
                    showExplanation: _showExplanation,
                    onAnswerSelected: _onAnswerSelected,
                    onSpeak: (text) => inject<TtsRepository>()
                        .speak(_adjustTextForTTS(text)),
                    textController: _textController,
                    isListening: _isListening,
                    recognizedText: _recognizedText,
                    onStartListening: _startListening,
                    onStopListening: _stopListening,
                    matchingJpSelected: _matchingJpSelected,
                    matchedPairs: _matchedPairs,
                    shuffledMatchIds: _shuffledMatchIds,
                    onMatchingJpSelected: _onJpSelected,
                    onMatchingIdSelected: _onIdSelected,
                    speed: _speed,
                  ),
                  if (_showExplanation) ...[
                    Space.h(32),
                    QuizExplanationBanner(
                      question: currentQ,
                      isCorrect: _isCorrect,
                      onDetail: _showDetail,
                    ),
                  ],
                  Space.h(40),
                ],
              ),
            ),
          ),
          QuizFooter(
            showExplanation: _showExplanation,
            canCheck: canCheck &&
                currentQ.type != 'listening' &&
                currentQ.type != 'multiple_choice' &&
                currentQ.type != 'kana_to_romaji' &&
                currentQ.type != 'dokkai',
            onCheck: _checkAnswer,
            onNext: _nextQuestion,
          ),
        ],
      ),
    );
  }
}
