import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/download_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/download_state.dart';
import 'package:my_japan_tools/domain/models/podcast/download_job.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class EpisodePipelineCard extends StatelessWidget {
  final PodcastEpisode episode;

  const EpisodePipelineCard({super.key, required this.episode});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DownloadCubit, DownloadState>(
      builder: (context, state) {
        final job = state.activeJobs[episode.id];
        final isDownloaded = episode.isDownloaded;
        return AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildStep(1, 'Extract audio (.m4a)', job, DownloadStatus.extracting, isDownloaded),
              const Divider(color: AppColors.line, height: 1),
              _buildStep(2, 'Whisper Transcription', job, DownloadStatus.transcribing, isDownloaded),
              const Divider(color: AppColors.line, height: 1),
              _buildStep(3, 'Furigana Alignment', job, DownloadStatus.aligning, isDownloaded),
            ],
          ),
        );
      },
    );
  }

  String _statusText(DownloadJob? job, DownloadStatus step, bool done) {
    if (done) return 'Completed';
    if (job == null) return 'Pending';
    if (job.status == DownloadStatus.failed) return 'Failed';
    final cur = DownloadStatus.values.indexOf(job.status);
    final tgt = DownloadStatus.values.indexOf(step);
    if (cur == tgt) return 'Processing...';
    if (cur > tgt) return 'Completed';
    return 'Pending';
  }

  Color _statusColor(DownloadJob? job, DownloadStatus step, bool done) {
    if (done) return AppColors.mint;
    if (job == null) return AppColors.textDim;
    if (job.status == DownloadStatus.failed) return AppColors.coral;
    final cur = DownloadStatus.values.indexOf(job.status);
    final tgt = DownloadStatus.values.indexOf(step);
    if (cur == tgt) return AppColors.lavender;
    if (cur > tgt) return AppColors.mint;
    return AppColors.textDim;
  }

  Widget _buildStep(int num, String label, DownloadJob? job, DownloadStatus step, bool done) {
    final color = _statusColor(job, step, done);
    final sub = _statusText(job, step, done);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        children: [
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(
              num.toString(),
              style: Style().latin(fontSize: 28.sp, fontWeight: FontWeight.w900, color: color),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Style().latin(fontSize: 28.sp, fontWeight: FontWeight.w600)),
                Text(sub, style: Style().latin(fontSize: 24.sp, color: color, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
