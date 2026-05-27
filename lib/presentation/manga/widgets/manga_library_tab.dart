import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/manga/library/manga_library_cubit.dart';
import 'package:my_japan_tools/domain/models/manga/manga_chapter.dart';
import 'package:my_japan_tools/domain/models/manga/manga_series.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_shared_widgets.dart';

class MangaLibraryTab extends StatelessWidget {
  const MangaLibraryTab({super.key});

  Color _tintFor(String id) {
    const colors = [AppColors.coral, AppColors.mint, AppColors.lavender, AppColors.blue];
    return colors[id.hashCode.abs() % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MangaLibraryCubit, MangaLibraryState>(
      builder: (context, state) {
        if (state.isLoading) return _buildLoading();
        if (state.errorMessage != null) return _buildError(state.errorMessage!);
        if (state.series.isEmpty) return _buildEmpty();
        return _buildContent(context, state);
      },
    );
  }

  Widget _buildContent(BuildContext context, MangaLibraryState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildOfflineBanner(state),
        SizedBox(height: 32.h),
        if (state.lastReadChapter != null) ...[
          const SectionHead(title: 'Continue reading'),
          _buildCurrentlyReading(context, state),
          SizedBox(height: 32.h),
        ],
        SectionHead(
          title: 'In your library',
          action: '${state.series.length} series',
        ),
        _buildMangaGrid(context, state),
      ],
    );
  }

  Widget _buildOfflineBanner(MangaLibraryState state) {
    final seriesCount = state.series.length;
    final chapterCount = state.totalChapters;
    return AppCard(
      padding: EdgeInsets.all(24.w),
      child: Row(
        children: [
          Container(
            width: 72.w,
            height: 72.w,
            decoration: BoxDecoration(
              color: AppColors.mint.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.lock, color: AppColors.mint, size: 36.sp),
          ),
          SizedBox(width: 20.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Offline · $seriesCount series · $chapterCount chapters',
                  style: Style().latin(fontSize: 34.sp, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 4.h),
                Text(
                  'OCR pre-baked · tap any bubble instantly',
                  style: Style().latin(fontSize: 32.sp, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 32.sp, color: AppColors.text),
        ],
      ),
    );
  }

  Widget _buildCurrentlyReading(BuildContext context, MangaLibraryState state) {
    final chapter = state.lastReadChapter!;
    final series = state.lastReadSeries;
    final tint = series != null ? _tintFor(series.id) : AppColors.coral;
    final jpTitle = series?.altTitle ?? series?.title ?? '';
    final firstGlyph = jpTitle.isNotEmpty ? jpTitle[0] : '漫';

    return GestureDetector(
      onTap: () => context.router.push(MangaReaderRoute(chapterId: chapter.id)),
      child: AppCard(
        padding: EdgeInsets.zero,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 200.w,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [tint.withValues(alpha: 0.4), AppColors.drawPad],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30.w,
                      top: -20.h,
                      child: Text(
                        firstGlyph,
                        style: Style().jp(
                          fontSize: 160.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black.withValues(alpha: 0.25),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 16.h,
                      left: 16.w,
                      child: Text(
                        '第${chapter.chapterNumber}話',
                        style: Style().jp(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppPill(text: 'Chapter ${chapter.chapterNumber}', color: tint),
                          SizedBox(height: 12.h),
                          Text(
                            jpTitle.isNotEmpty ? jpTitle : (series?.title ?? ''),
                            style: Style().jp(fontSize: 40.sp, fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            '${chapter.pageCount} pages · tap to read',
                            style: Style().latin(fontSize: 32.sp, color: AppColors.textMuted),
                          ),
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 16.h),
                        height: 6.h,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceHi,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: 0,
                          child: Container(
                            decoration: BoxDecoration(
                              color: tint,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMangaGrid(BuildContext context, MangaLibraryState state) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 24.w,
        mainAxisSpacing: 24.h,
        childAspectRatio: 0.6,
      ),
      itemCount: state.series.length,
      itemBuilder: (_, index) {
        final s = state.series[index];
        final chapters = state.chaptersBySeries[s.id] ?? [];
        return _buildSeriesCard(context, s, chapters);
      },
    );
  }

  Widget _buildSeriesCard(
    BuildContext context,
    MangaSeries s,
    List<MangaChapter> chapters,
  ) {
    final tint = _tintFor(s.id);
    final jpTitle = s.altTitle ?? s.title;
    final enTitle = s.altTitle != null ? s.title : '';
    final firstGlyph = jpTitle.isNotEmpty ? jpTitle[0] : '漫';

    return GestureDetector(
      onTap: () {
        if (chapters.isNotEmpty) {
          context.router.push(MangaReaderRoute(chapterId: chapters.first.id));
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [tint.withValues(alpha: 0.2), AppColors.drawPad],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                children: [
                  Positioned(
                    right: -20.w,
                    top: -10.h,
                    child: Text(
                      firstGlyph,
                      style: Style().jp(
                        fontSize: 180.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.black.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12.w,
                    left: 12.w,
                    child: const AppPill(text: 'DL', color: AppColors.mint),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.black87, Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                      child: Text(
                        '${chapters.length} ch',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 32.sp,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            jpTitle,
            style: Style().jp(fontSize: 34.sp, fontWeight: FontWeight.w500),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (enTitle.isNotEmpty)
            Text(
              enTitle,
              style: Style().latin(fontSize: 32.sp, color: AppColors.textMuted),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 80.h),
      child: Column(
        children: [
          Icon(Icons.menu_book_outlined, size: 80.sp, color: AppColors.textMuted),
          SizedBox(height: 24.h),
          Text(
            'No manga yet',
            style: Style().latin(fontSize: 40.sp, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 12.h),
          Text(
            'Browse sources and download chapters\nto start reading',
            style: Style().latin(fontSize: 32.sp, color: AppColors.textMuted, height: 1.5),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 80.h),
      child: const Center(child: CircularProgressIndicator()),
    );
  }

  Widget _buildError(String message) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40.h),
      child: Text(
        message,
        style: Style().latin(fontSize: 30.sp, color: AppColors.coral),
      ),
    );
  }
}
