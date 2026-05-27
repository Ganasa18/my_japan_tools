// ignore_for_file: avoid_print

import 'dart:io';
import 'package:auto_route/auto_route.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/domain/models/manga/manga_chapter.dart';
import 'package:my_japan_tools/domain/models/manga/manga_series.dart';
import 'package:my_japan_tools/domain/repositories/manga/manga_repository.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class MangaChapterListItem extends StatefulWidget {
  final MangaChapter chapter;
  final MangaSeries? series;

  const MangaChapterListItem({super.key, required this.chapter, this.series});

  @override
  State<MangaChapterListItem> createState() => _MangaChapterListItemState();
}

class _MangaChapterListItemState extends State<MangaChapterListItem> {
  bool _isDownloaded = false;
  bool _isDownloading = false;
  double _progress = 0;

  @override
  void initState() {
    super.initState();
    _checkLocalCache();
  }

  Future<void> _checkLocalCache() async {
    final dir = await getApplicationDocumentsDirectory();
    final chapterDir = Directory(p.join(dir.path, 'manga', widget.chapter.id));
    if (await chapterDir.exists()) {
      final files = chapterDir.listSync().whereType<File>().toList();
      if (files.isNotEmpty && mounted) {
        setState(() => _isDownloaded = true);
      }
    }
  }

  Future<void> _download() async {
    setState(() {
      _isDownloading = true;
      _progress = 0;
    });
    try {
      final repo = inject<MangaRepository>();
      print(
        'DEBUG: Starting download for chapter ${widget.chapter.chapterNumber} of series ${widget.series?.title}',
      );

      // Persist metadata early so the library screen can show the series immediately
      if (widget.series != null) {
        print('DEBUG: Saving series ${widget.series!.title} metadata locally');
        await repo.saveSeriesLocally(widget.series!);
      }

      final localPath = await repo.downloadChapter(
        widget.chapter.id,
        onProgress: (p) => setState(() => _progress = p),
      );
      print('DEBUG: Download completed, localPath: $localPath');

      await repo.saveChapterLocally(
        chapter: widget.chapter,
        mangaId: widget.series?.id ?? widget.chapter.mangaId,
        localPath: localPath,
      );
      print('DEBUG: Chapter metadata saved locally');

      if (mounted) {
        setState(() {
          _isDownloading = false;
          _isDownloaded = true;
        });
        context.router.maybePop(true);
      }
    } catch (e, stack) {
      print('ERROR: Download failed: $e');
      print('STACK: $stack');
      if (mounted) setState(() => _isDownloading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: AppCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      print(
                        'DEBUG: Opening reader for chapter ${widget.chapter.id}',
                      );
                      context.router.push(
                        MangaReaderRoute(chapterId: widget.chapter.id),
                      );
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      children: [
                        _buildIcon(),
                        SizedBox(width: 20.w),
                        Expanded(child: _buildMeta()),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                _buildTrailing(context),
              ],
            ),

            if (_isDownloading) ...[
              SizedBox(height: 8.h),
              LinearProgressIndicator(
                value: _progress,
                backgroundColor: AppColors.surfaceHi,
                color: AppColors.lavender,
                minHeight: 4,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: _isDownloaded
            ? AppColors.mint.withValues(alpha: 0.12)
            : _isDownloading
            ? AppColors.lavender.withValues(alpha: 0.12)
            : AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          widget.chapter.chapterNumber,
          style: Style().latin(
            fontSize: 32.sp,
            fontWeight: FontWeight.w700,
            color: _isDownloaded
                ? AppColors.mint
                : _isDownloading
                ? AppColors.lavender
                : AppColors.textMuted,
          ),
        ),
      ),
    );
  }

  Widget _buildMeta() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.chapter.title ?? 'No Title',
          style: Style().jp(fontSize: 36.sp, fontWeight: FontWeight.w500),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 3.h),
        Row(
          children: [
            Text(
              '${widget.chapter.pageCount}p',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 32.sp,
                color: AppColors.textDim,
              ),
            ),
            if (widget.chapter.publishAt != null)
              Text(
                ' · ${widget.chapter.publishAt!.day}/${widget.chapter.publishAt!.month}',
                style: Style().latin(
                  fontSize: 32.sp,
                  color: AppColors.textMuted,
                ),
              ),
            if (_isDownloading)
              Text(
                _progress < 0.5
                    ? ' · DL ${(_progress * 200).toInt()}%'
                    : ' · OCR ${((_progress - 0.5) * 200).toInt()}%',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 32.sp,
                  color: AppColors.lavender,
                  fontWeight: FontWeight.w700,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildTrailing(BuildContext context) {
    if (_isDownloaded) {
      return GestureDetector(
        onTap: () => context.router.maybePop(true),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppPill(
              text: 'Library',
              color: AppColors.mint,
              icon: Icons.bookmark,
              iconSize: AppSetting.setFontSize(28),
            ),
            SizedBox(width: 6.w),
            const Icon(Icons.play_arrow, color: AppColors.mint, size: 18),
          ],
        ),
      );
    }
    if (_isDownloading) {
      return AppIconButton(
        icon: Icons.pause,
        color: AppColors.lavender,
        size: AppSetting.setWidth(28),
        onTap: () {},
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIconButton(
          icon: Icons.download_outlined,
          color: AppColors.textMuted,
          size: AppSetting.setWidth(32),
          onTap: _download,
        ),
        SizedBox(width: 4.w),
        const Icon(Icons.arrow_forward_ios, color: AppColors.text, size: 14),
      ],
    );
  }
}
