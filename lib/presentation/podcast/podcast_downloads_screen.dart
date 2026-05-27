import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/podcast/podcast_library_screen.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/section_head.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_offline_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_offline_state.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/storage_stat_card.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/download_job_card.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/offline_episode_manage_tile.dart';

@RoutePage()
class PodcastDownloadsScreen extends StatelessWidget {
  const PodcastDownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => inject<PodcastOfflineCubit>(),
      child: BlocBuilder<PodcastOfflineCubit, PodcastOfflineState>(
        builder: (context, state) {
          final totalSizeMB = (state.totalSizeBytes / (1024 * 1024))
              .toStringAsFixed(1);
          final limitMB = (state.storageLimitBytes / (1024 * 1024))
              .toStringAsFixed(0);
          final storageProgress =
              (state.totalSizeBytes / state.storageLimitBytes).clamp(0.0, 1.0);

          return Scaffold(
            backgroundColor: AppColors.bg,
            body: SafeArea(
              child: Column(
                children: [
                  _buildHeader(context, totalSizeMB),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        StorageStatCard(
                          totalSizeMB: totalSizeMB,
                          limitMB: limitMB,
                          storageProgress: storageProgress,
                          episodeCount: state.downloadedEpisodes.length,
                          totalTime: _formatTotalTime(state.downloadedEpisodes),
                        ),
                        if (state.activeJobs.isNotEmpty) ...[
                          SectionHead(
                            title: 'Downloading',
                            action:
                                '${state.activeJobs.length} job${state.activeJobs.length > 1 ? 's' : ''}',
                          ),
                          ...state.activeJobs.map(
                            (d) => DownloadJobCard(job: d),
                          ),
                        ],
                        SectionHead(
                          title: 'Available offline',
                          action:
                              '${state.downloadedEpisodes.length} episode${state.downloadedEpisodes.length > 1 ? 's' : ''}',
                        ),
                        ...state.downloadedEpisodes.map(
                          (ep) => OfflineEpisodeManageTile(
                            episode: ep,
                            activeJob: state.activeJobs
                                .where((j) => j.episodeId == ep.id)
                                .firstOrNull,
                            onDelete: () => context
                                .read<PodcastOfflineCubit>()
                                .deleteEpisode(ep.id),
                            onTranscribe: () => context
                                .read<PodcastOfflineCubit>()
                                .transcribeEpisode(ep),
                            onRegenerateFurigana: () => context
                                .read<PodcastOfflineCubit>()
                                .regenerateFurigana(ep),
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String totalSizeMB) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          AppIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onTap: () => context.router.push(const PodcastLibraryRoute()),
            size: 52.sp,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LISTEN ANYWHERE',
                  style: Style().latin(
                    fontSize: 32.sp,
                    color: AppColors.textDim,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.0,
                  ),
                ),
                Text(
                  'Offline episodes',
                  style: Style().latin(
                    fontSize: 42.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          AppIconButton(
            icon: Icons.add_link_rounded,
            onTap: () => _showAddUrlDialog(context),
            size: 52.sp,
          ),
          const SizedBox(width: 12),
          AppPill(
            text: '$totalSizeMB MB',
            color: AppColors.mint,
            icon: Icons.download_done_rounded,
            fontSize: 32.sp,
          ),
        ],
      ),
    );
  }

  void _showAddUrlDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.drawPad,
        title: Text('Add YouTube URL', style: Style().jp(fontSize: 36.sp)),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'https://youtube.com/watch?v=...',
            hintStyle: Style().latin(color: AppColors.textDim),
          ),
          style: Style().latin(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              'Cancel',
              style: Style().latin(color: AppColors.textDim),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.coral),
            onPressed: () {
              final url = controller.text.trim();
              if (url.isNotEmpty) {
                context.read<PodcastOfflineCubit>().startDownloadFromUrl(url);
                Navigator.pop(dialogContext);
              }
            },
            child: Text('Download', style: Style().latin(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  String _formatTotalTime(List<PodcastEpisode> episodes) {
    final totalSeconds = episodes.fold(
      0,
      (sum, ep) => sum + ep.durationSeconds,
    );
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }
}
