import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

class QuizDetailPopup extends StatelessWidget {
  final QuizModel question;
  final String? userAnswer;
  final bool isCorrect;

  const QuizDetailPopup({
    super.key,
    required this.question,
    required this.userAnswer,
    required this.isCorrect,
  });

  static Future<void> show(
    BuildContext context, {
    required QuizModel question,
    String? userAnswer,
    required bool isCorrect,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => QuizDetailPopup(
        question: question,
        userAnswer: userAnswer,
        isCorrect: isCorrect,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      builder: (_, controller) => Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            _buildHandle(),
            _buildHeader(context),
            Expanded(
              child: ListView(
                controller: controller,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                children: [
                  if (!isCorrect) ...[
                    _buildCorrectAnswerCard(),
                    Space.h(16),
                  ],
                  if (question.passage != null &&
                      question.passage!.isNotEmpty) ...[
                    _buildSection(
                      icon: Icons.menu_book_rounded,
                      iconColor: AppColors.blue,
                      title: 'Teks Bacaan',
                      child: _buildPassageText(question.passage!),
                    ),
                    Space.h(16),
                  ],
                  _buildSection(
                    icon: Icons.lightbulb_outline_rounded,
                    iconColor: AppColors.mint,
                    title: 'Penjelasan',
                    child: _buildBodyText(question.explanation),
                  ),
                  if (question.detailExplanation != null &&
                      question.detailExplanation!.isNotEmpty) ...[
                    Space.h(16),
                    _buildSection(
                      icon: Icons.analytics_outlined,
                      iconColor: AppColors.lavender,
                      title: 'Analisis Pilihan',
                      child: _buildDetailExplanation(
                          question.detailExplanation!),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHandle() {
    return Container(
      margin: const EdgeInsets.only(top: 12, bottom: 8),
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: AppColors.line,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 8, 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.lavender.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.school_rounded,
              color: AppColors.lavender,
              size: 18,
            ),
          ),
          Space.w(12),
          Expanded(
            child: Text(
              'Detail Penjelasan',
              style: Style().latin(
                fontSize: AppSetting.setFontSize(34),
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildCorrectAnswerCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.mint.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.mint.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline_rounded,
              color: AppColors.mint, size: 20),
          Space.w(10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'JAWABAN BENAR',
                  style: Style().latin(
                    fontSize: AppSetting.setFontSize(22),
                    fontWeight: FontWeight.w900,
                    color: AppColors.mint,
                    letterSpacing: 0.5,
                  ),
                ),
                Space.h(2),
                Text(
                  question.correctAnswer,
                  style: Style().jp(
                    fontSize: AppSetting.setFontSize(34),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required IconData icon,
    required Color iconColor,
    required String title,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 16),
            Space.w(6),
            Text(
              title.toUpperCase(),
              style: Style().latin(
                fontSize: AppSetting.setFontSize(22),
                fontWeight: FontWeight.w900,
                color: AppColors.textMuted,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
        Space.h(8),
        child,
      ],
    );
  }

  Widget _buildPassageText(String text) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: Style().jp(
          fontSize: AppSetting.setFontSize(32),
          height: 1.8,
          color: AppColors.text,
        ),
      ),
    );
  }

  Widget _buildBodyText(String text) {
    return Text(
      text,
      style: Style().latin(
        fontSize: AppSetting.setFontSize(32),
        color: AppColors.text,
        height: 1.6,
      ),
    );
  }

  Widget _buildDetailExplanation(String detail) {
    final lines = detail
        .split(RegExp(r'(?=[A-D]\s*[（(])'))
        .where((l) => l.trim().isNotEmpty)
        .toList();

    if (lines.length <= 1) return _buildBodyText(detail);

    return Column(
      children: lines.map((line) {
        final isCorrectLine = line.contains('BENAR');
        final color = isCorrectLine ? AppColors.mint : AppColors.coral;
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withValues(alpha: 0.2)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                isCorrectLine
                    ? Icons.check_rounded
                    : Icons.close_rounded,
                color: color,
                size: 16,
              ),
              Space.w(8),
              Expanded(
                child: Text(
                  line.trim(),
                  style: Style().latin(
                    fontSize: AppSetting.setFontSize(30),
                    color: AppColors.text,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
