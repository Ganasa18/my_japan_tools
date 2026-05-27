import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class FlashcardFinishedView extends StatelessWidget {
  final int totalCards;
  final List<Map<String, dynamic>> correctItems;
  final List<Map<String, dynamic>> incorrectItems;
  final VoidCallback onFinish;
  final VoidCallback onRestart;

  const FlashcardFinishedView({
    super.key,
    required this.totalCards,
    required this.correctItems,
    required this.incorrectItems,
    required this.onFinish,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    vertical: 40,
                    horizontal: 24,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.stars_rounded,
                        size: 80,
                        color: AppColors.mint,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        "Session Complete!",
                        style: Style().latin(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "You mastered ${correctItems.length} out of $totalCards cards",
                        style: Style().latin(
                          fontSize: 16,
                          color: AppColors.textDim,
                        ),
                      ),
                      const SizedBox(height: 32),

                      if (incorrectItems.isNotEmpty) ...[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Needs Review",
                            style: Style().latin(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.coral,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            alignment: WrapAlignment.start,
                            children: incorrectItems
                                .map(
                                  (item) =>
                                      _buildItemChip(item, isCorrect: false),
                                )
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],

                      if (correctItems.isNotEmpty) ...[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Mastered",
                            style: Style().latin(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.mint,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            alignment: WrapAlignment.start,
                            children: correctItems
                                .map(
                                  (item) =>
                                      _buildItemChip(item, isCorrect: true),
                                )
                                .toList(),
                          ),
                        ),
                      ],
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.bg,
                  border: Border(
                    top: BorderSide(
                      color: AppColors.line.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue.withValues(
                            alpha: 0.2,
                          ),
                          foregroundColor: AppColors.blue,
                          side: const BorderSide(
                            color: AppColors.blue,
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        onPressed: onFinish,
                        child: Text(
                          "Finish Practice",
                          style: Style().latin(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextButton(
                      onPressed: onRestart,
                      child: Text(
                        "Practice Again",
                        style: Style().latin(
                          fontSize: 16,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItemChip(Map<String, dynamic> item, {required bool isCorrect}) {
    final type = item['_ui_type'] ?? '';
    String mainText = (type == 'kanji')
        ? (item['kanji'] ?? '')
        : (item['kana'] ?? item['character'] ?? '');
    if (mainText.isEmpty) mainText = item['romaji'] ?? '?';

    final color = isCorrect ? AppColors.mint : AppColors.coral;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        mainText,
        style: Style().jp(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}
