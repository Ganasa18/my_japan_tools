import 'package:flutter/material.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class TtsModelHeader extends StatelessWidget {
  final bool? isReachable;
  final bool isConfigured;

  const TtsModelHeader({
    super.key,
    required this.isReachable,
    required this.isConfigured,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.coral.withValues(alpha: 0.25),
                AppColors.coral.withValues(alpha: 0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.coral.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: const Center(
            child: Text(
              "声",
              style: TextStyle(
                color: AppColors.coral,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "TTS Engine Settings",
                style: Style().latin(fontSize: 13, fontWeight: FontWeight.bold),
              ),
              Text(
                "Pilih model suara sesuai kemampuan device",
                style: Style().latin(fontSize: 10, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        AppPill(
          text: isReachable == true
              ? "Online"
              : isConfigured
                  ? "Offline"
                  : "Tidak aktif",
          color: isReachable == true ? AppColors.mint : AppColors.coral,
          filled: isReachable == true,
        ),
      ],
    );
  }
}

class TtsFallbackInfo extends StatelessWidget {
  final bool isConfigured;
  final String currentEngine;

  const TtsFallbackInfo({
    super.key,
    required this.isConfigured,
    required this.currentEngine,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.info_outline_rounded, size: 14, color: AppColors.textDim),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            currentEngine == 'system'
                ? "System TTS aktif (Google/Samsung). Pilih Kokoro atau CosyVoice untuk kualitas AI yang lebih baik."
                : currentEngine == 'cosyvoice'
                    ? "CosyVoice Pro (Local) aktif. Menggunakan on-device inference untuk suara paling natural."
                    : isConfigured
                        ? "Kokoro API (server) aktif. On-device digunakan jika offline."
                        : "System TTS aktif (Google/Samsung). Download on-device untuk kualitas Kokoro.",
            style: Style().latin(fontSize: 10, color: AppColors.textDim, height: 1.4),
          ),
        ),
      ],
    );
  }
}
