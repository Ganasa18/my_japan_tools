import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class FlashcardReadingChips extends StatelessWidget {
  final Map<String, dynamic> item;
  final String type;
  final bool allCorrect;

  const FlashcardReadingChips({
    super.key,
    required this.item,
    required this.type,
    this.allCorrect = false,
  });

  @override
  Widget build(BuildContext context) {
    final chips = <({String text, Color color, String kind})>[];

    if (type == 'kanji') {
      final onYomi = (item['on_yomi'] ?? item['onyomi'] ?? '').toString();
      final kunYomi = (item['kun_yomi'] ?? item['kunyomi'] ?? '').toString();
      for (final r in onYomi
          .split(RegExp(r'[、,]'))
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty && e != '-')) {
        chips.add((text: r, color: AppColors.blue, kind: 'on'));
      }
      for (final r in kunYomi
          .split(RegExp(r'[、,]'))
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty && e != '-')) {
        chips.add((
          text: r.replaceAll('.', ''),
          color: AppColors.mint,
          kind: 'kun',
        ));
      }
    } else if (type == 'vocabulary') {
      final kana = (item['kana'] ?? '').toString();
      if (kana.isNotEmpty) {
        chips.add((text: kana, color: AppColors.lavender, kind: 'kana'));
      }
    }

    if (chips.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      alignment: WrapAlignment.center,
      children: chips
          .map((c) => _ReadingPill(text: c.text, color: c.color, correct: allCorrect))
          .toList(),
    );
  }
}

class FlashcardExampleCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const FlashcardExampleCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final jp = item['example_sentence_jp'] ?? item['example_word_jp'] ?? '';
    final id = item['example_sentence_id'] ??
        item['example_word_id'] ??
        item['example_word_romaji'] ??
        '';
    if (jp.isEmpty && id.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: EdgeInsets.all(14.w),
      margin: EdgeInsets.only(top: 24.h),
      decoration: BoxDecoration(
        color: AppColors.lavender.withValues(alpha: 0.06),
        border: Border.all(color: AppColors.lavender.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, size: 28.sp, color: AppColors.lavender),
              SizedBox(width: 6.w),
              Text(
                "SENTENCE EXAMPLE",
                style: Style().latin(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.lavender,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(jp, style: Style().jp(fontSize: 40.sp, height: 1.6)),
          if (id.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Text(
              id,
              style: Style().latin(fontSize: 32.sp, color: AppColors.textMuted),
            ),
          ],
        ],
      ),
    );
  }
}

class _ReadingPill extends StatelessWidget {
  final String text;
  final Color color;
  final bool correct;

  const _ReadingPill({
    required this.text,
    required this.color,
    this.correct = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: correct ? 0.15 : 0.06),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: color.withValues(alpha: correct ? 0.6 : 0.25),
          width: 1.5,
        ),
      ),
      child: Text(
        text,
        style: Style().jp(
          fontSize: 52.sp,
          fontWeight: FontWeight.w600,
          color: color,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}
