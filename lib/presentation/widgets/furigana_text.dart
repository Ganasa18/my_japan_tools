import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/ruby_segment.dart';
import 'package:my_japan_tools/theme/app_colors.dart';

class FuriganaText extends StatelessWidget {
  final List<RubySegment> segments;
  final TextStyle? surfaceStyle;
  final TextStyle? rubyStyle;
  final bool showRuby;
  final double spacing;

  const FuriganaText({
    super.key,
    required this.segments,
    this.surfaceStyle,
    this.rubyStyle,
    this.showRuby = true,
    this.spacing = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: spacing,
      runSpacing: spacing * 2,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: segments.map((s) => _buildSegment(s)).toList(),
    );
  }

  Widget _buildSegment(RubySegment s) {
    if (!showRuby || s.reading == null) {
      return Text(
        s.surface,
        style: surfaceStyle ?? TextStyle(
          fontSize: 22.sp,
          color: AppColors.text,
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          s.reading!,
          style: rubyStyle ?? TextStyle(
            fontSize: 10.sp,
            color: AppColors.textDim,
            height: 1,
          ),
        ),
        Text(
          s.surface,
          style: surfaceStyle ?? TextStyle(
            fontSize: 22.sp,
            color: AppColors.text,
            height: 1.1,
          ),
        ),
      ],
    );
  }
}
