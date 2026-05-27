import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/manga/library/manga_browse_cubit.dart';
import 'package:my_japan_tools/domain/models/manga/manga_series.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_chapter_list_item.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

void showSeriesDetailSheet(BuildContext context, MangaSeries series) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
      value: context.read<MangaBrowseCubit>(),
      child: MangaSeriesDetailSheet(series: series),
    ),
  );
}

class MangaSeriesDetailSheet extends StatelessWidget {
  final MangaSeries series;
  const MangaSeriesDetailSheet({super.key, required this.series});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MangaBrowseCubit, MangaBrowseState>(
      builder: (context, state) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.bg,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            border: Border(top: BorderSide(color: AppColors.lavender, width: 0.5)),
          ),
          padding: EdgeInsets.fromLTRB(40.w, 30.h, 40.w, 60.h),
          constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.85),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHandle(),
                SizedBox(height: 40.h),
                _buildHeader(),
                SizedBox(height: 40.h),
                _buildSection('SYNOPSIS', _buildSynopsis()),
                SizedBox(height: 40.h),
                _buildSection('GENRES', _buildGenres()),
                SizedBox(height: 40.h),
                _buildSection('AVAILABLE LANGUAGES', _buildLanguages()),
                if (state.chapters.isNotEmpty) ...[
                  SizedBox(height: 40.h),
                  _buildSection('CHAPTERS (${state.chapters.length})', _buildChapterList(context, state)),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHandle() {
    return Center(
      child: Container(
        width: 80.w, height: 8.h,
        decoration: BoxDecoration(
          color: AppColors.textMuted.withValues(alpha:0.3),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(series.coverUrl ?? '', width: 240.w, height: 340.h, fit: BoxFit.cover),
        ),
        SizedBox(width: 32.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(series.title, style: Style().latin(fontSize: 38.sp, fontWeight: FontWeight.w800, color: Colors.white)),
              if (series.altTitle != null) ...[
                SizedBox(height: 8.h),
                Text(series.altTitle!, style: Style().jp(fontSize: 32.sp, color: AppColors.mint, fontWeight: FontWeight.w500)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSection(String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Container(width: 8.w, height: 30.h, decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(4))),
          SizedBox(width: 16.w),
          Text(title, style: Style().latin(fontSize: 28.sp, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 1.2)),
        ]),
        SizedBox(height: 16.h),
        content,
      ],
    );
  }

  Widget _buildSynopsis() {
    return Text(
      series.description ?? 'No description available.',
      style: Style().latin(fontSize: 32.sp, color: Colors.white.withValues(alpha:0.9), height: 1.5),
    );
  }

  Widget _buildGenres() {
    return Wrap(
      spacing: 12.w, runSpacing: 12.h,
      children: series.tags.map((tag) => Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.lavender.withValues(alpha:0.15),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.lavender.withValues(alpha:0.3)),
        ),
        child: Text(tag.toUpperCase(), style: Style().latin(fontSize: 26.sp, fontWeight: FontWeight.w600, color: AppColors.lavender)),
      )).toList(),
    );
  }

  Widget _buildLanguages() {
    return Wrap(
      spacing: 12.w, runSpacing: 12.h,
      children: series.availableLanguages.map((lang) {
        final isJa = lang == 'ja';
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: isJa ? AppColors.blue.withValues(alpha:0.2) : AppColors.surfaceHi,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isJa ? AppColors.blue : AppColors.textMuted.withValues(alpha:0.2)),
          ),
          child: Text(lang.toUpperCase(), style: Style().latin(fontSize: 28.sp, fontWeight: FontWeight.w700, color: isJa ? AppColors.blue : AppColors.textDim)),
        );
      }).toList(),
    );
  }

  Widget _buildChapterList(BuildContext context, MangaBrowseState state) {
    return Column(
      children: [
        ...state.chapters.skip(state.chapterPage * 10).take(10).map((ch) => MangaChapterListItem(chapter: ch, series: series)),
        if (state.chapters.length > 10) ...[
          SizedBox(height: 24.h),
          _buildPagination(context, state),
        ],
      ],
    );
  }

  Widget _buildPagination(BuildContext context, MangaBrowseState state) {
    final totalPages = ((state.chapters.length - 1) / 10).floor() + 1;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _pageBtn(Icons.chevron_left, state.chapterPage > 0, () => context.read<MangaBrowseCubit>().setChapterPage(state.chapterPage - 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Text('PAGE ${state.chapterPage + 1} / $totalPages', style: Style().latin(fontSize: 28.sp, fontWeight: FontWeight.w700, color: AppColors.blue, letterSpacing: 1.2)),
        ),
        _pageBtn(Icons.chevron_right, (state.chapterPage + 1) * 10 < state.chapters.length, () => context.read<MangaBrowseCubit>().setChapterPage(state.chapterPage + 1)),
      ],
    );
  }

  Widget _pageBtn(IconData icon, bool isActive, VoidCallback onTap) {
    return InkWell(
      onTap: isActive ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: isActive ? AppColors.blue.withValues(alpha:0.15) : AppColors.surfaceHi.withValues(alpha:0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isActive ? AppColors.blue.withValues(alpha:0.5) : AppColors.textMuted.withValues(alpha:0.1)),
        ),
        child: Icon(icon, color: isActive ? AppColors.blue : AppColors.textMuted.withValues(alpha:0.3), size: 40.sp),
      ),
    );
  }
}
