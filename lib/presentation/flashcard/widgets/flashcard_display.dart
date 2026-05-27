import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/presentation/flashcard/widgets/flashcard_multiple_choice_view.dart';
import 'package:my_japan_tools/presentation/flashcard/widgets/flashcard_reading_chips.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/domain/models/flashcard/flashcard_mode.dart';
import 'package:my_japan_tools/domain/models/flashcard/flashcard_direction.dart';
import 'package:jp_transliterate/jp_transliterate.dart';

class FlashcardDisplay extends StatelessWidget {
  final Map<String, dynamic> item;
  final bool isFlipped;
  final FlashcardMode mode;
  final FlashcardDirection direction;
  final List<TransliterationData>? transliterations;
  final List<String> selectedTypes;
  final TextEditingController answerController;
  final VoidCallback onFlip;
  final Function(Map<String, dynamic>) onCheckAnswer;
  final VoidCallback onSpeak;
  final bool showFurigana;
  final List<String> choices;
  final String correctChoice;
  final String? selectedChoice;
  final Function(String)? onSelectChoice;

  const FlashcardDisplay({
    super.key,
    required this.item,
    required this.isFlipped,
    required this.mode,
    this.direction = FlashcardDirection.forward,
    required this.transliterations,
    required this.selectedTypes,
    required this.answerController,
    required this.onFlip,
    required this.onCheckAnswer,
    required this.onSpeak,
    this.showFurigana = true,
    this.choices = const [],
    this.correctChoice = '',
    this.selectedChoice,
    this.onSelectChoice,
  });

  @override
  Widget build(BuildContext context) {
    if (mode == FlashcardMode.multipleChoice) {
      return FlashcardMultipleChoiceView(
        item: item,
        direction: direction,
        selectedChoice: selectedChoice,
        correctChoice: correctChoice,
        choices: choices,
        onSelectChoice: onSelectChoice,
        onSpeak: onSpeak,
        kanaFallback: isFlipped ? _buildBack() : _buildQuizFront(),
      );
    }

    if (mode == FlashcardMode.quiz) {
      return isFlipped ? _buildBack() : _buildQuizFront();
    }

    return GestureDetector(
      onTap: onFlip,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, animation) {
          final rotate = Tween(begin: 1.57, end: 0.0).animate(animation);
          return AnimatedBuilder(
            animation: rotate,
            child: child,
            builder: (context, child) => Transform(
              transform: Matrix4.rotationY(rotate.value),
              alignment: Alignment.center,
              child: child,
            ),
          );
        },
        child: isFlipped ? _buildBack() : _buildFront(),
      ),
    );
  }

  String _japaneseText() {
    if (item['kanji'] != null && item['kanji'].toString().isNotEmpty) {
      return item['kanji'];
    }
    final type = item['_ui_type'] ?? '';
    if (type == 'kanji') return item['kanji'] ?? '';
    return item['kana'] ?? item['character'] ?? '';
  }

  String _meaningText() {
    final type = item['_ui_type'] ?? '';
    if (type == 'kanji') return item['meaning_id'] ?? item['meaning'] ?? '';
    if (type == 'vocabulary')
      return item['meaning_id'] ?? item['meaning'] ?? '';
    return item['romaji'] ?? item['meaning_id'] ?? '';
  }

  Widget _buildQuizFront() {
    final isReverse = direction == FlashcardDirection.reverse;
    final text = isReverse ? _meaningText() : _japaneseText();
    final pillLabel = isReverse ? "TEBAK KARAKTER" : "TEBAK ROMAJI";

    return AppCard(
      key: const ValueKey("quiz_front"),
      width: double.infinity,
      color: AppColors.surfaceHi,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AppPill(text: pillLabel, color: AppColors.blue),
            SizedBox(height: 30.h),
            Text(
              text,
              style: isReverse
                  ? Style().latin(
                      fontSize: text.length > 20 ? 150.sp : 250.sp,
                      fontWeight: FontWeight.bold,
                    )
                  : Style().jp(
                      fontSize: text.length > 2 ? 150.sp : 250.sp,
                      fontWeight: FontWeight.bold,
                    ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: TextField(
                controller: answerController,
                autofocus: true,
                textAlign: TextAlign.center,
                style: Style().latin(
                  fontSize: 72.sp,
                  fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  hintText: "Type Romaji...",
                  hintStyle: Style().latin(color: AppColors.textDim),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.line),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.blue, width: 2),
                  ),
                ),
                onSubmitted: (_) => onCheckAnswer(item),
              ),
            ),
            SizedBox(height: 20.h),
            TextButton(
              onPressed: () => onCheckAnswer(item),
              child: Text(
                "Check Answer",
                style: Style().latin(
                  color: AppColors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFront() {
    final type = item['_ui_type'] ?? '';
    final isReverse = direction == FlashcardDirection.reverse;
    final bool canShowFurigana =
        showFurigana &&
        transliterations != null &&
        type == 'vocabulary' &&
        !isReverse;
    final String promptText = isReverse ? _meaningText() : _japaneseText();

    return Container(
      key: const ValueKey(true),
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isReverse ? "KARAKTER" : type.toUpperCase(),
              style: Style().latin(
                fontSize: 42.sp,
                color: AppColors.textMuted,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 24.h),
            if (canShowFurigana)
              FuriganaText(
                transliterations: transliterations!,
                style: Style().jp(
                  fontSize: promptText.length > 4 ? 52.sp : 80.sp,
                  fontWeight: FontWeight.bold,
                ),
                rubyStyle: Style().jp(
                  fontSize: 42.sp,
                  color: AppColors.textMuted,
                ),
              )
            else if (isReverse)
              Text(
                promptText,
                style: Style().latin(
                  fontSize: promptText.length > 20 ? 52.sp : 62.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                ),
                textAlign: TextAlign.center,
              )
            else
              Text(
                promptText,
                style: Style().jp(
                  fontSize: promptText.length > 2 ? 80.sp : 200.sp,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            SizedBox(height: 40.h),
            Text(
              "Tap to reveal",
              style: Style().latin(fontSize: 42.sp, color: AppColors.textDim),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBack() {
    final type = item['_ui_type'] ?? '';
    final japaneseText = _japaneseText();
    final meaningText = _meaningText();

    return Container(
      key: const ValueKey(false),
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "REVEALED",
              style: Style().latin(
                fontSize: 42.sp,
                color: AppColors.textMuted,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 14.h),
            Text(
              japaneseText,
              style: Style().jp(
                fontSize: japaneseText.length > 3 ? 100.sp : 250.sp,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            FlashcardReadingChips(item: item, type: type, allCorrect: true),
            SizedBox(height: 16.h),
            Text(
              meaningText,
              style: Style().latin(
                fontSize: meaningText.length > 20 ? 52.sp : 82.sp,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 18.h),
            GestureDetector(
              onTap: onSpeak,
              child: Container(
                width: 110.w,
                height: 110.w,
                decoration: BoxDecoration(
                  color: AppColors.surfaceHi,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: AppColors.line),
                ),
                child: Center(
                  child: Icon(
                    Icons.volume_up_rounded,
                    size: 62.sp,
                    color: AppColors.blue,
                  ),
                ),
              ),
            ),
            if (type == 'vocabulary') FlashcardExampleCard(item: item),
          ],
        ),
      ),
    );
  }
}
