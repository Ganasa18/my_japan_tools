import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

class QuizQuestionCard extends StatelessWidget {
  final QuizModel question;
  final Function(String) onSpeak;
  final Set<String> seenKanji;

  const QuizQuestionCard({
    super.key,
    required this.question,
    required this.onSpeak,
    this.seenKanji = const {},
  });

  // ----------------------------------------------------------------
  // Furigana helpers (public so quiz_screen can use them)
  // ----------------------------------------------------------------

  // Matches 漢字（ふりがな）or 漢字(ふりがな) — full-width or half-width parens
  static final _furiganaRegex = RegExp(
    r'([一-鿿]+)[（(]([぀-ゟ゠-ヿ]+)[）)]',
  );

  static Set<String> extractKanji(String text) {
    return _furiganaRegex.allMatches(text).map((m) => m.group(1)!).toSet();
  }

  static String stripKnownFurigana(String text, Set<String> seen) {
    if (seen.isEmpty) return text;
    return text.replaceAllMapped(_furiganaRegex, (m) {
      return seen.contains(m.group(1)!) ? m.group(1)! : m.group(0)!;
    });
  }

  // ----------------------------------------------------------------

  static final _jpRegex = RegExp(r'[ぁ-ゟ゠-ヿ一-鿿]');

  @override
  Widget build(BuildContext context) {
    if (question.type == 'dokkai') return _buildDokkai();

    String displayPrompt;
    if (question.type == 'listening') {
      displayPrompt =
          question.prompt.replaceAll(RegExp(r'\*[^*]+\*'), '').trim();
    } else {
      displayPrompt = stripKnownFurigana(question.prompt, seenKanji);
    }

    if (displayPrompt.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(),
        AppCard(
          padding: EdgeInsets.all(AppSetting.setWidth(30)),
          color: AppColors.surface,
          borderRadius: 8,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildPromptText(displayPrompt)),
                  if (_showSpeakButton()) _buildSpeakButton(),
                ],
              ),
              if (question.hint != null && question.hint!.isNotEmpty)
                _buildHint(),
            ],
          ),
        ),
      ],
    );
  }

  // ---- Dokkai layout ----
  Widget _buildDokkai() {
    final displayPassage =
        stripKnownFurigana(question.passage ?? '', seenKanji);
    final displayPrompt = stripKnownFurigana(question.prompt, seenKanji);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel(
          Icons.menu_book_rounded,
          AppColors.blue,
          'TEKS BACAAN',
        ),
        Space.h(8),
        AppCard(
          padding: EdgeInsets.all(AppSetting.setWidth(24)),
          color: AppColors.blue.withValues(alpha: 0.05),
          borderRadius: 10,
          border: Border.all(color: AppColors.blue.withValues(alpha: 0.15)),
          child: Text(
            displayPassage,
            style: Style().jp(
              fontSize: AppSetting.setFontSize(34),
              height: 1.9,
              color: AppColors.text,
            ),
          ),
        ),
        Space.h(20),
        _buildSectionLabel(
          Icons.help_outline_rounded,
          AppColors.lavender,
          'PERTANYAAN',
        ),
        Space.h(8),
        AppCard(
          padding: EdgeInsets.all(AppSetting.setWidth(30)),
          color: AppColors.surface,
          borderRadius: 8,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPromptText(displayPrompt),
              if (question.hint != null && question.hint!.isNotEmpty)
                _buildHint(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionLabel(IconData icon, Color color, String label) {
    return Row(
      children: [
        Icon(icon, color: color, size: 14),
        Space.w(6),
        Text(
          label,
          style: Style().latin(
            fontSize: AppSetting.setFontSize(24),
            fontWeight: FontWeight.w900,
            color: color,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }

  Widget _buildLabel() {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSetting.setWidth(4),
        bottom: AppSetting.setHeight(8),
      ),
      child: Text(
        _getQuestionLabel(),
        style: Style().latin(
          fontSize: AppSetting.setFontSize(28),
          color: AppColors.textMuted,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildPromptText(String text) {
    return Text(
      text,
      style: _jpRegex.hasMatch(text)
          ? Style().jp(
              fontSize: AppSetting.setFontSize(45),
              fontWeight: FontWeight.bold,
              height: 1.4,
            )
          : Style().latin(
              fontSize: AppSetting.setFontSize(45),
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
    );
  }

  Widget _buildSpeakButton() {
    return Padding(
      padding: EdgeInsets.only(left: AppSetting.setWidth(28)),
      child: AppIconButton(
        icon: Icons.volume_up_rounded,
        iconColor: AppColors.blue,
        onPressed: () => onSpeak(
          question.audioPrompt ?? _extractJapanese(question.prompt),
        ),
        size: AppSetting.setWidth(70),
      ),
    );
  }

  Widget _buildHint() {
    return Column(
      children: [
        Space.h(12),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSetting.setWidth(12),
            vertical: AppSetting.setHeight(8),
          ),
          decoration: BoxDecoration(
            color: AppColors.surfaceHi,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            question.hint!,
            style: Style().jp(
              fontSize: AppSetting.setFontSize(28),
              color: AppColors.textMuted,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  bool _showSpeakButton() {
    return question.type == 'multiple_choice' ||
        question.type == 'kana_to_romaji' ||
        question.type == 'translation' ||
        question.type == 'fill_blank';
  }

  static String _extractJapanese(String text) {
    final matches = _jpRegex.allMatches(text);
    if (matches.isEmpty) return text;
    final buffer = StringBuffer();
    for (final m in matches) { buffer.write(m.group(0)); }
    return buffer.toString();
  }

  String _getQuestionLabel() {
    switch (question.type) {
      case 'listening':
        return 'DENGARKAN DAN PILIH';
      case 'translation':
        return 'TERJEMAHKAN KE INDONESIA';
      case 'kana_to_romaji':
        return 'APA ROMAJINYA?';
      case 'fill_blank':
        return 'LENGKAPI KALIMAT';
      case 'matching':
        return 'COCOKKAN PASANGAN';
      case 'drawing':
      case 'kanji_write':
        return 'TULIS KANJI';
      default:
        return 'PILIH JAWABAN YANG BENAR';
    }
  }
}
