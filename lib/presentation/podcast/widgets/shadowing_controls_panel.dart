import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:audio_waveforms/audio_waveforms.dart';

class ShadowingControlsPanel extends StatefulWidget {
  final ShadowingPlayerState state;
  final RecorderController recorderController;

  const ShadowingControlsPanel({
    super.key,
    required this.state,
    required this.recorderController,
  });

  @override
  State<ShadowingControlsPanel> createState() =>
      _ShadowingControlsPanelState();
}

class _ShadowingControlsPanelState extends State<ShadowingControlsPanel> {
  double _speed = 1.0;

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final cubit = context.read<ShadowingPlayerCubit>();
    final totalMs = state.duration.inMilliseconds.toDouble();
    final posMs = state.position.inMilliseconds
        .toDouble()
        .clamp(0.0, totalMs > 0 ? totalMs : 1.0);

    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 36.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Scrubber ─────────────────────────────────────────────────
          _Scrubber(
            totalMs: totalMs,
            posMs: posMs,
            onChanged: (v) => cubit.seek(Duration(milliseconds: v.toInt())),
            segments: state.segments,
            duration: state.duration,
            position: state.position,
          ),
          SizedBox(height: 10.h),
          // ── Speed row ────────────────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [0.5, 0.75, 1.0, 1.25].map((s) {
              final active = (s - _speed).abs() < 0.01;
              return GestureDetector(
                onTap: () {
                  setState(() => _speed = s);
                  cubit.setSpeed(s);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: EdgeInsets.symmetric(horizontal: 5.w),
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    color: active ? AppColors.coral : AppColors.drawPad,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$s×',
                    style: Style().latin(
                      fontSize: 17.sp,
                      fontWeight:
                          active ? FontWeight.w700 : FontWeight.normal,
                      color: active ? AppColors.bg : AppColors.textDim,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: 16.h),
          // ── 5-button row ─────────────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _SmallBtn(
                icon: Icons.replay_rounded,
                onTap: () =>
                    cubit.seekToSentence(state.currentSegmentIndex),
              ),
              _SmallBtn(
                icon: Icons.skip_previous_rounded,
                onTap: cubit.previousSentence,
              ),
              // Record button (big, center)
              GestureDetector(
                onLongPressStart: (_) => cubit.startRecording(),
                onLongPressEnd: (_) {
                  final peaks =
                      List<double>.from(widget.recorderController.waveData);
                  cubit.stopRecordingAndScore(peaks: peaks);
                },
                child: Container(
                  width: 68.sp,
                  height: 68.sp,
                  decoration: BoxDecoration(
                    color: state.isRecording
                        ? Colors.redAccent
                        : AppColors.coral,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (state.isRecording
                                ? Colors.redAccent
                                : AppColors.coral)
                            .withValues(alpha: 0.38),
                        blurRadius: 14,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Icon(
                    state.isRecording
                        ? Icons.mic_rounded
                        : Icons.mic_none_rounded,
                    color: AppColors.bg,
                    size: 34.sp,
                  ),
                ),
              ),
              _SmallBtn(
                icon: Icons.skip_next_rounded,
                onTap: cubit.nextSentence,
              ),
              _SmallBtn(
                icon: state.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                onTap: state.isPlaying ? cubit.pause : cubit.play,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Scrubber extends StatelessWidget {
  final double totalMs;
  final double posMs;
  final void Function(double) onChanged;
  final List<dynamic> segments;
  final Duration duration;
  final Duration position;

  const _Scrubber({
    required this.totalMs,
    required this.posMs,
    required this.onChanged,
    required this.segments,
    required this.duration,
    required this.position,
  });

  String _fmt(int ms) {
    final s = ms ~/ 1000;
    return '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 3,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            thumbColor: AppColors.coral,
            activeTrackColor: AppColors.coral,
            inactiveTrackColor: AppColors.drawPad,
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            overlayColor: AppColors.coral.withValues(alpha: 0.15),
          ),
          child: Slider(
            value: posMs,
            min: 0,
            max: totalMs > 0 ? totalMs : 1.0,
            onChanged: onChanged,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _fmt(posMs.toInt()),
                style: Style().latin(
                    fontSize: 15.sp, color: AppColors.textDim),
              ),
              Text(
                _fmt(totalMs.toInt()),
                style: Style().latin(
                    fontSize: 15.sp, color: AppColors.textDim),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SmallBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _SmallBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48.sp,
        height: 48.sp,
        decoration: const BoxDecoration(
          color: AppColors.drawPad,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.text, size: 24.sp),
      ),
    );
  }
}
