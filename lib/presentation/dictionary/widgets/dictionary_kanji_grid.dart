import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/presentation/dictionary/dictionary_navigation.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/dictionary_pager.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/kanji_entry_card.dart';
import 'package:my_japan_tools/routing/route.gr.dart';

class DictionaryKanjiGrid extends StatelessWidget {
  final List<DictionaryEntry> allEntries;
  final List<DictionaryEntry> pageEntries;
  final int currentPage;
  final int totalPages;
  final int pageSize;
  final ScrollController scrollController;
  final ValueChanged<int> onPageChanged;
  final Widget Function(String message) emptyBuilder;

  const DictionaryKanjiGrid({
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
    if (allEntries.isEmpty) return emptyBuilder('No kanji entries found');

    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            controller: scrollController,
            padding: EdgeInsets.fromLTRB(
              AppSetting.setWidth(20),
              AppSetting.setHeight(8),
              AppSetting.setWidth(20),
              AppSetting.setHeight(20),
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: AppSetting.isTablet(context) ? 5 : 3,
              crossAxisSpacing: AppSetting.setWidth(20),
              mainAxisSpacing: AppSetting.setHeight(20),
              childAspectRatio: 0.7,
            ),
            itemCount: pageEntries.length,
            itemBuilder: (context, index) {
              final entry = pageEntries[index];
              return KanjiEntryCard(
                entry: entry,
                onTap: () {
                  DictionaryNavigation.setKanji(
                    allEntries,
                    (currentPage - 1) * pageSize + index,
                  );
                  context.router.push(DictionaryDetailRoute(kanjiEntry: entry));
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
