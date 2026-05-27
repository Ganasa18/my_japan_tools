import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class TtsEngineSelector extends StatelessWidget {
  final String currentEngine;
  final Function(String) onEngineChanged;

  const TtsEngineSelector({
    super.key,
    required this.currentEngine,
    required this.onEngineChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Pilih Mesin Suara",
          style: Style().latin(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildEngineChip(
              id: 'kokoro',
              label: "Kokoro (Lite)",
              sub: "Stable & Fast",
              icon: Icons.flash_on_rounded,
            ),
            _buildEngineChip(
              id: 'cosyvoice',
              label: "CosyVoice",
              sub: "Experimental Pro",
              icon: Icons.science_rounded,
            ),
            _buildEngineChip(
              id: 'system',
              label: "System TTS",
              sub: "Default OS",
              icon: Icons.settings_rounded,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEngineChip({
    required String id,
    required String label,
    required String sub,
    required IconData icon,
  }) {
    final active = currentEngine == id;
    return GestureDetector(
      onTap: () => onEngineChanged(id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: active
              ? AppColors.coral.withValues(alpha: 0.1)
              : AppColors.surfaceLo,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active ? AppColors.coral : AppColors.line,
            width: active ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: active ? AppColors.coral : AppColors.textDim,
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: Style().latin(
                    fontSize: 12,
                    fontWeight: active ? FontWeight.bold : FontWeight.w600,
                    color: active ? AppColors.coral : AppColors.text,
                  ),
                ),
                Text(
                  sub,
                  style: Style().latin(
                    fontSize: 9,
                    color: active
                        ? AppColors.coral.withValues(alpha: 0.7)
                        : AppColors.textDim,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
