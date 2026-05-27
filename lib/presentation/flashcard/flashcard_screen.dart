import 'dart:convert';
import 'dart:math';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/presentation/widgets/app_progress_widgets.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/application/user/user_progress_bloc.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/asset_json_datasource.dart';

import 'package:my_japan_tools/domain/models/flashcard/flashcard_type.dart';
import 'package:my_japan_tools/domain/models/flashcard/flashcard_mode.dart';
import 'package:my_japan_tools/domain/models/flashcard/flashcard_direction.dart';
import 'package:my_japan_tools/utils/japanese/romaji_matcher.dart';
import 'package:jp_transliterate/jp_transliterate.dart';

import 'widgets/flashcard_display.dart';
import 'widgets/flashcard_footer.dart';
import 'widgets/flashcard_finished_view.dart';

@RoutePage()
class FlashcardScreen extends StatefulWidget {
  final List<String> typeStrings;
  final List<String> levels;
  final int limit;
  final FlashcardMode mode;
  final bool showFurigana;
  final String vocabLevel;
  final String vocabScript;

  const FlashcardScreen({
    super.key,
    this.typeStrings = const ['hiragana'],
    this.levels = const ['N5'],
    this.limit = 20,
    this.mode = FlashcardMode.memorization,
    this.showFurigana = true,
    this.vocabLevel = 'Semua',
    this.vocabScript = 'mix',
  });

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  final TtsRepository _tts = inject<TtsRepository>();
  final AssetJsonDataSource _assetDataSource = AssetJsonDataSource();

  bool _isFlipped = false;
  bool _isFinished = false;
  List<Map<String, dynamic>> _items = [];
  int _currentIndex = 0;
  bool _isLoading = true;

  final TextEditingController _answerController = TextEditingController();
  bool _isAnswered = false;
  bool _isCorrect = false;

  // multiple choice state
  List<String> _currentChoices = [];
  String _correctChoice = '';
  String? _selectedChoice;
  FlashcardDirection _currentDirection = FlashcardDirection.forward;

  final List<Map<String, dynamic>> _correctItems = [];
  final List<Map<String, dynamic>> _incorrectItems = [];

  List<TransliterationData>? _currentTransliterations;

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    List<Map<String, dynamic>> combinedData = [];
    final List<FlashcardType> types = widget.typeStrings
        .map(
          (s) => FlashcardType.values.firstWhere(
            (e) => e.name == s,
            orElse: () => FlashcardType.hiragana,
          ),
        )
        .toList();

    for (var type in types) {
      if (type == FlashcardType.kanji) {
        // Load one file per selected level
        for (final lv in widget.levels) {
          final kanjiFile = 'kanji_mnemonics_${lv.toLowerCase()}.json';
          try {
            final resp = await rootBundle.loadString('assets/data/$kanjiFile');
            final rawList = json.decode(resp) as List<dynamic>;
            combinedData.addAll(
              rawList.map((e) {
                final map = Map<String, dynamic>.from(e as Map);
                map['_ui_type'] = type.name;
                return map;
              }),
            );
          } catch (e) {
            debugPrint("Error loading $kanjiFile: $e");
          }
        }
        continue;
      }

      if (type == FlashcardType.vocabulary) {
        try {
          final rawList = await _assetDataSource.loadJsonListChunks(
            'assets/data/vocabulary',
          );
          var vocabItems = rawList.map((e) {
            final map = Map<String, dynamic>.from(e);
            map['_ui_type'] = type.name;
            return map;
          }).toList();

          if (widget.vocabLevel != 'Semua') {
            vocabItems = vocabItems
                .where((e) => e['jlpt_level'] == widget.vocabLevel)
                .toList();
          }
          switch (widget.vocabScript) {
            case 'hiragana':
              vocabItems = vocabItems
                  .where(
                    (e) => e['kanji'] == null && !_hasKatakana(e['kana'] ?? ''),
                  )
                  .toList();
            case 'katakana':
              vocabItems = vocabItems
                  .where((e) => _hasKatakana(e['kana'] ?? ''))
                  .toList();
            case 'kanji':
              vocabItems = vocabItems
                  .where(
                    (e) =>
                        e['kanji'] != null && e['kanji'].toString().isNotEmpty,
                  )
                  .toList();
          }
          combinedData.addAll(vocabItems);
        } catch (e) {
          debugPrint("Error loading vocabulary chunks: $e");
        }
        continue;
      }

      String fileName = "";
      switch (type) {
        case FlashcardType.hiragana:
          fileName = 'hiragana.json';
          break;
        case FlashcardType.katakana:
          fileName = 'katakana.json';
          break;
        case FlashcardType.vocabulary:
          break;
        case FlashcardType.kanji:
          break;
      }

      try {
        final String response = await rootBundle.loadString(
          'assets/data/$fileName',
        );
        final List<dynamic> rawList = await json.decode(response);
        final List<Map<String, dynamic>> typedList = rawList.map((e) {
          final map = Map<String, dynamic>.from(e as Map);
          map['_ui_type'] = type.name;
          return map;
        }).toList();

        combinedData.addAll(typedList);
      } catch (e) {
        debugPrint("Error loading $fileName: $e");
      }
    }

    combinedData.shuffle();
    if (widget.limit > 0 && combinedData.length > widget.limit) {
      combinedData = combinedData.take(widget.limit).toList();
    }

    if (mounted) {
      setState(() {
        _items = combinedData;
        _isLoading = false;
        if (_items.isNotEmpty) {
          _randomizeDirectionForCard(_items[0]);
          _updateTransliterations(_items[_currentIndex]);
          if (widget.mode == FlashcardMode.multipleChoice) {
            _correctChoice = _getAnswerText(_items[0]);
            _currentChoices = _generateChoices(_items[0]);
          }
        }
      });
    }
  }

  bool _hasKatakana(String text) =>
      text.runes.any((c) => c >= 0x30A1 && c <= 0x30FA);

  void _randomizeDirectionForCard(Map<String, dynamic> item) {
    final type = item['_ui_type'] ?? '';
    if (widget.mode == FlashcardMode.multipleChoice &&
        (type == 'kanji' || type == 'vocabulary')) {
      _currentDirection = Random().nextBool()
          ? FlashcardDirection.forward
          : FlashcardDirection.reverse;
    } else {
      _currentDirection = FlashcardDirection.forward;
    }
  }

  FlashcardMode _effectiveMode(Map<String, dynamic> item) {
    final type = item['_ui_type'] ?? '';
    if ((type == 'hiragana' || type == 'katakana') &&
        widget.mode == FlashcardMode.multipleChoice) {
      return FlashcardMode.quiz;
    }
    return widget.mode;
  }

  String _getJapaneseText(Map<String, dynamic> item) {
    if (item['kanji'] != null && item['kanji'].toString().isNotEmpty) {
      return item['kanji'];
    }
    return item['kana'] ?? item['character'] ?? '';
  }

  String _getMeaningText(Map<String, dynamic> item) {
    final type = item['_ui_type'] ?? '';
    if (type == 'kanji') return item['meaning_id'] ?? item['meaning'] ?? '';
    if (type == 'vocabulary') {
      return item['meaning_id'] ?? item['meaning'] ?? '';
    }
    return item['romaji'] ?? item['meaning_id'] ?? '';
  }

  String _getAnswerText(Map<String, dynamic> item) {
    return _currentDirection == FlashcardDirection.reverse
        ? _getJapaneseText(item)
        : _getMeaningText(item);
  }

  List<String> _generateChoices(Map<String, dynamic> item) {
    final correct = _getAnswerText(item);
    final type = item['_ui_type'] ?? '';

    final sameType = _items
        .where((e) => e['_ui_type'] == type && e != item)
        .toList();
    sameType.shuffle();

    final distractors = <String>[];
    for (final e in sameType) {
      final ans = _getAnswerText(e);
      if (ans.isNotEmpty && ans != correct && !distractors.contains(ans)) {
        distractors.add(ans);
        if (distractors.length >= 3) break;
      }
    }

    if (distractors.length < 3) {
      final others = _items.where((e) => e != item).toList();
      others.shuffle();
      for (final e in others) {
        final ans = _getAnswerText(e);
        if (ans.isNotEmpty && ans != correct && !distractors.contains(ans)) {
          distractors.add(ans);
          if (distractors.length >= 3) break;
        }
      }
    }

    final choices = [correct, ...distractors.take(3)];
    choices.shuffle();
    return choices;
  }

  void _selectChoice(String choice) {
    if (_isAnswered) return;
    setState(() {
      _selectedChoice = choice;
      _isCorrect = choice == _correctChoice;
      _isAnswered = true;
    });
  }

  void _updateTransliterations(Map<String, dynamic> item) {
    final text = item['kanji'] ?? item['kana'] ?? item['character'] ?? '';
    if (text.isEmpty) return;
    JpTransliterate.transliterateWords(kanji: text).then((value) {
      if (mounted) setState(() => _currentTransliterations = value);
    });
  }

  void _toggleFlip() => setState(() => _isFlipped = !_isFlipped);

  void _nextCard({bool? isCorrectOverride}) {
    final effectiveMode = _effectiveMode(_items[_currentIndex]);
    bool isActuallyCorrect = false;
    if (effectiveMode == FlashcardMode.quiz ||
        effectiveMode == FlashcardMode.multipleChoice) {
      isActuallyCorrect = _isCorrect;
    } else {
      isActuallyCorrect = isCorrectOverride ?? false;
    }

    if (isActuallyCorrect) {
      _correctItems.add(_items[_currentIndex]);
    } else {
      _incorrectItems.add(_items[_currentIndex]);
    }

    if (_currentIndex < _items.length - 1) {
      setState(() {
        _isFlipped = false;
        _currentIndex++;
        _answerController.clear();
        _isAnswered = false;
        _isCorrect = false;
        _selectedChoice = null;
        _currentTransliterations = null;
        _randomizeDirectionForCard(_items[_currentIndex]);
        _updateTransliterations(_items[_currentIndex]);
        if (widget.mode == FlashcardMode.multipleChoice) {
          _correctChoice = _getAnswerText(_items[_currentIndex]);
          _currentChoices = _generateChoices(_items[_currentIndex]);
        }
      });
    } else {
      setState(() => _isFinished = true);
      context.read<UserProgressBloc>().add(
        UserProgressEvent.addXp(_items.length * 10),
      );
    }
  }

  void _checkAnswer(Map<String, dynamic> item) {
    if (_answerController.text.isEmpty) return;
    final type = item['_ui_type'] ?? '';
    String target = (type == 'kanji')
        ? (item['on_yomi'] ?? item['kun_yomi'] ?? '')
        : (item['romaji'] ?? '');
    final isMatch = RomajiMatcher.isMatch(_answerController.text, target);

    setState(() {
      _isCorrect = isMatch;
      _isAnswered = true;
      _isFlipped = true;
    });
  }

  @override
  void dispose() {
    _tts.stop();
    _answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_items.isEmpty) return _buildEmptyState();
    if (_isFinished) {
      return FlashcardFinishedView(
        totalCards: _items.length,
        correctItems: _correctItems,
        incorrectItems: _incorrectItems,
        onFinish: () => context.router.back(),
        onRestart: () => setState(() {
          _items.shuffle();
          _currentIndex = 0;
          _isFlipped = false;
          _isFinished = false;
          _isAnswered = false;
          _isCorrect = false;
          _selectedChoice = null;
          _correctItems.clear();
          _incorrectItems.clear();
          _randomizeDirectionForCard(_items[0]);
          _updateTransliterations(_items[0]);
          if (widget.mode == FlashcardMode.multipleChoice) {
            _correctChoice = _getAnswerText(_items[0]);
            _currentChoices = _generateChoices(_items[0]);
          }
        }),
      );
    }

    final currentItem = _items[_currentIndex];
    final effectiveMode = _effectiveMode(currentItem);
    final progress = (_currentIndex + 1) / _items.length;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, progress),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: FlashcardDisplay(
                          item: currentItem,
                          isFlipped: _isFlipped,
                          mode: effectiveMode,
                          direction: _currentDirection,
                          transliterations: _currentTransliterations,
                          selectedTypes: widget.typeStrings,
                          answerController: _answerController,
                          onFlip: _toggleFlip,
                          onCheckAnswer: _checkAnswer,
                          showFurigana: widget.showFurigana,
                          choices: _currentChoices,
                          correctChoice: _correctChoice,
                          selectedChoice: _selectedChoice,
                          onSelectChoice: _selectChoice,
                          onSpeak: () {
                            final type = currentItem['_ui_type'] ?? '';
                            String speakText = (type == 'kanji')
                                ? (currentItem['kanji'] ?? '')
                                : (currentItem['kana'] ??
                                      currentItem['character'] ??
                                      '');

                            if (speakText.contains(' ')) {
                              speakText = speakText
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

                            _tts.speak(speakText);
                          },
                        ), // FlashcardDisplay
                      ), // Padding
                    ), // Center
                  ), // ConstrainedBox
                ), // SingleChildScrollView
              ), // LayoutBuilder
            ), // Expanded
            FlashcardFooter(
              mode: effectiveMode,
              isAnswered: _isAnswered,
              isCorrect: _isCorrect,
              isFlipped: _isFlipped,
              onNext: () => _nextCard(),
              onAction: (label) {
                bool isCorrectOverride = label == "Good" || label == "Easy";
                _nextCard(isCorrectOverride: isCorrectOverride);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.layers_rounded, size: 64.sp, color: AppColors.textDim),
            SizedBox(height: 16.h),
            Text(
              "No cards found for this criteria",
              style: Style().latin(fontSize: 16.sp),
            ),
            TextButton(
              onPressed: () => context.router.back(),
              child: const Text("Go Back"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double progress) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppIconButton(
                icon: Icons.close_rounded,
                onPressed: () => context.router.back(),
              ),
              Expanded(
                child: Text(
                  "Flashcards",
                  style: Style().latin(
                    fontSize: 52.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              AppIconButton(
                icon: Icons.refresh_rounded,
                onPressed: () => setState(() {
                  _items.shuffle();
                  _currentIndex = 0;
                  _isFlipped = false;
                  _isAnswered = false;
                  _isCorrect = false;
                  _selectedChoice = null;
                  _randomizeDirectionForCard(_items[0]);
                  _updateTransliterations(_items[0]);
                  if (widget.mode == FlashcardMode.multipleChoice) {
                    _correctChoice = _getAnswerText(_items[0]);
                    _currentChoices = _generateChoices(_items[0]);
                  }
                }),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: AppProgressBar(
                    progress: progress,
                    color: AppColors.lavender,
                    height: 8.h,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                "${_currentIndex + 1} / ${_items.length}",
                style: Style().latin(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
