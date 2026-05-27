// lib/presentation/sensei/widgets/grammar_card.dart
import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/sensei/sensei_models.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class GrammarCard extends StatelessWidget {
  final GrammarNote note;
  final VoidCallback? onSpeak;
  final bool isSpeaking;

  const GrammarCard({
    super.key,
    required this.note,
    this.onSpeak,
    this.isSpeaking = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blue.withValues(alpha: 0.08),
        border: Border.all(color: AppColors.blue.withValues(alpha: 0.20)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bolt_rounded, size: 13, color: AppColors.blue),
              const SizedBox(width: 5),
              Text(
                'Grammar · ${note.pattern}',
                style: Style().latin(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.blue,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            note.meaning,
            style: Style().latin(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surfaceHi,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        note.example,
                        style: Style().jp(fontSize: 14, color: AppColors.text),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        note.exampleTranslation,
                        style: Style().latin(
                          fontSize: 11,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                if (onSpeak != null)
                  InkWell(
                    onTap: onSpeak,
                    borderRadius: BorderRadius.circular(99),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: isSpeaking
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.blue,
                              ),
                            )
                          : const Icon(
                              Icons.volume_up_rounded,
                              size: 16,
                              color: AppColors.blue,
                            ),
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
