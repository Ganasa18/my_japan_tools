import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/presentation/video_learning/models/local_video_file.dart';
import 'package:my_japan_tools/presentation/video_learning/models/youtube_video_item.dart';

// ─── Shared tiny widgets ────────────────────────────────────────────────────

class VideoPill extends StatelessWidget {
  final String text;
  final Color color;
  final IconData? icon;

  const VideoPill({
    super.key,
    required this.text,
    required this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 11, color: color),
            SizedBox(width: 4.w),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: 26.sp,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class VideoIconButton extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final VoidCallback? onTap;

  const VideoIconButton({
    super.key,
    required this.icon,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColors.line),
        ),
        child: Icon(icon, color: color ?? AppColors.text, size: 20),
      ),
    );
  }
}

// ─── LocalVideoCard ──────────────────────────────────────────────────────────

class LocalVideoCard extends StatelessWidget {
  final LocalVideoFile video;
  final bool isCached;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const LocalVideoCard({
    super.key,
    required this.video,
    required this.isCached,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColors.line),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Thumbnail placeholder
            const ClipRRect(
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(15),
              ),
              child: _VideoThumbnailPlaceholder(),
            ),
            // Info
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      video.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                        height: 1.3,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        VideoPill(
                          text: video.extension,
                          color: AppColors.lavender,
                        ),
                        SizedBox(width: 6.w),
                        VideoPill(
                          text: video.sizeLabel,
                          color: AppColors.textDim,
                        ),
                        if (isCached) ...[
                          SizedBox(width: 6.w),
                          VideoPill(
                            text: 'CACHED',
                            color: AppColors.mint,
                            icon: Icons.bolt_rounded,
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        const Icon(
                          Icons.play_circle_rounded,
                          size: 14,
                          color: AppColors.mint,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'Tap to open',
                          style: TextStyle(
                            fontSize: 24.sp,
                            color: AppColors.mint,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Delete button
            GestureDetector(
              onTap: onDelete,
              child: Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: const Icon(
                  Icons.close_rounded,
                  size: 18,
                  color: AppColors.textDim,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoThumbnailPlaceholder extends StatelessWidget {
  const _VideoThumbnailPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 109.w,
      height: 72.h,
      color: AppColors.drawPad,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.movie_creation_outlined,
            size: 28,
            color: AppColors.lavender.withValues(alpha: 0.5),
          ),
          Positioned(
            bottom: 6,
            right: 6,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                size: 12,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── YoutubeVideoCard ────────────────────────────────────────────────────────

class YoutubeVideoCard extends StatelessWidget {
  final YoutubeVideoItem video;
  final bool isCached;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const YoutubeVideoCard({
    super.key,
    required this.video,
    required this.isCached,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColors.line),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(5)),
              child: _YoutubeThumbnail(url: video.thumbnailUrl),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      video.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 27.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                        height: 1.3,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        if (video.durationLabel.isNotEmpty)
                          VideoPill(
                            text: video.durationLabel,
                            color: AppColors.lavender,
                            icon: Icons.schedule_rounded,
                          ),
                        if (video.durationLabel.isNotEmpty) SizedBox(width: 6.w),
                        if (video.sizeLabel.isNotEmpty)
                          VideoPill(
                            text: video.sizeLabel,
                            color: AppColors.textDim,
                          ),
                        if (isCached) ...[
                          SizedBox(width: 6.w),
                          VideoPill(
                            text: 'CACHED',
                            color: AppColors.mint,
                            icon: Icons.bolt_rounded,
                          ),
                        ],
                        SizedBox(width: 6.w),
                        const VideoPill(
                          text: '360p',
                          color: AppColors.mint,
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        const Icon(Icons.play_circle_rounded,
                            size: 14, color: AppColors.mint),
                        SizedBox(width: 4.w),
                        Text(
                          'Watch offline',
                          style: TextStyle(
                            fontSize: 24.sp,
                            color: AppColors.mint,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: onDelete,
              child: Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: const Icon(Icons.close_rounded,
                    size: 18, color: AppColors.textDim),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _YoutubeThumbnail extends StatelessWidget {
  final String? url;
  const _YoutubeThumbnail({this.url});

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.isEmpty) return _placeholder();
    return CachedNetworkImage(
      imageUrl: url!,
      width: 109.w,
      height: 72.h,
      fit: BoxFit.cover,
      placeholder: (_, __) => _placeholder(),
      errorWidget: (_, __, ___) => _placeholder(),
    );
  }

  Widget _placeholder() => Container(
        width: 109.w,
        height: 72.h,
        color: AppColors.drawPad,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.smart_display_rounded,
                size: 28, color: AppColors.lavender.withValues(alpha: 0.5)),
            Positioned(
              bottom: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Icon(Icons.play_arrow_rounded,
                    size: 12, color: Colors.white),
              ),
            ),
          ],
        ),
      );
}
