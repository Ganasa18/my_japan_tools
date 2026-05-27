import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class VocabHeroCard extends StatelessWidget {
  final VocabEntry entry;
  final bool hideFurigana;

  const VocabHeroCard({
    super.key,
    required this.entry,
    required this.hideFurigana,
  });

  Color get _levelColor {
    return switch ((entry.jlptLevel ?? 'COMMON').toUpperCase()) {
      'N5' => AppColors.mint,
      'N4' => AppColors.blue,
      'N3' => AppColors.lavender,
      'N2' => const Color(0xFFF0A040),
      'N1' => AppColors.coral,
      _ => AppColors.lavender,
    };
  }

  @override
  Widget build(BuildContext context) {
    final lc = _levelColor;
    final jp = entry.kanji?.isNotEmpty == true ? entry.kanji! : entry.kana;
    final showKana =
        !hideFurigana && entry.kanji != null && entry.kanji != entry.kana;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: lc.withValues(alpha: 0.28)),
      ),
      child: Column(
        children: [
          if (showKana)
            Text(
              entry.kana,
              style: Style().jp(
                fontSize: 28.sp,
                fontWeight: FontWeight.w600,
                color: lc,
                letterSpacing: 2,
              ),
              textAlign: TextAlign.center,
            ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              jp,
              style: Style().jp(
                fontSize: jp.length > 4 ? 110.sp : 220.sp,
                fontWeight: FontWeight.w600,
                height: 1.1,
                color: lc,
              ),
              textAlign: TextAlign.center,
              softWrap: true,
            ),
          ),
          hideFurigana
              ? Container(
                  height: 28,
                  width: 160,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceHi,
                    borderRadius: BorderRadius.circular(8),
                  ),
                )
              : Text(
                  entry.meaningId,
                  style: Style().latin(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                    height: 1.25,
                  ),
                  textAlign: TextAlign.center,
                ),
          if (!hideFurigana) ...[
            const SizedBox(height: 5),
            Text(
              entry.romaji,
              style: Style().latin(
                fontSize: 32.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textMuted,
                letterSpacing: 0.8,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 6,
            runSpacing: 6,
            children: [
              AppPill(
                text: (entry.jlptLevel ?? 'COMMON').toUpperCase(),
                color: AppColors.lavender.withValues(alpha: 0.18),
                textColor: AppColors.lavender,
                fontSize: 28.sp,
              ),
              AppPill(
                text: entry.category.toUpperCase(),
                color: AppColors.textMuted.withValues(alpha: 0.16),
                textColor: AppColors.textMuted,
                fontSize: 28.sp,
              ),
              AppPill(
                text: 'COMMON',
                color: AppColors.mint.withValues(alpha: 0.18),
                textColor: AppColors.mint,
                fontSize: 28.sp,
              ),
            ],
          ),
          const SizedBox(height: 14),
          // const Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     _HeroAction(
          //       icon: Icons.volume_up_rounded,
          //       label: 'Listen',
          //       color: AppColors.blue,
          //       filled: true,
          //     ),
          //     const SizedBox(width: 8),
          //     _HeroAction(
          //       icon: Icons.mic_rounded,
          //       label: 'Practice',
          //       color: AppColors.textMuted,
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}

class _HeroAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool filled;

  const _HeroAction({
    required this.icon,
    required this.label,
    required this.color,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: filled ? color.withValues(alpha: 0.14) : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        border: filled ? null : Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.sp, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: Style().latin(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
