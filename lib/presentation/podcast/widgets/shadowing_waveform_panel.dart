import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:audio_waveforms/audio_waveforms.dart';

class ShadowingWaveformPanel extends StatefulWidget {
  final ShadowingPlayerState state;
  final PlayerController playerController;
  final RecorderController recorderController;

  const ShadowingWaveformPanel({
    super.key,
    required this.state,
    required this.playerController,
    required this.recorderController,
  });

  @override
  State<ShadowingWaveformPanel> createState() => _ShadowingWaveformPanelState();
}

class _ShadowingWaveformPanelState extends State<ShadowingWaveformPanel>
    with SingleTickerProviderStateMixin {
  late AnimationController _waveCtrl;

  @override
  void initState() {
    super.initState();
    _waveCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _waveCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.state.episode?.title ?? '';
    final char = title.isNotEmpty
        ? String.fromCharCode(title.runes.first)
        : '語';

    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 12.h),
      child: AspectRatio(
        aspectRatio: 3 / 2,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0x8DFF6B6B),
                      Color(0x54C3B1E1),
                      AppColors.drawPad,
                    ],
                  ),
                ),
              ),
              Positioned(
                right: -10,
                top: -14,
                child: Text(
                  char,
                  style: Style().jp(
                    fontSize: 110.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black.withValues(alpha: 0.18),
                    height: 1,
                  ),
                ),
              ),
              Positioned(
                bottom: 12,
                left: 16,
                right: 16,
                child: AnimatedBuilder(
                  animation: _waveCtrl,
                  builder: (_, __) => _WaveformBars(
                    isPlaying: widget.state.isPlaying,
                    progress: _waveCtrl.value,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WaveformBars extends StatelessWidget {
  final bool isPlaying;
  final double progress;

  static const _base = [
    0.35,
    0.60,
    0.45,
    0.80,
    0.55,
    0.70,
    0.40,
    0.65,
    0.50,
    0.85,
    0.55,
    0.45,
    0.75,
    0.60,
    0.40,
    0.70,
    0.50,
    0.80,
    0.65,
    0.45,
    0.60,
    0.35,
    0.75,
    0.55,
    0.65,
  ];

  const _WaveformBars({required this.isPlaying, required this.progress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 26.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(_base.length, (i) {
          double h = _base[i];
          if (isPlaying) {
            final phase = (i / _base.length + progress) % 1.0;
            h = (h + 0.25 * math.sin(phase * 2 * math.pi)).clamp(0.15, 1.0);
          } else {
            h *= 0.6;
          }
          return Container(
            width: 3,
            height: 26.h * h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
      ),
    );
  }
}
