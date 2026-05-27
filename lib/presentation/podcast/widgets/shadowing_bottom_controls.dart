import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class ShadowingBottomControls extends StatefulWidget {
  const ShadowingBottomControls({super.key});

  @override
  State<ShadowingBottomControls> createState() =>
      _ShadowingBottomControlsState();
}

class _ShadowingBottomControlsState extends State<ShadowingBottomControls> {
  double _speed = 1.0;

  String _fmt(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 32.h),
      decoration: BoxDecoration(
        color: AppColors.surfaceLo,
        border: Border(
          top: BorderSide(color: AppColors.line, width: 1.h),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildScrubber(context),
          SizedBox(height: 12.h),
          _buildSpeedPicker(context),
          SizedBox(height: 20.h),
          _buildMainActions(context),
        ],
      ),
    );
  }

  Widget _buildScrubber(BuildContext context) {
    return BlocBuilder<ShadowingPlayerCubit, ShadowingPlayerState>(
      builder: (context, state) {
        return Row(
          children: [
            SizedBox(
              width: 100.w,
              child: Text(
                _fmt(state.position),
                style: Style().latin(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Monospace',
                  color: AppColors.text,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: 3.h,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceHi,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: state.duration.inMilliseconds > 0
                                ? (state.position.inMilliseconds /
                                          state.duration.inMilliseconds)
                                      .clamp(0.0, 1.0)
                                : 0,
                            child: Container(
                              height: 3.h,
                              decoration: BoxDecoration(
                                color: AppColors.coral,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                        ...state.segments.map((seg) {
                          final ratio = state.duration.inSeconds > 0
                              ? seg.startTime / state.duration.inSeconds
                              : 0.0;
                          if (ratio <= 0 || ratio >= 1.0) {
                            return const SizedBox.shrink();
                          }
                          return Positioned(
                            left: ratio * constraints.maxWidth,
                            child: Container(
                              width: 2.w,
                              height: 10.h,
                              decoration: BoxDecoration(
                                color: AppColors.lavender.withValues(
                                  alpha: 0.5,
                                ),
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                          );
                        }),
                        Positioned(
                          left:
                              (state.duration.inMilliseconds > 0
                                      ? (state.position.inMilliseconds /
                                                state.duration.inMilliseconds)
                                            .clamp(0.0, 1.0)
                                      : 0) *
                                  constraints.maxWidth -
                              5.w,
                          child: Container(
                            width: 10.w,
                            height: 10.w,
                            decoration: const BoxDecoration(
                              color: AppColors.coral,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            SizedBox(
              width: 100.w,
              child: Text(
                _fmt(state.duration),
                textAlign: TextAlign.right,
                style: Style().latin(
                  fontSize: 24.sp,
                  color: AppColors.textDim,
                  fontFamily: 'Monospace',
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSpeedPicker(BuildContext context) {
    final speeds = ['0.5', '0.75', '1.0', '1.25'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: speeds.map((s) {
        final active = (double.tryParse(s) ?? 1.0) == _speed;
        return GestureDetector(
          onTap: () {
            final v = double.tryParse(s) ?? 1.0;
            setState(() => _speed = v);
            context.read<ShadowingPlayerCubit>().setSpeed(v);
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: active
                  ? AppColors.lavender
                  : AppColors.surfaceHi.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '$s×',
              style: Style().latin(
                fontSize: 28.sp,
                fontWeight: FontWeight.w700,
                color: active ? AppColors.bg : AppColors.textMuted,
                fontFamily: 'Monospace',
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMainActions(BuildContext context) {
    return BlocBuilder<ShadowingPlayerCubit, ShadowingPlayerState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _actionItem(
              Icons.refresh_rounded,
              'Replay',
              AppColors.textMuted,
              () => context.read<ShadowingPlayerCubit>().seekToSentence(
                state.currentSegmentIndex,
              ),
            ),
            _actionItem(
              Icons.chevron_left_rounded,
              'Prev sen.',
              AppColors.text,
              () => context.read<ShadowingPlayerCubit>().previousSentence(),
            ),
            _buildPlayPauseButton(context, state),
            _actionItem(
              Icons.chevron_right_rounded,
              'Next sen.',
              AppColors.text,
              () => context.read<ShadowingPlayerCubit>().nextSentence(),
            ),
            _buildRecordButton(context, state),
          ],
        );
      },
    );
  }

  Widget _buildPlayPauseButton(
    BuildContext context,
    ShadowingPlayerState state,
  ) {
    return GestureDetector(
      onTap: () => state.isPlaying
          ? context.read<ShadowingPlayerCubit>().pause()
          : context.read<ShadowingPlayerCubit>().play(),
      child: Column(
        children: [
          Container(
            width: 150.sp,
            height: 150.sp,
            decoration: BoxDecoration(
              color: AppColors.lavender.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.lavender.withValues(alpha: 0.3),
                width: 2,
              ),
            ),
            child: Icon(
              state.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              size: 80.sp,
              color: AppColors.lavender,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            state.isPlaying ? 'Pause' : 'Play',
            style: Style().latin(
              fontSize: 26.sp,
              color: AppColors.lavender,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionItem(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Container(
            width: 130.sp,
            height: 130.sp,
            decoration: BoxDecoration(
              color: AppColors.surfaceHi.withValues(alpha: 0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 52.sp, color: color),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            style: Style().latin(
              fontSize: 26.sp,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecordButton(BuildContext context, ShadowingPlayerState state) {
    return Column(
      children: [
        GestureDetector(
          onLongPressStart: (_) =>
              context.read<ShadowingPlayerCubit>().startRecording(),
          onLongPressEnd: (_) =>
              context.read<ShadowingPlayerCubit>().stopRecordingAndScore(),
          child: Container(
            width: 140.sp,
            height: 140.sp,
            decoration: BoxDecoration(
              color: state.isRecording
                  ? AppColors.coral
                  : AppColors.surfaceHi.withValues(alpha: 0.3),
              shape: BoxShape.circle,
              boxShadow: state.isRecording
                  ? [
                      BoxShadow(
                        color: AppColors.coral.withValues(alpha: 0.3),
                        blurRadius: 15,
                        spreadRadius: 5,
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              Icons.mic_rounded,
              size: 52.sp,
              color: state.isRecording ? Colors.white : AppColors.coral,
            ),
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'Shadow',
          style: Style().latin(
            fontSize: 26.sp,
            color: AppColors.coral,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}
