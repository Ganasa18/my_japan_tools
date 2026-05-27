import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class VocabFiltersBar extends StatelessWidget {
  final String selectedLevel;
  final String selectedPartOfSpeech;
  final String selectedSort;
  final int resultCount;
  final Map<String, int> partOfSpeechCounts;
  final ValueChanged<String> onLevelChanged;
  final ValueChanged<String> onPartOfSpeechChanged;
  final ValueChanged<String> onSortChanged;

  const VocabFiltersBar({
    super.key,
    required this.selectedLevel,
    required this.selectedPartOfSpeech,
    required this.selectedSort,
    required this.resultCount,
    required this.partOfSpeechCounts,
    required this.onLevelChanged,
    required this.onPartOfSpeechChanged,
    required this.onSortChanged,
  });

  static const levels = ['ALL', 'N5', 'N4', 'N3', 'N2', 'N1'];
  static const partsOfSpeech = ['ALL', 'Noun', 'Verb', 'Adjective', 'Kotoba'];
  static const sorts = ['Frequency', 'JLPT', 'A-Z', 'Recent'];

  @override
  Widget build(BuildContext context) {
    final totalCount = partOfSpeechCounts['ALL'] ?? 0;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSetting.setWidth(20),
        AppSetting.setHeight(24),
        AppSetting.setWidth(20),
        AppSetting.setHeight(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _chipRow(
            levels,
            selectedLevel,
            onLevelChanged,
            compact: true,
            selectedColor: AppColors.lavender,
          ),
          const SizedBox(height: 12),
          _sectionTitle('Part of speech', '$totalCount total'),
          const SizedBox(height: 8),
          _partOfSpeechRow(
            partsOfSpeech,
            selectedPartOfSpeech,
            onPartOfSpeechChanged,
            selectedColor: AppColors.mint,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _chipRow(
                  sorts,
                  selectedSort,
                  onSortChanged,
                  compact: true,
                  selectedColor: AppColors.blue,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$resultCount results',
                style: Style().latin(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, String action) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Style().latin(
              fontSize: 26.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.text,
            ),
          ),
        ),
        Text(
          action,
          style: Style().latin(
            fontSize: 26.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }

  Widget _partOfSpeechRow(
    List<String> items,
    String selected,
    ValueChanged<String> onChanged, {
    required Color selectedColor,
  }) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final item = items[index];
          final on = item == selected;
          final count = partOfSpeechCounts[item] ?? 0;
          return InkWell(
            onTap: () => onChanged(item),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: on
                    ? selectedColor.withValues(alpha: 0.18)
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: on
                      ? selectedColor.withValues(alpha: 0.75)
                      : AppColors.line,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item,
                    style: Style().latin(
                      fontSize: 34.sp,
                      fontWeight: FontWeight.w800,
                      color: on ? selectedColor : AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: on
                          ? selectedColor.withValues(alpha: 0.15)
                          : AppColors.surfaceHi,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '$count',
                      style: Style().latin(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: on ? selectedColor : AppColors.textDim,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _chipRow(
    List<String> items,
    String selected,
    ValueChanged<String> onChanged, {
    bool compact = false,
    required Color selectedColor,
  }) {
    return SizedBox(
      height: compact ? 34 : 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final item = items[index];
          final on = item == selected;
          return InkWell(
            onTap: () => onChanged(item),
            borderRadius: BorderRadius.circular(compact ? 999 : 12),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 13 : 12,
                vertical: compact ? 7 : 9,
              ),
              decoration: BoxDecoration(
                color: on
                    ? selectedColor.withValues(alpha: compact ? 0.14 : 0.18)
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(compact ? 999 : 12),
                border: Border.all(
                  color: on
                      ? selectedColor.withValues(alpha: 0.75)
                      : AppColors.line,
                ),
              ),
              child: Text(
                item,
                style: Style().latin(
                  fontSize: compact ? 34.sp : 35.sp,
                  fontWeight: FontWeight.w800,
                  color: on ? selectedColor : AppColors.textMuted,
                  letterSpacing: compact ? 0.4 : 0,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
