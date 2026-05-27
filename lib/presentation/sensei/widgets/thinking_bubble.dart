// lib/presentation/sensei/widgets/thinking_bubble.dart
import 'package:flutter/material.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/sensei_avatar.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class ThinkingBubble extends StatefulWidget {
  const ThinkingBubble({super.key});

  @override
  State<ThinkingBubble> createState() => _ThinkingBubbleState();
}

class _ThinkingBubbleState extends State<ThinkingBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const SenseiAvatar(size: 28),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.lavender.withValues(alpha: 0.08),
            border: Border.all(color: AppColors.lavender.withValues(alpha: 0.20)),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
              bottomLeft: Radius.circular(6),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_awesome, size: 14, color: AppColors.lavender),
              const SizedBox(width: 8),
              Text(
                'Sensei is thinking',
                style: Style().latin(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.lavender,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(width: 8),
              ...List.generate(3, (i) {
                return AnimatedBuilder(
                  animation: _ctrl,
                  builder: (_, __) {
                    final phase = (_ctrl.value + i * 0.2) % 1.0;
                    final opacity = (1 - (phase * 2 - 1).abs()) * 0.9 + 0.1;
                    return Container(
                      margin: const EdgeInsets.only(right: 3),
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.lavender.withValues(alpha: opacity),
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
