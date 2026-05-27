import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class QuizFooter extends StatelessWidget {
  final bool showExplanation;
  final bool canCheck;
  final VoidCallback onCheck;
  final VoidCallback onNext;

  const QuizFooter({
    super.key,
    required this.showExplanation,
    required this.canCheck,
    required this.onCheck,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.line, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: (showExplanation || canCheck)
                ? (showExplanation ? onNext : onCheck)
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: showExplanation
                  ? AppColors.blue
                  : AppColors.blue,
              disabledBackgroundColor: AppColors.surfaceHi,
              foregroundColor: AppColors.bg,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              showExplanation ? "LANJUT" : "CEK JAWABAN",
              style: Style().latin(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
