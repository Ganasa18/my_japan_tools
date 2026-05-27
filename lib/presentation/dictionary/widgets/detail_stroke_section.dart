import 'package:flutter/material.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/presentation/widgets/kanji_stroke_animator.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class StrokeOrderSection extends StatelessWidget {
  final String character;
  final GlobalKey<KanjiStrokeAnimatorState> animatorKey;

  const StrokeOrderSection({super.key, required this.character, required this.animatorKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'STROKE ORDER',
                  style: Style().latin(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.textDim, letterSpacing: 1.6),
                ),
                GestureDetector(
                  onTap: () => animatorKey.currentState?.replay(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.mint.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(color: AppColors.mint.withValues(alpha: 0.22)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.play_arrow_rounded, color: AppColors.mint, size: 14),
                        const SizedBox(width: 4),
                        Text('Replay', style: Style().latin(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.mint)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              children: [
                KanjiStrokeAnimator(key: animatorKey, text: character, size: AppSetting.setWidth(160)),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.only(top: 10),
                  decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.line))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Animated drawing', style: Style().latin(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textDim, letterSpacing: 0.4)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceHi,
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: AppColors.line),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.edit_rounded, color: AppColors.textMuted, size: 12),
                            const SizedBox(width: 4),
                            Text('Practice', style: Style().latin(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textMuted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
