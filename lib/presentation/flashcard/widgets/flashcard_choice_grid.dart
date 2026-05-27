import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class FlashcardKanjiGrid extends StatelessWidget {
  final List<String> choices;
  final String correctChoice;
  final String? selectedChoice;
  final bool isAnswered;
  final Function(String)? onSelectChoice;

  const FlashcardKanjiGrid({
    super.key,
    required this.choices,
    required this.correctChoice,
    required this.selectedChoice,
    required this.isAnswered,
    this.onSelectChoice,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        mainAxisExtent: 110.h,
      ),
      itemCount: choices.length,
      itemBuilder: (context, i) {
        final choice = choices[i];
        final isSelected = selectedChoice == choice;
        final isCorrect = choice == correctChoice;
        return _ChoiceCell(
          label: choice,
          isAnswered: isAnswered,
          isCorrect: isCorrect,
          isSelected: isSelected,
          onTap: isAnswered ? null : () => onSelectChoice?.call(choice),
          textStyle: Style().jp(
            fontSize: choice.length <= 2
                ? 100.sp
                : choice.length <= 4
                    ? 76.sp
                    : 56.sp,
            fontWeight: FontWeight.w500,
            color: _textColor(isAnswered, isCorrect, isSelected),
          ),
        );
      },
    );
  }

  Color _textColor(bool isAnswered, bool isCorrect, bool isSelected) {
    if (!isAnswered) return AppColors.text;
    if (isCorrect) return AppColors.mint;
    if (isSelected) return AppColors.coral;
    return AppColors.text;
  }
}

class FlashcardMeaningGrid extends StatelessWidget {
  final List<String> choices;
  final String correctChoice;
  final String? selectedChoice;
  final bool isAnswered;
  final Function(String)? onSelectChoice;

  const FlashcardMeaningGrid({
    super.key,
    required this.choices,
    required this.correctChoice,
    required this.selectedChoice,
    required this.isAnswered,
    this.onSelectChoice,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        mainAxisExtent: 100.h,
      ),
      itemCount: choices.length,
      itemBuilder: (context, i) {
        final choice = choices[i];
        final isSelected = selectedChoice == choice;
        final isCorrect = choice == correctChoice;
        return _ChoiceCell(
          label: choice,
          isAnswered: isAnswered,
          isCorrect: isCorrect,
          isSelected: isSelected,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          onTap: isAnswered ? null : () => onSelectChoice?.call(choice),
          textStyle: Style().latin(
            fontSize: choice.length > 20 ? 32.sp : 38.sp,
            fontWeight: FontWeight.bold,
            color: _textColor(isAnswered, isCorrect, isSelected),
            height: 1.35,
          ),
        );
      },
    );
  }

  Color _textColor(bool isAnswered, bool isCorrect, bool isSelected) {
    if (!isAnswered) return AppColors.text;
    if (isCorrect) return AppColors.mint;
    if (isSelected) return AppColors.coral;
    return AppColors.text;
  }
}

class _ChoiceCell extends StatelessWidget {
  final String label;
  final bool isAnswered;
  final bool isCorrect;
  final bool isSelected;
  final VoidCallback? onTap;
  final TextStyle textStyle;
  final EdgeInsets? padding;

  const _ChoiceCell({
    required this.label,
    required this.isAnswered,
    required this.isCorrect,
    required this.isSelected,
    required this.onTap,
    required this.textStyle,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final Color bgColor;
    final Color borderColor;
    List<BoxShadow>? boxShadow;
    IconData? icon;
    Color? iconColor;

    if (isAnswered) {
      if (isCorrect) {
        bgColor = AppColors.mint.withValues(alpha: 0.1);
        borderColor = AppColors.mint.withValues(alpha: 0.6);
        boxShadow = [BoxShadow(color: AppColors.mint.withValues(alpha: 0.12), spreadRadius: 4)];
        icon = Icons.check;
        iconColor = AppColors.mint;
      } else if (isSelected) {
        bgColor = AppColors.coral.withValues(alpha: 0.1);
        borderColor = AppColors.coral.withValues(alpha: 0.6);
        boxShadow = [BoxShadow(color: AppColors.coral.withValues(alpha: 0.12), spreadRadius: 4)];
        icon = Icons.close;
        iconColor = AppColors.coral;
      } else {
        bgColor = AppColors.surface;
        borderColor = AppColors.line;
      }
    } else if (isSelected) {
      bgColor = AppColors.lavender.withValues(alpha: 0.06);
      borderColor = AppColors.lavender.withValues(alpha: 0.6);
    } else {
      bgColor = AppColors.surface;
      borderColor = AppColors.line;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: padding,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(color: borderColor, width: 1.5),
          boxShadow: boxShadow,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(label, style: textStyle, textAlign: TextAlign.center),
            if (icon != null)
              Positioned(
                top: padding != null ? -2.h : 10.h,
                right: padding != null ? -2.w : 10.w,
                child: Container(
                  width: 42.w,
                  height: 42.w,
                  decoration: BoxDecoration(color: iconColor, shape: BoxShape.circle),
                  child: Icon(icon, color: AppColors.bg, size: padding != null ? 26.sp : 24.sp),
                ),
              ),
          ],
        ),
      ),
    );
  }
}