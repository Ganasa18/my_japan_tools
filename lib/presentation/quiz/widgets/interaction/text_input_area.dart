import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

class TextInputArea extends StatelessWidget {
  final QuizModel question;
  final String? selectedAnswer;
  final bool showExplanation;
  final TextEditingController controller;
  final Function(String) onChanged;

  const TextInputArea({
    super.key,
    required this.question,
    required this.selectedAnswer,
    required this.showExplanation,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCard(
          padding: EdgeInsets.symmetric(
            horizontal: AppSetting.setWidth(20),
            vertical: AppSetting.setHeight(8),
          ),
          color: AppColors.surface,
          borderRadius: 8,
          border: Border.all(
            color: controller.text.isNotEmpty
                ? AppColors.lavender
                : AppColors.line,
            width: 1.5,
          ),
          child: TextField(
            controller: controller,
            enabled: !showExplanation,
            autofocus: true,
            onChanged: (v) => onChanged(v.trim()),
            style: Style().jp(fontSize: 20, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              hintText: question.type == 'translation'
                  ? 'Ketik terjemahan…'
                  : 'Ketik jawaban…',
              hintStyle: Style().latin(fontSize: 16, color: AppColors.textDim),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                vertical: AppSetting.setHeight(12),
              ),
            ),
          ),
        ),
        if (showExplanation) ...[
          Space.h(16),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(AppSetting.setWidth(28)),
            decoration: BoxDecoration(
              color: AppColors.mint.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.mint.withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'JAWABAN BENAR',
                  style: Style().latin(
                    fontSize: AppSetting.setFontSize(24),
                    fontWeight: FontWeight.w900,
                    color: AppColors.mint,
                    letterSpacing: 1,
                  ),
                ),
                Space.h(4),
                Text(
                  question.correctAnswer,
                  style: Style().jp(
                    fontSize: AppSetting.setFontSize(34),
                    fontWeight: FontWeight.bold,
                    color: AppColors.mint,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
