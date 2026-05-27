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

enum _StepStatus { pending, active, completed }

class EpisodeDetailPipelineCard extends StatelessWidget {
  final PodcastEpisode episode;

  const EpisodeDetailPipelineCard({super.key, required this.episode});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DownloadCubit, DownloadState>(
      builder: (context, state) {
        final job = state.activeJobs[episode.id];
        final done = episode.isDownloaded && episode.hasTranscript;
        return AppCard(
          padding: EdgeInsets.all(50.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.auto_awesome_rounded, size: 36.sp, color: AppColors.lavender),
                  SizedBox(width: 16.w),
                  Text(
                    'PIPELINE - 3 STEPS',
                    style: Style().latin(fontSize: 32.sp, fontWeight: FontWeight.w900, color: AppColors.lavender, letterSpacing: 1.0),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              _buildStep(1, 'Extract audio from YouTube (.m4a)', '4.8 MB', _status(job, DownloadStatus.extracting, done)),
              _buildDivider(),
              _buildStep(2, 'Transcribe via Whisper Large-v3', 'Groq API', _status(job, DownloadStatus.transcribing, done)),
              _buildDivider(),
              _buildStep(3, 'Align furigana + word timestamps', '~120 KB', _status(job, DownloadStatus.aligning, done)),
            ],
          ),
        );
      },
    );
  }

  _StepStatus _status(DownloadJob? job, DownloadStatus step, bool done) {
    if (done) return _StepStatus.completed;
    if (job == null) return _StepStatus.pending;
    final cur = DownloadStatus.values.indexOf(job.status);
    final tgt = DownloadStatus.values.indexOf(step);
    if (cur > tgt) return _StepStatus.completed;
    if (cur == tgt) return _StepStatus.active;
    return _StepStatus.pending;
  }

  Widget _buildStep(int num, String label, String sub, _StepStatus status) {
    Widget leading;
    if (status == _StepStatus.active) {
      leading = SizedBox(
        width: 52.sp,
        height: 52.sp,
        child: const CircularProgressIndicator(strokeWidth: 2, color: AppColors.lavender),
      );
    } else if (status == _StepStatus.completed) {
      leading = Container(
        width: 52.sp,
        height: 52.sp,
        decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
        child: Icon(Icons.check, color: AppColors.bg, size: 32.sp),
      );
    } else {
      leading = Container(
        width: 52.sp,
        height: 52.sp,
        decoration: BoxDecoration(color: AppColors.lavender.withValues(alpha: 0.15), shape: BoxShape.circle),
        child: Center(
          child: Text(num.toString(), style: Style().latin(fontSize: 32.sp, fontWeight: FontWeight.bold, color: AppColors.lavender)),
        ),
      );
    }
    return Row(
      children: [
        leading,
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Style().latin(fontSize: 36.sp, fontWeight: FontWeight.bold)),
              Text(sub, style: Style().latin(fontSize: 32.sp, color: AppColors.textDim)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() => Padding(
    padding: EdgeInsets.only(left: 24.w, top: 10.h, bottom: 4.h),
    child: Container(width: 2, height: 10.h, color: AppColors.line),
  );
}
