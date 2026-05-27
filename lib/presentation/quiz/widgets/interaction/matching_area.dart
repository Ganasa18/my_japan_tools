// ignore_for_file: curly_braces_in_flow_control_structures

import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

class MatchingArea extends StatelessWidget {
  final QuizModel question;
  final bool showExplanation;
  final String? matchingJpSelected;
  final Map<String, String> matchedPairs;
  final List<String> shuffledMatchIds;
  final Function(String) onJpSelected;
  final Function(String) onIdSelected;

  const MatchingArea({
    super.key,
    required this.question,
    required this.showExplanation,
    required this.matchingJpSelected,
    required this.matchedPairs,
    required this.shuffledMatchIds,
    required this.onJpSelected,
    required this.onIdSelected,
  });

  @override
  Widget build(BuildContext context) {
    final pairs = question.pairs;
    if (pairs == null || pairs.isEmpty) return const SizedBox.shrink();

    final jpItems = pairs.map((p) => p.jp).toList();
    // final matchComplete = matchedPairs.length == pairs.length;

    return Column(
      children: [
        ...List.generate(jpItems.length, (i) {
          final jp = jpItems[i];
          final id = shuffledMatchIds[i];
          final jpMatched = matchedPairs.containsKey(jp);
          final idMatched = matchedPairs.values.contains(id);
          final jpSelected = matchingJpSelected == jp;

          return Padding(
            padding: EdgeInsets.only(bottom: AppSetting.setHeight(12)),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (showExplanation || jpMatched) return;
                      onJpSelected(jp);
                    },
                    child: AppCard(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSetting.setWidth(12),
                        vertical: AppSetting.setHeight(18),
                      ),
                      borderRadius: 16,
                      border: Border.all(
                        color: _getJpColor(jp, jpMatched, jpSelected, pairs),
                        width: 2,
                      ),
                      color: _getJpColor(
                        jp,
                        jpMatched,
                        jpSelected,
                        pairs,
                      ).withValues(alpha: 0.1),
                      child: Text(
                        jp,
                        style: Style().jp(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                Space.w(12),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (showExplanation ||
                          idMatched ||
                          matchingJpSelected == null)
                        return;
                      onIdSelected(id);
                    },
                    child: AppCard(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSetting.setWidth(12),
                        vertical: AppSetting.setHeight(18),
                      ),
                      borderRadius: 16,
                      border: Border.all(
                        color: _getIdColor(id, idMatched, pairs),
                        width: 2,
                      ),
                      color: _getIdColor(
                        id,
                        idMatched,
                        pairs,
                      ).withValues(alpha: 0.1),
                      child: Text(
                        id,
                        style: Style().latin(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Color _getJpColor(
    String jp,
    bool matched,
    bool selected,
    List<QuizPair> pairs,
  ) {
    if (!matched) {
      return selected ? AppColors.lavender : AppColors.line;
    }
    if (!showExplanation) {
      return AppColors.lavender;
    }
    // Check if the match is actually correct
    final matchedId = matchedPairs[jp];
    final pair = pairs.firstWhere((p) => p.jp == jp);
    return matchedId == pair.id ? AppColors.mint : AppColors.coral;
  }

  Color _getIdColor(String id, bool matched, List<QuizPair> pairs) {
    if (!matched) return AppColors.line;
    if (!showExplanation) return AppColors.lavender;

    // Find which jp is matched to this id
    final jp = matchedPairs.keys.firstWhere((k) => matchedPairs[k] == id);
    final pair = pairs.firstWhere((p) => p.jp == jp);
    return id == pair.id ? AppColors.mint : AppColors.coral;
  }
}
