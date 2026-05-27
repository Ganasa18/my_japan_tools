import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:auto_route/auto_route.dart';
import 'package:my_japan_tools/routing/route.gr.dart';

class PodcastEpisodeTile extends StatelessWidget {
  final PodcastEpisode episode;
  final bool isOffline;

  const PodcastEpisodeTile({
    super.key,
    required this.episode,
    this.isOffline = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () {
          if (episode.isDownloaded) {
            context.router.push(PodcastEpisodeDetailRoute(episode: episode));
          } else {
            context.router.push(PodcastDetailRoute(episode: episode));
          }
        },
        child: AppCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 140.w,
                height: 140.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColors.lavender.withValues(alpha: 0.2)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: episode.thumbnailUrl != null
                      ? CachedNetworkImage(
                          imageUrl: episode.thumbnailUrl!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const Icon(
                              Icons.play_arrow_rounded,
                              color: AppColors.lavender,
                              size: 32),
                          errorWidget: (context, url, error) => const Icon(
                              Icons.play_arrow_rounded,
                              color: AppColors.lavender,
                              size: 32),
                        )
                      : const Icon(Icons.play_arrow_rounded,
                          color: AppColors.lavender, size: 32),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(episode.title,
                        style: Style().jp(fontSize: 30.sp, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    Text('${(episode.durationSeconds / 60).floor()} min',
                        style: Style().latin(fontSize: 24.sp, color: AppColors.textDim),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              if (isOffline)
                Icon(Icons.check_circle, color: AppColors.coral, size: 32.sp),
            ],
          ),
        ),
      ),
    );
  }
}
