import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/domain/models/ruby_segment.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/waveform_bars.dart';
import 'package:my_japan_tools/presentation/widgets/furigana_text.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class ShadowingSentenceCard extends StatelessWidget {
  final AnimationController waveCtrl;

  const ShadowingSentenceCard({super.key, required this.waveCtrl});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShadowingPlayerCubit, ShadowingPlayerState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.all(45.w),
          decoration: BoxDecoration(
            color: AppColors.surfaceLo,
            borderRadius: BorderRadius.circular(50.r),
            border: Border.all(color: AppColors.coral.withValues(alpha: 0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      AnimatedBuilder(
                        animation: waveCtrl,
                        builder: (context, child) {
                          return Container(
                            width: 10.sp,
                            height: 10.sp,
                            decoration: BoxDecoration(
                              color: AppColors.coral,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.coral.withValues(alpha: 0.4),
                                  blurRadius: 8 * waveCtrl.value,
                                  spreadRadius: 4 * waveCtrl.value,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 16.w),
                      Text(
                        'NOW - ${_fmt(state.position)} - SENTENCE ${state.currentSegmentIndex + 1}/${state.segments.length}',
                        style: Style().latin(
                          fontSize: 26.sp,
                          color: AppColors.coral,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  // Text(
                  //   'loop ×3',
                  //   style: Style().latin(
                  //     fontSize: 22.sp,
                  //     color: AppColors.textDim,
                  //     fontWeight: FontWeight.w800,
                  //     letterSpacing: 0.5,
                  //   ),
                  // ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildJpText(state),
              SizedBox(height: 8.h),
              Text(
                state.currentSegment?.translation ?? '',
                style: Style().latin(
                  fontSize: 38.sp,
                  color: AppColors.textMuted,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 24.h),
              _buildWaveformRow(
                'NATIVE',
                '${state.currentSegment?.endTime != null && state.currentSegment?.startTime != null ? (state.currentSegment!.endTime - state.currentSegment!.startTime).toStringAsFixed(1) : "0.0"}s',
                AppColors.lavender,
              ),
              SizedBox(height: 16.h),
              _buildWaveformRow(
                'YOU',
                state.lastSession != null &&
                        state.lastSession!.sentenceIndex ==
                            state.currentSegmentIndex
                    ? 'Done · ${(state.lastSession!.score * 100).toInt()}% match'
                    : 'Waiting...',
                AppColors.coral,
              ),
              SizedBox(height: 20.h),
              _buildFeedbackRow(state),
            ],
          ),
        );
      },
    );
  }

  Widget _buildJpText(ShadowingPlayerState state) {
    final seg = state.currentSegment;
    if (seg == null) {
      return SizedBox(
        height: 60.sp * 1.6,
        child: const Center(
          child: CircularProgressIndicator(
            color: AppColors.coral,
            strokeWidth: 2,
          ),
        ),
      );
    }
    if (seg.words.isEmpty) {
      return Text(
        seg.text,
        style: Style().jp(
          fontSize: 80.sp,
          fontWeight: FontWeight.w500,
          height: 1.6,
          color: AppColors.text,
        ),
      );
    }
    return FuriganaText(
      segments: seg.words
          .map((w) => RubySegment(surface: w.word, reading: w.reading))
          .toList(),
      surfaceStyle: Style().jp(
        fontSize: 80.sp,
        fontWeight: FontWeight.w500,
        height: 1.6,
        color: AppColors.text,
      ),
      rubyStyle: Style().jp(
        fontSize: 28.sp,
        color: AppColors.textDim,
        height: 1.2,
      ),
    );
  }

  Widget _buildWaveformRow(String label, String sub, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Text(
                label,
                style: Style().latin(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w900,
                  color: color,
                  fontFamily: 'Monospace',
                  letterSpacing: 0.6,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              sub,
              style: Style().latin(
                fontSize: 24.sp,
                color: AppColors.textDim,
                fontFamily: 'Monospace',
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        WaveformBars(
          controller: waveCtrl,
          color: color,
          barCount: 30,
          maxHeight: 42.h,
        ),
      ],
    );
  }

  Widget _buildFeedbackRow(ShadowingPlayerState state) {
    final session = state.lastSession;
    if (session == null || session.sentenceIndex != state.currentSegmentIndex) {
      return Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 24.sp,
            color: AppColors.textDim,
          ),
          SizedBox(width: 8.w),
          Text(
            'Hold "Shadow" button to record your voice',
            style: Style().latin(fontSize: 22.sp, color: AppColors.textDim),
          ),
        ],
      );
    }
    final score = (session.score * 100).toInt();
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: [
        _pill(
          Icons.auto_awesome_rounded,
          '$score% Match',
          score >= 80
              ? AppColors.mint
              : (score >= 50 ? AppColors.lavender : AppColors.coral),
        ),
        ...session.feedbackPills
            .take(3)
            .map((p) => _pill(null, p, AppColors.textDim)),
      ],
    );
  }

  Widget _pill(IconData? icon, String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 24.sp, color: color),
            SizedBox(width: 4.w),
          ],
          Text(
            label,
            style: Style().latin(
              fontSize: 24.sp,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
