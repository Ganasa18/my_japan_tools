import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/flashcard/flashcard_direction.dart';
import 'package:my_japan_tools/presentation/flashcard/widgets/flashcard_choice_grid.dart';
import 'package:my_japan_tools/presentation/flashcard/widgets/flashcard_reading_chips.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class FlashcardMultipleChoiceView extends StatelessWidget {
  final Map<String, dynamic> item;
  final FlashcardDirection direction;
  final String? selectedChoice;
  final String correctChoice;
  final List<String> choices;
  final Function(String)? onSelectChoice;
  final VoidCallback onSpeak;
  final Widget kanaFallback;

  const FlashcardMultipleChoiceView({
    super.key,
    required this.item,
    required this.direction,
    required this.selectedChoice,
    required this.correctChoice,
    required this.choices,
    required this.onSpeak,
    required this.kanaFallback,
    this.onSelectChoice,
  });

  @override
  Widget build(BuildContext context) {
    final type = item['_ui_type'] ?? '';
    final isKana = type == 'hiragana' || type == 'katakana';
    if (isKana) return kanaFallback;

    final isReverse = direction == FlashcardDirection.reverse;
    final isAnswered = selectedChoice != null;
    final isCorrect = isAnswered && selectedChoice == correctChoice;
    final japaneseText = _japaneseText();
    final meaningText = _meaningText();

    return Column(
      children: [
        if (isAnswered && !isCorrect) ...[
          _WrongBanner(),
          SizedBox(height: 16.h),
        ],
        if (!isReverse) ...[
          _Label(isAnswered ? "CORRECT ANSWER" : "WHAT DOES THIS MEAN?"),
          SizedBox(height: 14.h),
          Text(
            japaneseText,
            style: Style().jp(
              fontSize: japaneseText.length > 3 ? 150.sp : 250.sp,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          if (isAnswered) SizedBox(height: 12.h),
          if (isAnswered) FlashcardReadingChips(item: item, type: type, allCorrect: true),
          if (isAnswered) SizedBox(height: 12.h),
          if (isAnswered)
            Text(
              meaningText,
              style: Style().latin(fontSize: 36.sp, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
        ] else ...[
          if (isAnswered) FlashcardReadingChips(item: item, type: type, allCorrect: true),
          if (isAnswered) SizedBox(height: 18.h),
          _Label(isAnswered ? "CORRECT ANSWER" : "PICK THE KANJI FOR", fontSize: 42.sp),
          SizedBox(height: 16.h),
          Text(
            meaningText,
            style: Style().latin(
              fontSize: meaningText.length > 30
                  ? 52.sp
                  : meaningText.length > 15
                      ? 64.sp
                      : 80.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
            textAlign: TextAlign.center,
          ),
          if (isAnswered) SizedBox(height: 12.h),
          if (isAnswered)
            Text(
              japaneseText,
              style: Style().jp(fontSize: 82.sp, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
        ],
        SizedBox(height: 20.h),
        _SpeakButton(onTap: onSpeak),
        SizedBox(height: 18.h),
        if (isAnswered && type == 'vocabulary') FlashcardExampleCard(item: item),
        if (isAnswered && type == 'vocabulary') SizedBox(height: 18.h),
        isReverse
            ? FlashcardKanjiGrid(
                choices: choices,
                correctChoice: correctChoice,
                selectedChoice: selectedChoice,
                isAnswered: isAnswered,
                onSelectChoice: onSelectChoice,
              )
            : FlashcardMeaningGrid(
                choices: choices,
                correctChoice: correctChoice,
                selectedChoice: selectedChoice,
                isAnswered: isAnswered,
                onSelectChoice: onSelectChoice,
              ),
      ],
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
    if (type == 'vocabulary') return item['meaning_id'] ?? item['meaning'] ?? '';
    return item['romaji'] ?? item['meaning_id'] ?? '';
  }
}

class _WrongBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.coral.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.coral.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.close_rounded, size: 14.sp, color: AppColors.coral),
          SizedBox(width: 8.w),
          Text(
            "Not quite — try this one",
            style: Style().latin(fontSize: 32.sp, fontWeight: FontWeight.bold, color: AppColors.coral),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  final double? fontSize;
  const _Label(this.text, {this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Style().latin(
        fontSize: fontSize ?? 42.sp,
        color: AppColors.textMuted,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );
  }
}

class _SpeakButton extends StatelessWidget {
  final VoidCallback onTap;
  const _SpeakButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 92.w,
        height: 92.w,
        decoration: BoxDecoration(
          color: AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.line),
        ),
        child: Center(
          child: Icon(Icons.volume_up_rounded, size: 42.sp, color: AppColors.blue),
        ),
      ),
    );
  }
}