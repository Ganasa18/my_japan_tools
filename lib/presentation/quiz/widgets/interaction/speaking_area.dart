import 'dart:math';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

class SpeakingArea extends StatelessWidget {
  final bool isListening;
  final String recognizedText;
  final VoidCallback onStart;
  final VoidCallback onStop;

  const SpeakingArea({
    super.key,
    required this.isListening,
    required this.recognizedText,
    required this.onStart,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Read this out loud",
          style: Style().latin(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),
        Space.h(24),
        if (isListening) _buildAnalysisCard(),
        Space.h(32),
        Center(
          child: Column(
            children: [
              _buildWaveformPlaceholder(),
              Space.h(24),
              GestureDetector(
                onTap: isListening ? onStop : onStart,
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.coral.withValues(
                      alpha: isListening ? 0.2 : 0.1,
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.coral,
                        boxShadow: isListening
                            ? [
                                BoxShadow(
                                  color: AppColors.coral.withValues(alpha: 0.3),
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                ),
                              ]
                            : [],
                      ),
                      child: Icon(
                        isListening ? Icons.stop_rounded : Icons.mic_rounded,
                        color: AppColors.bg,
                        size: AppSetting.setWidth(36),
                      ),
                    ),
                  ),
                ),
              ),
              Space.h(20),
              Text(
                isListening
                    ? 'Listening... tap to stop'
                    : recognizedText.isNotEmpty
                    ? 'Detected: $recognizedText'
                    : 'Tap mic to start speaking',
                style: Style().latin(
                  fontSize: 14,
                  color: isListening ? AppColors.coral : AppColors.textDim,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAnalysisCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSetting.setWidth(20)),
      decoration: BoxDecoration(
        color: AppColors.surfaceLo,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.coral.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                size: AppSetting.setWidth(32),
                color: AppColors.coral,
              ),
              Space.w(8),
              Text(
                "AI analyzing pronunciation",
                style: Style().latin(
                  fontSize: AppSetting.setFontSize(32),
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
          Space.h(16),
          _buildShimmerBar(widthFactor: 0.9),
          Space.h(8),
          _buildShimmerBar(widthFactor: 0.7),
          Space.h(8),
          _buildShimmerBar(widthFactor: 0.5),
        ],
      ),
    );
  }

  Widget _buildShimmerBar({required double widthFactor}) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: AppSetting.setHeight(8),
        decoration: BoxDecoration(
          color: AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  Widget _buildWaveformPlaceholder() {
    final rand = Random(42);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(32, (i) {
        final h = 8 + rand.nextInt(24).toDouble();
        return Container(
          width: AppSetting.setWidth(3.5),
          height: AppSetting.setHeight(h),
          margin: EdgeInsets.symmetric(horizontal: AppSetting.setWidth(2.5)),
          decoration: BoxDecoration(
            color: (isListening ? AppColors.coral : AppColors.textDim)
                .withValues(alpha: i % 4 == 0 ? 0.8 : 0.4),
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}
