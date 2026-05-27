// lib/presentation/sensei/widgets/quick_replies_row.dart
import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/sensei/sensei_models.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class QuickRepliesRow extends StatelessWidget {
  final List<QuickReply> replies;
  final ValueChanged<String> onTap;

  const QuickRepliesRow({
    super.key,
    required this.replies,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (replies.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 60,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        itemCount: replies.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final r = replies[i];
          return InkWell(
            onTap: () => onTap(r.jp),
            borderRadius: BorderRadius.circular(99),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border.all(color: AppColors.line),
                borderRadius: BorderRadius.circular(99),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    r.jp,
                    style: Style().jp(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.text,
                    ),
                  ),
                  if (r.en != null)
                    Text(
                      r.en!,
                      style: Style().latin(fontSize: 9.5, color: AppColors.textMuted),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
