import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_channel.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:auto_route/auto_route.dart';
import 'package:my_japan_tools/routing/route.gr.dart';

class PodcastChannelCard extends StatelessWidget {
  final PodcastChannel channel;
  final double width;

  const PodcastChannelCard({
    super.key,
    required this.channel,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.router.push(PodcastChannelDetailRoute(channel: channel)),
      child: AppCard(
        width: width,
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200.h,
              width: double.infinity,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.drawPad),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: channel.thumbnailUrl != null
                    ? CachedNetworkImage(
                        imageUrl: channel.thumbnailUrl!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Center(
                          child: Text(channel.name[0],
                              style: Style().jp(
                                  fontSize: 64.sp,
                                  color: Colors.white24,
                                  fontWeight: FontWeight.bold)),
                        ),
                        errorWidget: (context, url, error) => Center(
                          child: Text(channel.name[0],
                              style: Style().jp(
                                  fontSize: 64.sp,
                                  color: Colors.white24,
                                  fontWeight: FontWeight.bold)),
                        ),
                      )
                    : Center(
                        child: Text(channel.name[0],
                            style: Style().jp(
                                fontSize: 64.sp,
                                color: Colors.white24,
                                fontWeight: FontWeight.bold)),
                      ),
              ),
            ),
            const SizedBox(height: 10),
            Text(channel.name,
                style: Style().jp(fontSize: 32.sp, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
            Text(channel.tags.take(2).join(' · '),
                style: Style().latin(fontSize: 24.sp, color: AppColors.textDim)),
          ],
        ),
      ),
    );
  }
}
