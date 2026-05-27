import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/podcast/download_job.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_progress_widgets.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class DownloadJobCard extends StatelessWidget {
  final DownloadJob job;

  const DownloadJobCard({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 150.w,
                  height: 150.h,
                  decoration: BoxDecoration(
                    color: AppColors.lavender.withValues(
                      alpha: 0.15,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    job.episodeTitle[0],
                    style: Style().jp(
                      fontSize: 42.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.lavender,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.episodeTitle,
                        style: Style().jp(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.auto_awesome_rounded,
                            size: 32.sp,
                            color: AppColors.textDim,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              job.status.name.toUpperCase(),
                              style: Style().latin(
                                fontSize: 20.sp,
                                color: AppColors.lavender,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            AppProgressBar(
              progress: job.progress,
              color: job.status == DownloadStatus.failed ? AppColors.coral : AppColors.lavender,
              height: 4,
            ),
            if (job.status == DownloadStatus.failed && job.errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  job.errorMessage!,
                  style: Style().latin(
                    fontSize: 18.sp,
                    color: AppColors.coral,
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
