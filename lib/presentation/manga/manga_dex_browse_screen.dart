import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/manga/library/manga_browse_cubit.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_shared_widgets.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_browse_widgets.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_browse_series_card.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_chapter_list_item.dart';

// const _genres = ['JP only', 'N5–N4', 'Shounen', 'Slice of life', 'Romance'];

@RoutePage()
class MangaDexBrowseScreen extends StatefulWidget {
  const MangaDexBrowseScreen({super.key});

  @override
  State<MangaDexBrowseScreen> createState() => _MangaDexBrowseScreenState();
}

class _MangaDexBrowseScreenState extends State<MangaDexBrowseScreen> {
  late final MangaBrowseCubit _cubit;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _cubit = inject<MangaBrowseCubit>();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 400.h) {
      _cubit.loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          child: Column(
            children: [
              _buildAppBar(context),
              Expanded(
                child: BlocBuilder<MangaBrowseCubit, MangaBrowseState>(
                  builder: (context, state) {
                    return ListView(
                      controller: _scrollController,
                      padding: EdgeInsets.fromLTRB(40.w, 40.h, 40.w, 40.h),
                      children: [
                        MangaBrowseSearchBar(
                          onSearch: (q) => _cubit.searchManga(q),
                        ),
                        SizedBox(height: 16.h),
                        _buildReadableFilter(state),
                        SizedBox(height: 16.h),
                        if (state.isLoading && state.results.isEmpty)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(32.0),
                              child: CircularProgressIndicator(
                                color: AppColors.lavender,
                              ),
                            ),
                          ),
                        if (state.errorMessage != null)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                state.errorMessage!,
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),
                          ),
                        ...state.results
                            .where(
                              (s) =>
                                  !state.showReadableOnly ||
                                  (state.chapterCounts[s.id] ?? 1) > 0,
                            )
                            .map(
                              (series) => Column(
                                children: [
                                  MangaBrowseSeriesCard(
                                    series: series,
                                    onTap: () => _cubit.selectSeries(series),
                                    readableChapterCount:
                                        state.chapterCounts[series.id],
                                  ),
                                  if (state.selectedSeries?.id ==
                                      series.id) ...[
                                    SizedBox(height: 12.h),
                                    if (state.isLoading &&
                                        state.chapters.isEmpty)
                                      const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    else if (state.chapters.isEmpty)
                                      Center(
                                        child: Padding(
                                          padding: const EdgeInsets.all(20.0),
                                          child: Column(
                                            children: [
                                              const Icon(
                                                Icons.info_outline,
                                                color: AppColors.textDim,
                                              ),
                                              SizedBox(height: 8.h),
                                              Text(
                                                'Tidak ada chapter yang bisa dibaca.\nSemua chapter di-host di platform eksternal (Pixiv, Twitter, dll).',
                                                style: Style().latin(
                                                  fontSize: 32.sp,
                                                  color: AppColors.textDim,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                    else ...[
                                      SectionHead(
                                        title:
                                            'Chapters · ${state.chapters.length}',
                                        action: 'ja only',
                                      ),
                                      MangaDownloadAllCta(
                                        count: state.chapters.length,
                                      ),

                                      // CHAPTER LIST WITH PAGINATION (10 per page)
                                      ...state.chapters
                                          .skip(state.chapterPage * 10)
                                          .take(10)
                                          .map(
                                            (ch) => MangaChapterListItem(
                                              chapter: ch,
                                              series: series,
                                            ),
                                          ),

                                      // PAGINATION CONTROLS
                                      if (state.chapters.length > 10) ...[
                                        SizedBox(height: 16.h),
                                        _inlinePagination(context, state),
                                      ],
                                    ],
                                  ],
                                  SizedBox(height: 18.h),
                                ],
                              ),
                            ),
                        if (state.isLoading && state.results.isNotEmpty)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(
                                color: AppColors.lavender,
                              ),
                            ),
                          ),
                        const MangaBrowsePipelineFooter(),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inlinePagination(BuildContext context, MangaBrowseState state) {
    final totalPages = ((state.chapters.length - 1) / 10).floor() + 1;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surfaceHi),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _pageBtn(
            Icons.arrow_back_ios_new,
            state.chapterPage > 0,
            () => _cubit.setChapterPage(state.chapterPage - 1),
          ),
          Text(
            'CH. PAGE ${state.chapterPage + 1} / $totalPages',
            style: Style().latin(
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.blue,
              letterSpacing: 1,
            ),
          ),
          _pageBtn(
            Icons.arrow_forward_ios,
            (state.chapterPage + 1) * 10 < state.chapters.length,
            () => _cubit.setChapterPage(state.chapterPage + 1),
          ),
        ],
      ),
    );
  }

  Widget _pageBtn(IconData icon, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: active ? onTap : null,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: active
              ? AppColors.blue.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 32.sp,
          color: active
              ? AppColors.blue
              : AppColors.textMuted.withValues(alpha: 0.2),
        ),
      ),
    );
  }

  Widget _buildReadableFilter(MangaBrowseState state) {
    final checkedCount = state.chapterCounts.values.where((c) => c > 0).length;
    final totalChecked = state.chapterCounts.length;
    final allDone = totalChecked == state.results.length && totalChecked > 0;

    return Row(
      children: [
        GestureDetector(
          onTap: _cubit.toggleReadableOnly,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: state.showReadableOnly
                  ? AppColors.mint.withValues(alpha: 0.15)
                  : AppColors.surface,
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: state.showReadableOnly ? AppColors.mint : AppColors.line,
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  state.showReadableOnly
                      ? Icons.check_circle
                      : Icons.filter_list,
                  size: 28.sp,
                  color: state.showReadableOnly
                      ? AppColors.mint
                      : AppColors.textMuted,
                ),
                SizedBox(width: 8.w),
                Text(
                  'Bisa dibaca saja',
                  style: Style().latin(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w600,
                    color: state.showReadableOnly
                        ? AppColors.mint
                        : AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12.w),
        if (!allDone && totalChecked < state.results.length)
          Row(
            children: [
              SizedBox(
                width: 14.sp,
                height: 14.sp,
                child: const CircularProgressIndicator(
                  strokeWidth: 1.5,
                  color: AppColors.lavender,
                ),
              ),
              SizedBox(width: 6.w),
              Text(
                '$totalChecked/${state.results.length}',
                style: Style().latin(
                  fontSize: 32.sp,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          )
        else if (allDone)
          Text(
            '$checkedCount readable',
            style: Style().latin(
              fontSize: 32.sp,
              color: AppColors.mint,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(50.w, 70.h, 50.w, 16.h),
      child: Row(
        children: [
          if (context.router.canPop()) ...[
            AppIconButton(
              icon: Icons.arrow_back,
              size: AppSetting.setWidth(42),
              onTap: () => context.router.back(),
            ),
            SizedBox(width: 25.w),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SOURCE · MANGADEX',
                  style: Style().latin(
                    fontSize: 32.sp,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      'Browse',
                      style: Style().latin(
                        fontSize: 44.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.mint,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'API · 200 OK',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 32.sp,
                        color: AppColors.mint,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
