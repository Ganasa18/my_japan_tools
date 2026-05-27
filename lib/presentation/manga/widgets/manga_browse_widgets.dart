import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class MangaBrowseSearchBar extends StatelessWidget {
  final Function(String)? onSearch;
  const MangaBrowseSearchBar({super.key, this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 16, color: AppColors.textMuted),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              onSubmitted: onSearch,
              style: Style().jp(fontSize: 36.sp),
              decoration: const InputDecoration(
                hintText: 'Search manga...',
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          Text('/manga?title=…', style: TextStyle(fontFamily: 'monospace', fontSize: 24.sp, color: AppColors.textMuted, letterSpacing: 0.6)),
        ],
      ),
    );
  }
}

class MangaBrowseGenreFilters extends StatelessWidget {
  final List<String> genres;
  const MangaBrowseGenreFilters({super.key, required this.genres});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: genres.asMap().entries.map((e) {
          final active = e.key < 2;
          return Padding(
            padding: EdgeInsets.only(right: 6.w),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: active ? AppColors.coral.withValues(alpha: 0.08) : Colors.transparent,
                border: Border.all(color: active ? AppColors.coral : AppColors.line),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(e.value, style: Style().latin(fontSize: 28.sp, fontWeight: FontWeight.w700, color: active ? AppColors.coral : AppColors.textMuted)),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class MangaDownloadAllCta extends StatelessWidget {
  final int count;
  const MangaDownloadAllCta({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lavender.withValues(alpha: 0.06),
        border: Border.all(color: AppColors.lavender.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(width: 34, height: 34, decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.star, size: 16, color: AppColors.bg)),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Download all + pre-OCR', style: Style().latin(fontSize: 32.sp, fontWeight: FontWeight.w700)),
                SizedBox(height: 1.h),
                Text('$count chapters · ~${(count * 15).toStringAsFixed(1)} MB · Estimate: ${((count * 15) / 50).ceil()} min', style: Style().latin(fontSize: 24.sp, color: AppColors.textMuted)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lavender,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              minimumSize: Size.zero,
            ),
            child: Text('QUEUE', style: Style().latin(fontSize: 28.sp, fontWeight: FontWeight.w800, color: AppColors.bg, letterSpacing: 0.3)),
          ),
        ],
      ),
    );
  }
}

class MangaBrowsePipelineFooter extends StatelessWidget {
  const MangaBrowsePipelineFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceLo,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.language, size: 12, color: AppColors.textMuted),
            SizedBox(width: 6.w),
            Text('PIPELINE', style: TextStyle(fontFamily: 'monospace', fontSize: 24.sp, color: AppColors.textMuted, letterSpacing: 0.6, fontWeight: FontWeight.w700)),
          ]),
          SizedBox(height: 8.h),
          _row('GET', '/manga?availableTranslatedLanguage[]=ja', AppColors.mint, '200'),
          SizedBox(height: 4.h),
          _row('GET', '/manga/{id}/feed?lang[]=ja', AppColors.mint, '200'),
          SizedBox(height: 4.h),
          _row('GET', '/at-home/server/{chapter}', AppColors.lavender, '200'),
          SizedBox(height: 4.h),
          _row('POST', 'openrouter → claude-haiku · translate', AppColors.blue, 'cache'),
        ],
      ),
    );
  }

  Widget _row(String method, String url, Color tint, String code) {
    return Row(
      children: [
        SizedBox(width: 80.w, child: Text(method, style: TextStyle(fontFamily: 'monospace', fontSize: 22.sp, fontWeight: FontWeight.w800, color: tint))),
        Expanded(child: Text(url, style: TextStyle(fontFamily: 'monospace', fontSize: 22.sp, color: AppColors.textMuted), maxLines: 1, overflow: TextOverflow.ellipsis)),
        Text(code, style: TextStyle(fontFamily: 'monospace', fontSize: 22.sp, fontWeight: FontWeight.w700, color: tint)),
      ],
    );
  }
}
