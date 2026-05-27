import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class TtsCosyVoiceConfig extends StatelessWidget {
  final double currentSpeed;
  final Function(double) onSpeedChanged;
  final Function(double) onSpeedChangeEnd;

  const TtsCosyVoiceConfig({
    super.key,
    required this.currentSpeed,
    required this.onSpeedChanged,
    required this.onSpeedChangeEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.science_rounded,
                color: AppColors.blue,
                size: 16,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              "CosyVoice Pro (0.5B)",
              style: Style().latin(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          "Engine ini menggunakan arsitektur LLM untuk suara yang lebih ekspresif dan natural.",
          style: Style().latin(fontSize: 11, color: AppColors.textMuted),
        ),
        const SizedBox(height: 16),
        _buildSpeedSlider(),
      ],
    );
  }

  Widget _buildSpeedSlider() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Kecepatan bicara",
              style: Style().latin(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.textMuted,
              ),
            ),
            Text(
              "${currentSpeed.toStringAsFixed(1)}×",
              style: Style().latin(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.blue,
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: AppColors.blue,
            inactiveTrackColor: AppColors.surfaceHi,
            thumbColor: AppColors.blue,
            overlayColor: AppColors.blue.withValues(alpha: 0.15),
          ),
          child: Slider(
            value: currentSpeed,
            min: 0.5,
            max: 2.0,
            divisions: 6,
            onChanged: onSpeedChanged,
            onChangeEnd: onSpeedChangeEnd,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "0.5×",
              style: Style().latin(fontSize: 9, color: AppColors.textMuted),
            ),
            Text(
              "1.0×",
              style: Style().latin(fontSize: 9, color: AppColors.textMuted),
            ),
            Text(
              "2.0×",
              style: Style().latin(fontSize: 9, color: AppColors.textMuted),
            ),
          ],
        ),
      ],
    );
  }
}
