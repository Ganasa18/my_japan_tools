import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class DictionaryPager extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageChanged;

  const DictionaryPager({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (totalPages <= 1) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
      decoration: const BoxDecoration(
        color: AppColors.surfaceLo,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _PagerButton(
            icon: Icons.chevron_left_rounded,
            onTap: currentPage > 1
                ? () => onPageChanged(currentPage - 1)
                : null,
          ),
          Text.rich(
            TextSpan(
              text: 'Page $currentPage',
              children: [
                TextSpan(
                  text: ' of $totalPages',
                  style: Style().latin(
                    fontSize: 24.sp,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            style: Style().latin(
              fontSize: 28.sp,
              color: AppColors.text,
              fontWeight: FontWeight.w700,
            ),
          ),
          _PagerButton(
            icon: Icons.chevron_right_rounded,
            onTap: currentPage < totalPages
                ? () => onPageChanged(currentPage + 1)
                : null,
          ),
        ],
      ),
    );
  }
}

class _PagerButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _PagerButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final active = onTap != null;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 140.w,
        height: 140.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: active
                ? AppColors.mint.withValues(alpha: 0.4)
                : AppColors.line,
            width: 1.5,
          ),
        ),
        child: Icon(
          icon,
          size: 70.sp,
          color: active ? AppColors.mint : AppColors.textDim,
        ),
      ),
    );
  }
}
