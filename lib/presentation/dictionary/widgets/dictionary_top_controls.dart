import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/vocab_filters_bar.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class DictionaryTopControls extends StatefulWidget {
  final TabController tabController;
  final TextEditingController searchController;
  final ValueChanged<String> onSearch;
  final String selectedKanjiLevel;
  final ValueChanged<String> onKanjiLevelChanged;
  final String selectedVocabLevel;
  final String selectedPartOfSpeech;
  final String selectedVocabSort;
  final int vocabResultCount;
  final Map<String, int> partOfSpeechCounts;
  final ValueChanged<String> onVocabLevelChanged;
  final ValueChanged<String> onPartOfSpeechChanged;
  final ValueChanged<String> onVocabSortChanged;

  const DictionaryTopControls({
    super.key,
    required this.tabController,
    required this.searchController,
    required this.onSearch,
    required this.selectedKanjiLevel,
    required this.onKanjiLevelChanged,
    required this.selectedVocabLevel,
    required this.selectedPartOfSpeech,
    required this.selectedVocabSort,
    required this.vocabResultCount,
    required this.partOfSpeechCounts,
    required this.onVocabLevelChanged,
    required this.onPartOfSpeechChanged,
    required this.onVocabSortChanged,
  });

  @override
  State<DictionaryTopControls> createState() => _DictionaryTopControlsState();
}

class _DictionaryTopControlsState extends State<DictionaryTopControls> {
  bool _showFilters = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _Header(),
        _Tabs(tabController: widget.tabController),
        _SearchBar(
          controller: widget.searchController,
          isKanjiTab: widget.tabController.index == 0,
          onSearch: widget.onSearch,
          showFilters: _showFilters,
          onToggleFilters: () {
            setState(() {
              _showFilters = !_showFilters;
            });
          },
        ),
        if (_showFilters)
          widget.tabController.index == 0
              ? _KanjiFilters(
                  selected: widget.selectedKanjiLevel,
                  onChanged: widget.onKanjiLevelChanged,
                )
              : VocabFiltersBar(
                  selectedLevel: widget.selectedVocabLevel,
                  selectedPartOfSpeech: widget.selectedPartOfSpeech,
                  selectedSort: widget.selectedVocabSort,
                  resultCount: widget.vocabResultCount,
                  partOfSpeechCounts: widget.partOfSpeechCounts,
                  onLevelChanged: widget.onVocabLevelChanged,
                  onPartOfSpeechChanged: widget.onPartOfSpeechChanged,
                  onSortChanged: widget.onVocabSortChanged,
                )
        else
          Space.h(20),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSetting.setWidth(20),
        AppSetting.setHeight(16),
        AppSetting.setWidth(20),
        0,
      ),
      child: Row(
        children: [
          AppIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onPressed: () => context.router.push(const HomeRoute()),
          ),
          Space.w(22),
          Text(
            'Dictionary',
            style: Style().latin(fontSize: 36.sp, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          AppIconButton(
            icon: Icons.bookmark_rounded,
            onPressed: () => context.router.push(const RememorizeListRoute()),
          ),
        ],
      ),
    );
  }
}

class _Tabs extends StatelessWidget {
  final TabController tabController;

  const _Tabs({required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSetting.setWidth(20),
        AppSetting.setHeight(30),
        AppSetting.setWidth(20),
        0,
      ),
      child: Container(
        height: AppSetting.setHeight(100),
        decoration: BoxDecoration(
          color: AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TabBar(
          controller: tabController,
          indicator: BoxDecoration(
            color: AppColors.mint,
            borderRadius: BorderRadius.circular(10),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelColor: AppColors.bg,
          unselectedLabelColor: AppColors.textDim,
          labelStyle: Style().latin(
            fontSize: 36.sp,
            fontWeight: FontWeight.w700,
          ),
          unselectedLabelStyle: Style().latin(fontSize: 36.sp),
          tabs: const [
            Tab(text: 'Kanji'),
            Tab(text: 'Vocabulary'),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final bool isKanjiTab;
  final ValueChanged<String> onSearch;
  final bool showFilters;
  final VoidCallback onToggleFilters;

  const _SearchBar({
    required this.controller,
    required this.isKanjiTab,
    required this.onSearch,
    required this.showFilters,
    required this.onToggleFilters,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSetting.setWidth(20),
        AppSetting.setHeight(30),
        AppSetting.setWidth(20),
        0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
        ),
        child: TextField(
          controller: controller,
          onChanged: onSearch,
          style: Style().latin(color: AppColors.text, fontSize: 36.sp),
          decoration: InputDecoration(
            hintText: isKanjiTab
                ? 'Search kanji, reading, meaning...'
                : 'Search kana, romaji, meaning...',
            hintStyle: Style().latin(color: AppColors.textDim, fontSize: 36.sp),
            border: InputBorder.none,
            prefixIcon: Icon(
              Icons.search_rounded,
              color: AppColors.textDim,
              size: 52.sp,
            ),
            suffixIcon: GestureDetector(
              onTap: onToggleFilters,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Icon(
                  showFilters
                      ? Icons.filter_alt_rounded
                      : Icons.filter_alt_outlined,
                  color: showFilters ? AppColors.mint : AppColors.textDim,
                  size: 52.sp,
                ),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }
}

class _KanjiFilters extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  const _KanjiFilters({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: AppSetting.setHeight(40),
        bottom: AppSetting.setHeight(40),
      ),
      child: SizedBox(
        height: AppSetting.setHeight(100),
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: AppSetting.setWidth(20)),
          scrollDirection: Axis.horizontal,
          itemCount: _KanjiFilters._levels.length,
          separatorBuilder: (_, __) => Space.w(8),
          itemBuilder: (context, index) {
            final filter = _KanjiFilters._levels[index];
            final isSelected = filter == selected;
            return GestureDetector(
              onTap: () => onChanged(filter),
              child: AppPill(
                text: filter,
                color: isSelected ? AppColors.mint : AppColors.lavender,
                textColor: isSelected ? AppColors.mint : AppColors.textDim,
                fontSize: 36.sp,
              ),
            );
          },
        ),
      ),
    );
  }

  static const _levels = ['ALL', 'N5', 'N4', 'N3', 'N2', 'N1'];
}
