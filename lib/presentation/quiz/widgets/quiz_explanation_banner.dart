import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

class QuizExplanationBanner extends StatelessWidget {
  final QuizModel question;
  final bool isCorrect;
  final VoidCallback? onDetail;

  const QuizExplanationBanner({
    super.key,
    required this.question,
    required this.isCorrect,
    this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    final color = isCorrect ? AppColors.mint : AppColors.coral;
    return Container(
      padding: EdgeInsets.all(AppSetting.setWidth(20)),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(AppSetting.setWidth(16)),
                decoration:
                    BoxDecoration(shape: BoxShape.circle, color: color),
                child: Icon(
                  isCorrect ? Icons.check_rounded : Icons.close_rounded,
                  size: AppSetting.setWidth(40),
                  color: AppColors.bg,
                ),
              ),
              Space.w(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isCorrect ? 'KERJA BAGUS!' : 'BELUM TEPAT.',
                      style: Style().latin(
                        fontSize: AppSetting.setFontSize(25),
                        fontWeight: FontWeight.w900,
                        color: color,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Space.h(6),
                    Text(
                      question.explanation,
                      style: Style().latin(
                        fontSize: AppSetting.setFontSize(34),
                        color: AppColors.text,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (onDetail != null) ...[
            Space.h(12),
            GestureDetector(
              onTap: onDetail,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.surfaceHi,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.line),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.analytics_outlined,
                        size: 14, color: AppColors.lavender),
                    Space.w(6),
                    Text(
                      'Lihat Detail',
                      style: Style().latin(
                        fontSize: AppSetting.setFontSize(26),
                        fontWeight: FontWeight.w700,
                        color: AppColors.lavender,
                      ),
                    ),
                    Space.w(4),
                    const Icon(Icons.chevron_right_rounded,
                        size: 14, color: AppColors.lavender),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
