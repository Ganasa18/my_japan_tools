import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/vocab_entry_card.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class RelatedVocabScreen extends StatelessWidget {
  final String kanjiChar;
  final List<VocabEntry> vocabList;

  const RelatedVocabScreen({
    super.key,
    required this.kanjiChar,
    required this.vocabList,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(color: AppColors.line),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: AppColors.text,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '「$kanjiChar」を使う言葉',
                          style: Style().jp(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${vocabList.length} kotoba ditemukan',
                          style: Style().latin(
                            fontSize: 11,
                            color: AppColors.textDim,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                itemCount: vocabList.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final vocab = vocabList[index];
                  return VocabEntryCard(
                    entry: vocab,
                    onTap: () => context.router.push(
                      DictionaryDetailRoute(vocabEntry: vocab),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
