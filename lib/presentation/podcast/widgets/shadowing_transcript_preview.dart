import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class ShadowingTranscriptPreview extends StatelessWidget {
  const ShadowingTranscriptPreview({super.key});

  String _fmt(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShadowingPlayerCubit, ShadowingPlayerState>(
      builder: (context, state) {
        return Column(
          children: state.segments.map((seg) {
            final isPast = seg.index < state.currentSegmentIndex;
            final isCurrent = seg.index == state.currentSegmentIndex;
            if (isCurrent) return const SizedBox.shrink();

            return Opacity(
              opacity: isPast ? 0.4 : 1.0,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AppColors.line, width: 1.h),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 90.w,
                      child: Text(
                        _fmt(
                          Duration(
                            milliseconds: (seg.startTime * 1000).toInt(),
                          ),
                        ),
                        style: Style().latin(
                          fontSize: 26.sp,
                          color: isPast ? AppColors.textDim : AppColors.coral,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Monospace',
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        seg.text,
                        style: Style().jp(
                          fontSize: 34.sp,
                          color: AppColors.text,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
