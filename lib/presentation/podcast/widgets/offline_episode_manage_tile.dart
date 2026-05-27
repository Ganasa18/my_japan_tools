import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/podcast/download_job.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/presentation/widgets/app_progress_widgets.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class OfflineEpisodeManageTile extends StatelessWidget {
  final PodcastEpisode episode;
  final DownloadJob? activeJob;
  final VoidCallback onDelete;
  final VoidCallback onTranscribe;
  final VoidCallback? onRegenerateFurigana;

  const OfflineEpisodeManageTile({
    super.key,
    required this.episode,
    required this.onDelete,
    required this.onTranscribe,
    this.activeJob,
    this.onRegenerateFurigana,
  });

  @override
  Widget build(BuildContext context) {
    final isTranscribing = activeJob != null &&
        (activeJob!.status == DownloadStatus.transcribing ||
            activeJob!.status == DownloadStatus.aligning);
    final hasFailed = activeJob?.status == DownloadStatus.failed;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => context.router.push(PodcastEpisodeDetailRoute(episode: episode)),
              child: Row(
                children: [
                  Container(
                    width: 150.w,
                    height: 150.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        colors: [
                          AppColors.mint.withValues(alpha: 0.4),
                          AppColors.drawPad,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          right: -5,
                          top: -5,
                          child: Text(
                            episode.title[0],
                            style: Style().jp(
                              fontSize: 48.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black26,
                            ),
                          ),
                        ),
                        Container(
                          width: 80.w,
                          height: 80.h,
                          decoration: const BoxDecoration(
                            color: Colors.black45,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 42.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          episode.title,
                          style: Style().jp(
                            fontSize: 34.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          episode.description ?? '',
                          style: Style().latin(
                            fontSize: 32.sp,
                            color: AppColors.textDim,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            if (episode.jlptLevel != null) ...[
                              AppPill(
                                text: episode.jlptLevel!,
                                color: AppColors.mint,
                                fontSize: 32.sp,
                              ),
                              const SizedBox(width: 8),
                            ],
                            if (episode.hasTranscript)
                              AppPill(
                                text: 'Shadowing',
                                color: AppColors.coral,
                                icon: Icons.mic_rounded,
                                fontSize: 32.sp,
                              )
                            else
                              Text(
                                _formatDuration(episode.durationSeconds),
                                style: Style().latin(
                                  fontSize: 32.sp,
                                  color: AppColors.textDim,
                                  fontFamily: 'monospace',
                                ),
                              ),
                          ],
                        ),
                        if (episode.playedPercent > 0 && episode.playedPercent < 100)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: AppProgressBar(
                              progress: episode.playedPercent / 100,
                              color: AppColors.mint,
                              height: 2,
                            ),
                          ),
                      ],
                    ),
                  ),
                  AppIconButton(
                    icon: Icons.delete_outline_rounded,
                    color: AppColors.coral,
                    size: 52.sp,
                    onTap: onDelete,
                  ),
                ],
              ),
            ),
            if (isTranscribing) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  const SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.lavender),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    activeJob!.status == DownloadStatus.aligning
                        ? 'Adding furigana...'
                        : 'Transcribing...',
                    style: Style().latin(fontSize: 32.sp, color: AppColors.lavender),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              AppProgressBar(progress: activeJob!.progress, color: AppColors.lavender, height: 3),
            ] else if (hasFailed) ...[
              const SizedBox(height: 8),
              Text(
                activeJob!.errorMessage ?? 'Transcription failed',
                style: Style().latin(fontSize: 32.sp, color: AppColors.coral),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              GestureDetector(
                onTap: onTranscribe,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.coral),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Retry transcription',
                    style: Style().latin(fontSize: 32.sp, color: AppColors.coral, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ] else if (!episode.hasTranscript) ...[
              const SizedBox(height: 8),
              GestureDetector(
                onTap: onTranscribe,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.lavender.withValues(alpha: 0.1),
                    border: Border.all(color: AppColors.lavender.withValues(alpha: 0.4)),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_awesome_rounded, size: 28.sp, color: AppColors.lavender),
                      const SizedBox(width: 6),
                      Text(
                        'Transcribe for shadowing',
                        style: Style().latin(fontSize: 32.sp, color: AppColors.lavender, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ] else if (episode.hasTranscript && onRegenerateFurigana != null) ...[
              const SizedBox(height: 8),
              GestureDetector(
                onTap: onRegenerateFurigana,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.mint.withValues(alpha: 0.08),
                    border: Border.all(color: AppColors.mint.withValues(alpha: 0.3)),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.translate_rounded, size: 28.sp, color: AppColors.mint),
                      const SizedBox(width: 6),
                      Text(
                        'Refresh furigana',
                        style: Style().latin(fontSize: 32.sp, color: AppColors.mint, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDuration(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }
}
