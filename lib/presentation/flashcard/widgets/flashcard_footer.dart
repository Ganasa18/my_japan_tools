import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/domain/models/flashcard/flashcard_mode.dart';

class FlashcardFooter extends StatelessWidget {
  final FlashcardMode mode;
  final bool isAnswered;
  final bool isCorrect;
  final bool isFlipped;
  final VoidCallback onNext;
  final Function(String) onAction;

  const FlashcardFooter({
    super.key,
    required this.mode,
    required this.isAnswered,
    required this.isCorrect,
    required this.isFlipped,
    required this.onNext,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    if (mode == FlashcardMode.quiz || mode == FlashcardMode.multipleChoice) {
      if (!isAnswered) return SizedBox(height: 100.h);
      return Padding(
        padding: EdgeInsets.only(
          bottom: 60.h,
          left: 20.w,
          right: 20.w,
          top: 14.h,
        ),
        child: SizedBox(
          width: double.infinity,
          height: 100.h,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lavender,
              foregroundColor: AppColors.bg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              elevation: 0,
            ),
            onPressed: onNext,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Next",
                  style: Style().latin(
                    fontSize: 42.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(width: 6.w),
              ],
            ),
          ),
        ),
      );
    }

    if (!isFlipped) {
      return Padding(
        padding: EdgeInsets.only(bottom: 40.h),
        child: SizedBox(height: 60.h),
      );
    }

    return Padding(
      padding: EdgeInsets.only(
        bottom: 30.h,
        left: 20.w,
        right: 20.w,
        top: 14.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "HOW WELL DO YOU KNOW THIS?",
            style: Style().latin(
              fontSize: 32.sp,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: _buildDifficultyBtn("Again", "< 1m", AppColors.coral),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _buildDifficultyBtn("Hard", "10m", AppColors.lavender),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _buildDifficultyBtn("Good", "2d", AppColors.mint),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _buildDifficultyBtn("Easy", "4d", AppColors.mint),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDifficultyBtn(String label, String sub, Color color) {
    return GestureDetector(
      onTap: () => onAction(label),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: Style().latin(
                fontSize: 42.sp,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              sub,
              style: Style().latin(
                fontSize: 32.sp,
                fontWeight: FontWeight.w500,
                color: color.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
