import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/manga/manga_series.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_series_detail_sheet.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class MangaBrowseSeriesCard extends StatelessWidget {
  final MangaSeries series;
  final VoidCallback? onTap;
  // null = still fetching, -1 = error/unknown, 0 = external only, >0 = readable
  final int? readableChapterCount;

  const MangaBrowseSeriesCard({
    super.key,
    required this.series,
    this.onTap,
    this.readableChapterCount,
  });

  @override
  Widget build(BuildContext context) {
    const Color tint = AppColors.mint;
    return GestureDetector(
      onTap: onTap,
      child: AppCard(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  _buildCover(),
                  SizedBox(width: 14.w),
                  Expanded(child: _buildInfo(context)),
                ],
              ),
            ),
            if (series.description != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: Text(
                  series.description!,
                  style: Style().latin(fontSize: 32.sp, color: AppColors.textMuted, height: 1.55),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: _buildActions(tint),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCover() {
    return Container(
      width: 96, height: 144,
      decoration: BoxDecoration(color: AppColors.surfaceHi, borderRadius: BorderRadius.circular(10)),
      clipBehavior: Clip.hardEdge,
      child: Stack(children: [
        if (series.coverUrl != null)
          Positioned.fill(child: Image.network(series.coverUrl!, fit: BoxFit.cover)),
        if (series.coverUrl == null)
          Positioned(right: -10, top: -6, child: Text(
            series.title[0],
            style: Style().jp(fontSize: 160.sp, fontWeight: FontWeight.w700, color: const Color(0x52000000), height: 1),
          )),
      ]),
    );
  }

  Widget _buildInfo(BuildContext context) {
    return GestureDetector(
      onTap: () => showSeriesDetailSheet(context, series),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(series.title, style: Style().jp(fontSize: 48.sp, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
          if (series.altTitle != null)
            Text(series.altTitle!, style: Style().latin(fontSize: 32.sp, color: AppColors.textMuted), maxLines: 1, overflow: TextOverflow.ellipsis),
          SizedBox(height: 6.h),
          Wrap(spacing: 6, runSpacing: 6, children: [
            ...series.availableLanguages.take(5).map((lang) => AppPill(text: lang, color: lang == 'ja' ? AppColors.blue : AppColors.textMuted)),
            if (series.availableLanguages.length > 5) AppPill(text: '+${series.availableLanguages.length - 5}', color: AppColors.lavender),
            if (series.status != null) AppPill(text: series.status!, color: AppColors.textMuted),
            _buildChapterCountBadge(),
          ]),
        ],
      ),
    );
  }

  Widget _buildChapterCountBadge() {
    if (readableChapterCount == null) {
      return const AppPill(text: '···', color: AppColors.textMuted);
    }
    if (readableChapterCount! == 0) {
      return const AppPill(text: 'EXTERNAL', color: AppColors.coral);
    }
    return AppPill(text: '$readableChapterCount ch', color: AppColors.mint);
  }

  Widget _buildActions(Color tint) {
    final isExternal = readableChapterCount != null && readableChapterCount! == 0;
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: isExternal ? null : onTap,
            icon: Icon(isExternal ? Icons.open_in_new : Icons.list, size: 14, color: AppColors.bg),
            label: Text(
              isExternal ? 'External only' : 'Show chapters',
              style: Style().latin(fontSize: 36.sp, fontWeight: FontWeight.w700, color: AppColors.bg),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: isExternal ? AppColors.textMuted : tint,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              padding: const EdgeInsets.symmetric(vertical: 11),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.bookmark, size: 14, color: AppColors.text),
          label: Text('Library', style: Style().latin(fontSize: 36.sp, fontWeight: FontWeight.w600, color: AppColors.text)),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.line),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
          ),
        ),
      ],
    );
  }
}
