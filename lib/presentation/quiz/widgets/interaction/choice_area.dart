import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

class ChoiceArea extends StatelessWidget {
  final QuizModel question;
  final String? selectedAnswer;
  final bool showExplanation;
  final Function(String) onSelected;

  const ChoiceArea({
    super.key,
    required this.question,
    required this.selectedAnswer,
    required this.showExplanation,
    required this.onSelected,
  });

  static final _jpRegex = RegExp(r'[ぁ-ゟ゠-ヿ一-鿿]');

  @override
  Widget build(BuildContext context) {
    final opts = question.options?.take(4).toList();
    if (opts == null || opts.isEmpty) return const SizedBox.shrink();

    final showLabels =
        question.type == 'listening' || question.type == 'multiple_choice';

    bool useGrid = opts.every((o) => o.length < 8) && opts.length == 4;

    if (useGrid) {
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: AppSetting.setHeight(12),
        crossAxisSpacing: AppSetting.setWidth(12),
        childAspectRatio: 1.4,
        children: List.generate(
          opts.length,
          (i) => _buildOptionCard(opts[i], i, showLabels),
        ),
      );
    }

    return Column(
      children: List.generate(
        opts.length,
        (i) => Padding(
          padding: EdgeInsets.only(bottom: AppSetting.setHeight(12)),
          child: _buildOptionCard(opts[i], i, showLabels),
        ),
      ),
    );
  }

  // Split "食べる「makan」" → ("食べる", "makan"). Returns (opt, null) if no annotation.
  static (String, String?) _parseOption(String opt) {
    final match = RegExp(r'^(.+?)「(.+?)」\s*$').firstMatch(opt);
    if (match != null) return (match.group(1)!.trim(), match.group(2)!.trim());
    return (opt, null);
  }

  Widget _buildOptionCard(String opt, int index, bool showLabels) {
    final isSelected = selectedAnswer == opt;
    final isCorrect = showExplanation && opt == question.correctAnswer;
    final isWrong =
        showExplanation && isSelected && opt != question.correctAnswer;

    Color border = AppColors.line;
    Color bg = AppColors.surfaceLo;
    Color labelBg = Colors.transparent;
    Color labelText = AppColors.textMuted;

    if (isCorrect) {
      border = AppColors.mint;
      bg = AppColors.mint.withValues(alpha: 0.1);
      labelBg = AppColors.mint;
      labelText = AppColors.bg;
    } else if (isWrong) {
      border = AppColors.coral;
      bg = AppColors.coral.withValues(alpha: 0.1);
      labelBg = AppColors.coral;
      labelText = AppColors.bg;
    } else if (isSelected && !showExplanation) {
      border = AppColors.lavender;
      bg = AppColors.lavender.withValues(alpha: 0.1);
      labelBg = AppColors.lavender;
      labelText = AppColors.bg;
    }

    final (mainText, subtitle) = _parseOption(opt);
    final isJapanese = _jpRegex.hasMatch(mainText);
    final fontSize = isJapanese
        ? (mainText.length <= 3
              ? AppSetting.setFontSize(50)
              : AppSetting.setFontSize(36))
        : AppSetting.setFontSize(40);
    final letters = ['A', 'B', 'C', 'D'];

    return GestureDetector(
      onTap: () {
        if (!showExplanation) onSelected(opt);
      },
      child: AppCard(
        border: Border.all(color: border, width: 1.5),
        color: bg,
        borderRadius: 20,
        padding: EdgeInsets.symmetric(
          horizontal: AppSetting.setWidth(16),
          vertical: AppSetting.setHeight(16),
        ),
        child: Row(
          children: [
            if (showLabels) ...[
              Container(
                width: AppSetting.setWidth(100),
                height: AppSetting.setWidth(100),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: labelBg,
                  border: Border.all(
                    color: isSelected || showExplanation
                        ? Colors.transparent
                        : AppColors.line,
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  letters[index % 4],
                  style: Style().latin(
                    fontSize: AppSetting.setFontSize(50),
                    fontWeight: FontWeight.w900,
                    color: labelText,
                  ),
                ),
              ),
              Space.w(14),
            ],
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSetting.setWidth(35),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      mainText,
                      style: isJapanese
                          ? Style().jp(
                              fontSize: fontSize,
                              fontWeight: FontWeight.w700,
                            )
                          : Style().latin(
                              fontSize: fontSize,
                              fontWeight: FontWeight.w700,
                              height: 1.3,
                            ),
                    ),
                    if (subtitle != null &&
                        question.type != 'listening' &&
                        question.type != 'multiple_choice') ...[
                      Space.h(2),
                      Text(
                        subtitle,
                        style: Style().latin(
                          fontSize: AppSetting.setFontSize(35),
                          color: AppColors.textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (isCorrect)
              Icon(
                Icons.check_circle_rounded,
                size: AppSetting.setWidth(70),
                color: AppColors.mint,
              ),
            if (isWrong)
              Icon(
                Icons.cancel_rounded,
                size: AppSetting.setWidth(24),
                color: AppColors.coral,
              ),
          ],
        ),
      ),
    );
  }
}
