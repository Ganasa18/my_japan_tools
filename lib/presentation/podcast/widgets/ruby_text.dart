import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class RubyText extends StatelessWidget {
  final String text;
  final String ruby;
  final Color? color;
  final bool highlight;

  const RubyText({
    super.key,
    required this.text,
    required this.ruby,
    this.color,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: highlight
          ? const EdgeInsets.symmetric(horizontal: 4)
          : EdgeInsets.zero,
      decoration: highlight
          ? BoxDecoration(
              color: (color ?? AppColors.text).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(6),
            )
          : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            ruby,
            style: Style().jp(fontSize: 32.sp, color: AppColors.textDim),
          ),
          Text(
            text,
            style: Style().jp(
              fontSize: 52.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class TextSegment extends StatelessWidget {
  final String text;
  const TextSegment({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 30.sp), // Align with ruby text bottom
      child: Text(
        text,
        style: Style().jp(fontSize: 48.sp, fontWeight: FontWeight.bold),
      ),
    );
  }
}
