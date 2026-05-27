import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/presentation/dictionary/dictionary_navigation.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/dictionary_pager.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/vocab_entry_card.dart';
import 'package:my_japan_tools/routing/route.gr.dart';

class DictionaryVocabList extends StatelessWidget {
  final List<VocabEntry> allEntries;
  final List<VocabEntry> pageEntries;
  final int currentPage;
  final int totalPages;
  final int pageSize;
  final ScrollController scrollController;
  final ValueChanged<int> onPageChanged;
  final Widget Function(String message) emptyBuilder;

  const DictionaryVocabList({
    super.key,
    required this.allEntries,
    required this.pageEntries,
    required this.currentPage,
    required this.totalPages,
    required this.pageSize,
    required this.scrollController,
    required this.onPageChanged,
    required this.emptyBuilder,
  });

  @override
  Widget build(BuildContext context) {
    if (allEntries.isEmpty) return emptyBuilder('No vocabulary entries found');

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            controller: scrollController,
            padding: EdgeInsets.fromLTRB(
              AppSetting.setWidth(20),
              AppSetting.setHeight(8),
              AppSetting.setWidth(20),
              AppSetting.setHeight(20),
            ),
            itemCount: pageEntries.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final entry = pageEntries[index];
              return VocabEntryCard(
                entry: entry,
                onTap: () {
                  DictionaryNavigation.setVocab(
                    allEntries,
                    (currentPage - 1) * pageSize + index,
                  );
                  context.router.push(DictionaryDetailRoute(vocabEntry: entry));
                },
              );
            },
          ),
        ),
        DictionaryPager(
          currentPage: currentPage,
          totalPages: totalPages,
          onPageChanged: onPageChanged,
        ),
      ],
    );
  }
}
