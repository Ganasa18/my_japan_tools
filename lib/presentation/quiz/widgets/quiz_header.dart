import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

class QuizHeader extends StatelessWidget {
  final VoidCallback onClose;
  final QuizModel question;

  const QuizHeader({super.key, required this.onClose, required this.question});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSetting.setWidth(20),
            AppSetting.setHeight(16),
            AppSetting.setWidth(20),
            0,
          ),
          child: Row(
            children: [
              AppIconButton(
                icon: Icons.arrow_back_ios_new_rounded,
                onPressed: onClose,
              ),
              Space.w(12),
              Text(
                "Latihan",
                style: Style().latin(
                  fontSize: AppSetting.setFontSize(45),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        _buildModeBadges(),
      ],
    );
  }

  Widget _buildModeBadges() {
    Color tint;
    IconData icon;
    String label;
    switch (question.type) {
      case 'listening':
        tint = AppColors.blue;
        icon = Icons.hearing_rounded;
        label = 'Listening';
        break;
      case 'translation':
        tint = AppColors.blue;
        icon = Icons.translate_rounded;
        label = 'Terjemahan';
        break;
      case 'kana_to_romaji':
        tint = AppColors.mint;
        icon = Icons.abc_rounded;
        label = 'Kana → Romaji';
        break;
      case 'fill_blank':
        tint = AppColors.coral;
        icon = Icons.edit_rounded;
        label = 'Isi Jawaban';
        break;
      case 'matching':
        tint = AppColors.mint;
        icon = Icons.compare_arrows_rounded;
        label = 'Mencocokkan';
        break;
      case 'drawing':
      case 'kanji_write':
        tint = AppColors.mint;
        icon = Icons.brush_rounded;
        label = 'Tulis Kanji';
        break;
      default:
        tint = AppColors.lavender;
        icon = Icons.quiz_rounded;
        label = 'Multiple Choice';
        break;
    }
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSetting.setWidth(24),
        vertical: AppSetting.setHeight(8),
      ),
      child: Row(
        children: [
          const AppPill(
            text: "AI",
            color: AppColors.lavender,
            icon: Icons.auto_awesome_rounded,
          ),
          Space.w(8),
          AppPill(text: label, color: tint, icon: icon),
        ],
      ),
    );
  }
}
