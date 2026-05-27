import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class QuizProgress extends StatelessWidget {
  final int currentIndex;
  final int totalQuestions;

  const QuizProgress({
    super.key,
    required this.currentIndex,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (currentIndex + 1) / totalQuestions;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.surfaceHi,
              color: AppColors.mint,
              minHeight: 4,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "SOAL ${currentIndex + 1} DARI $totalQuestions",
                style: Style().latin(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textMuted,
                  letterSpacing: 1,
                ),
              ),
              Text(
                "${(progress * 100).toInt()}%",
                style: Style().latin(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.mint,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
