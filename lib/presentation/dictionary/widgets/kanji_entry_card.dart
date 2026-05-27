import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class KanjiEntryCard extends StatelessWidget {
  final DictionaryEntry entry;
  final VoidCallback? onTap;

  const KanjiEntryCard({super.key, required this.entry, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppCard(
        padding: const EdgeInsets.all(12),
        color: AppColors.surfaceHi,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              entry.kanji,
              style: Style().jp(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              entry.meaningId,
              style: Style().latin(fontSize: 12, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            AppPill(
              text: entry.level,
              color: AppColors.lavender.withValues(alpha: 0.15),
              textColor: AppColors.lavender,
              // fontSize: 10,
            ),
          ],
        ),
      ),
    );
  }
}
