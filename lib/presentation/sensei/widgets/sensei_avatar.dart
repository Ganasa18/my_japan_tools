// lib/presentation/sensei/widgets/sensei_avatar.dart
import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class SenseiAvatar extends StatelessWidget {
  final double size;
  final bool ring;

  const SenseiAvatar({super.key, this.size = 40, this.ring = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size + (ring ? 6 : 0),
      height: size + (ring ? 6 : 0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (ring)
            Container(
              width: size + 6,
              height: size + 6,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [
                    AppColors.mint,
                    AppColors.lavender,
                    AppColors.blue,
                    AppColors.mint,
                  ],
                ),
              ),
            ),
          Container(
            width: ring ? size - 2 : size,
            height: ring ? size - 2 : size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceHi,
              border: ring
                  ? Border.all(color: AppColors.bg, width: 2)
                  : Border.all(
                      color: Colors.white.withValues(alpha: 0.06),
                      width: 1,
                    ),
            ),
            alignment: Alignment.center,
            child: Text(
              '先',
              style: Style().jp(
                fontSize: size * 0.44,
                fontWeight: FontWeight.w500,
                color: AppColors.lavender,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
