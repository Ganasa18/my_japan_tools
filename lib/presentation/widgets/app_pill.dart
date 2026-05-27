import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class AppPill extends StatelessWidget {
  final String text;
  final Color? color;
  final Color? textColor;
  final IconData? icon;
  final double? iconSize;
  final bool filled;
  final bool isFilled;
  final double? fontSize;

  const AppPill({
    super.key,
    required this.text,
    this.color,
    this.textColor,
    this.icon,
    this.iconSize,
    this.filled = false,
    this.isFilled = false,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final bool useFilled = filled || isFilled;
    final bgColor = useFilled
        ? (color ?? AppColors.lavender)
        : (color?.withValues(alpha: 0.08) ?? AppColors.surfaceHi);
    final finalTextColor = useFilled
        ? AppColors.bg
        : (textColor ?? color ?? AppColors.textDim);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
        border: !filled
            ? Border.all(
                color: (color ?? AppColors.line).withValues(alpha: 0.2),
              )
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: iconSize ?? 12, color: finalTextColor),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: Style().latin(
              fontSize: fontSize ?? 11,
              fontWeight: FontWeight.bold,
              color: finalTextColor,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
