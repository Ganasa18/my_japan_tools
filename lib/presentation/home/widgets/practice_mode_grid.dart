import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class PracticeModeGrid extends StatelessWidget {
  const PracticeModeGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 2.2,
      children: [
        _buildPracticeCard(
          context,
          "Flashcards",
          "42 due",
          Icons.style_rounded,
          AppColors.mint,
          onTap: () => context.router.push(const FlashcardSetupRoute()),
        ),
        _buildPracticeCard(
          context,
          "Dictionary",
          "15,200 words",
          Icons.menu_book_rounded,
          AppColors.coral,
          onTap: () => context.router.push(const LocalDictionaryRoute()),
        ),
        _buildPracticeCard(
          context,
          "AI Quiz",
          "Custom",
          Icons.bolt_rounded,
          AppColors.lavender,
          onTap: () => context.router.push(const QuizGeneratorRoute()),
        ),
        _buildPracticeCard(
          context,
          "Speaking",
          "Pronunciation",
          Icons.record_voice_over_rounded,
          AppColors.blue,
          onTap: () => context.router.push(const SpeakingPracticeRoute()),
        ),
      ],
    );
  }

  Widget _buildPracticeCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AppCard(
        color: AppColors.surfaceLo,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: Style().latin(fontSize: 14, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Style().latin(fontSize: 12, color: AppColors.textDim),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
