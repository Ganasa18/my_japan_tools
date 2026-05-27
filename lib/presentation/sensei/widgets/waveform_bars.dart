// lib/presentation/sensei/widgets/waveform_bars.dart
// Reusable animated waveform extracted from ListeningArea._buildWaveformPlaceholder()
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';

class WaveformBars extends StatelessWidget {
  final AnimationController controller;
  final bool active;
  final Color color;
  final int barCount;
  final double maxHeight;

  const WaveformBars({
    super.key,
    required this.controller,
    this.active = true,
    this.color = AppColors.lavender,
    this.barCount = 28,
    this.maxHeight = 36,
  });

  @override
  Widget build(BuildContext context) {
    final rand = Random(42);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(barCount, (i) {
        final baseH = 6 + rand.nextInt(20).toDouble();
        return AnimatedBuilder(
          animation: controller,
          builder: (_, __) {
            final phase = i * 0.2;
            final sine = active
                ? sin((controller.value * pi * 4) + phase)
                : 0.0;
            final h = (baseH + sine * 8).clamp(3.0, maxHeight);
            return Container(
              width: 3,
              height: h,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: color.withValues(alpha: active
                    ? (i % 5 == 0 ? 0.95 : 0.6)
                    : (i % 5 == 0 ? 0.5 : 0.3)),
                borderRadius: BorderRadius.circular(3),
              ),
            );
          },
        );
      }),
    );
  }
}
