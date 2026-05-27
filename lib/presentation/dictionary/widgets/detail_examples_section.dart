import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/presentation/dictionary/related_vocab_screen.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class ExamplesSection extends StatelessWidget {
  final DictionaryEntry? kanjiEntry;
  final VocabEntry? vocabEntry;
  final bool hideFurigana;

  const ExamplesSection({super.key, this.kanjiEntry, this.vocabEntry, this.hideFurigana = false});

  @override
  Widget build(BuildContext context) {
    if (kanjiEntry != null && kanjiEntry!.exampleWords != null) {
      return _buildKanjiExamples(kanjiEntry!.exampleWords!);
    }
    if (vocabEntry != null && vocabEntry!.exampleSentenceJp != null) {
      return _buildVocabExample(hideFurigana);
    }
    return const SizedBox();
  }

  Widget _buildKanjiExamples(List<String> words) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('EXAMPLE WORDS', style: Style().latin(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.textDim, letterSpacing: 1.6)),
                Text('${words.length} items', style: Style().latin(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textMuted)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
            child: Column(
              children: words.asMap().entries.map((e) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  border: e.key == 0 ? null : const Border(top: BorderSide(color: AppColors.line)),
                ),
                child: Row(
                  children: [
                    Expanded(child: Text(e.value, style: Style().jp(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.text))),
                  ],
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVocabExample(bool hideFurigana) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text('EXAMPLE SENTENCE', style: Style().latin(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.textDim, letterSpacing: 1.6)),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(vocabEntry!.exampleSentenceJp!, style: Style().jp(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.text)),
                if (!hideFurigana && vocabEntry!.exampleSentenceId != null) ...[
                  const SizedBox(height: 6),
                  Text(vocabEntry!.exampleSentenceId!, style: Style().latin(fontSize: 14, color: AppColors.textMuted)),
                ],
                if (hideFurigana && vocabEntry!.exampleSentenceId != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    height: 14,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceHi,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RelatedVocabButton extends StatelessWidget {
  final String kanjiChar;
  final List<VocabEntry> vocabList;

  const RelatedVocabButton({super.key, required this.kanjiChar, required this.vocabList});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => RelatedVocabScreen(kanjiChar: kanjiChar, vocabList: vocabList),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: AppColors.mint.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(11)),
              alignment: Alignment.center,
              child: Text(kanjiChar, style: Style().jp(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.mint)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kotoba yang menggunakan kanji ini', style: Style().latin(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.text)),
                  const SizedBox(height: 2),
                  Text('${vocabList.length} kata ditemukan', style: Style().latin(fontSize: 12, color: AppColors.textDim)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textDim, size: 22),
          ],
        ),
      ),
    );
  }
}
