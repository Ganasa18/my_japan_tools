import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/video_learning/models/youtube_video_item.dart';
import 'package:my_japan_tools/presentation/video_learning/widgets/video_library_widgets.dart';
import 'package:my_japan_tools/theme/app_colors.dart';

class YoutubeLibraryTab extends StatelessWidget {
  final List<YoutubeVideoItem> videos;
  final Set<String> processedPaths;
  final VoidCallback onAdd;
  final void Function(YoutubeVideoItem) onPlay;
  final void Function(YoutubeVideoItem) onDelete;

  const YoutubeLibraryTab({
    super.key,
    required this.videos,
    required this.processedPaths,
    required this.onAdd,
    required this.onPlay,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(80.w, 20.h, 80.w, 0),
          sliver: SliverToBoxAdapter(child: _buildAddCard()),
        ),
        if (videos.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _buildEmptyState(),
          )
        else ...[
          SliverPadding(
            padding: EdgeInsets.fromLTRB(80.w, 28.h, 80.w, 0),
            sliver: SliverToBoxAdapter(
              child: _buildSectionHeader(
                'Downloaded',
                '${videos.length} video${videos.length != 1 ? 's' : ''}',
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(80.w, 14.h, 80.w, 120.h),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final video = videos[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 14.h),
                    child: FadeInUp(
                      delay: Duration(milliseconds: 60 * index),
                      child: YoutubeVideoCard(
                        video: video,
                        isCached: processedPaths.contains(video.localPath),
                        onTap: () => onPlay(video),
                        onDelete: () => onDelete(video),
                      ),
                    ),
                  );
                },
                childCount: videos.length,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildAddCard() {
    return GestureDetector(
      onTap: onAdd,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.red.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Container(
              width: 104.w,
              height: 104.w,
              decoration: BoxDecoration(
                color: Colors.red.shade700,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.smart_display_rounded,
                color: Colors.white,
                size: 52.sp,
              ),
            ),
            SizedBox(width: 24.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Download from YouTube',
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Paste a YouTube URL to download for offline viewing',
                    style: TextStyle(
                      fontSize: 28.sp,
                      color: AppColors.textDim,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded,
                size: 16, color: AppColors.textDim),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
              fontSize: 32.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.text),
        ),
        Text(
          subtitle,
          style: TextStyle(
              fontSize: 32.sp,
              color: AppColors.textDim,
              fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: FadeIn(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.smart_display_rounded,
                    size: 36, color: Colors.red),
              ),
              SizedBox(height: 20.h),
              Text(
                'No downloads yet',
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Tap "Add from YouTube" to download a video for offline watching.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28.sp,
                  color: AppColors.textDim,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 28.h),
              GestureDetector(
                onTap: onAdd,
                child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: 24.w, vertical: 13.h),
                  decoration: BoxDecoration(
                    color: Colors.red.shade700,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.add_rounded,
                          color: Colors.white, size: 20),
                      SizedBox(width: 8.w),
                      Text(
                        'Add from YouTube',
                        style: TextStyle(
                          fontSize: 28.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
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
}
