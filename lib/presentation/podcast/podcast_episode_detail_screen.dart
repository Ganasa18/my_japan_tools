import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/download_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/download_state.dart';
import 'package:my_japan_tools/domain/models/podcast/download_job.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/domain/models/podcast/sentence_segment.dart';
import 'package:my_japan_tools/domain/repositories/podcast/podcast_repository.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/episode_detail_pipeline_card.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/episode_transcript_preview.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/core/services/connectivity_service.dart';

@RoutePage()
class PodcastEpisodeDetailScreen extends StatefulWidget {
  final PodcastEpisode episode;

  const PodcastEpisodeDetailScreen({super.key, required this.episode});

  @override
  State<PodcastEpisodeDetailScreen> createState() =>
      _PodcastEpisodeDetailScreenState();
}

class _PodcastEpisodeDetailScreenState
    extends State<PodcastEpisodeDetailScreen> {
  PodcastEpisode? _freshEpisode;
  PodcastEpisode get _episode => _freshEpisode ?? widget.episode;
  List<SentenceSegment> _segments = [];
  String _quality = '128';

  @override
  void initState() {
    super.initState();
    _loadFreshEpisode();
  }

  Future<void> _loadFreshEpisode() async {
    final repo = inject<PodcastRepository>();
    final fresh = await repo.getEpisodeById(widget.episode.id);
    if (fresh != null && mounted) {
      setState(() => _freshEpisode = fresh);
      if (fresh.hasTranscript) {
        final segs = await repo.getSegments(fresh.id);
        if (mounted) setState(() => _segments = segs);
      }
    }
  }

  Future<void> _refreshAfterDownload() async {
    final repo = inject<PodcastRepository>();
    final latest = await repo.getEpisodeById(_episode.id);
    if (latest == null || !mounted) return;
    List<SentenceSegment> segs = [];
    if (latest.hasTranscript) {
      segs = await repo.getSegments(latest.id);
    }
    if (mounted) {
      setState(() {
        _freshEpisode = latest;
        _segments = segs;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DownloadCubit, DownloadState>(
      listener: (context, state) async {
        final job = state.activeJobs[_episode.id];
        if (job?.status == DownloadStatus.completed) {
          await _refreshAfterDownload();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(50.w, 0, 50.w, 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 14),
                      _buildHeroArtwork(),
                      const SizedBox(height: 14),
                      Text(
                        _episode.description ??
                            'A Japanese podcast episode perfectly curated for shadowing practice.',
                        style: Style().latin(
                          fontSize: 32.sp,
                          color: AppColors.textMuted,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildSectionHead('Get offline', null),
                      EpisodeDetailPipelineCard(episode: _episode),
                      // const SizedBox(height: 24),
                      // _buildSectionHead('Audio quality', 'Per minute storage'),
                      // _buildQualityPicker(),
                      if (_segments.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        _buildSectionHead('Transcript', null),
                        EpisodeTranscriptPreview(segments: _segments),
                      ],
                      const SizedBox(height: 24),
                      _buildBottomActions(),
                      const SizedBox(height: 24),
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

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 8.h),
      child: Row(
        children: [
          AppIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            size: 40.sp,
            onTap: () => context.router.pop(),
          ),
          SizedBox(width: 25.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'EPISODE',
                  style: Style().latin(
                    fontSize: 32.sp,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                Text(
                  _episode.title,
                  style: Style().jp(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroArtwork() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          color: AppColors.surface,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.drawPad, AppColors.surface],
          ),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            Positioned(
              right: -30.w,
              top: -30.h,
              child: Opacity(
                opacity: 0.1,
                child: Text(
                  '桜',
                  style: Style().jp(
                    fontSize: 250.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 16.h,
              left: 16.w,
              child: Row(
                children: [
                  if (_episode.jlptLevel != null)
                    _pill(
                      _episode.jlptLevel ?? '',
                      AppColors.coral,
                      filled: true,
                    ),
                  SizedBox(width: 8.w),
                  _pill(
                    '${(_episode.durationSeconds / 60).floor()}:${(_episode.durationSeconds % 60).toString().padLeft(2, '0')}',
                    Colors.black54,
                    textColor: Colors.white,
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 24.h,
              left: 20.w,
              right: 20.w,
              child: Text(
                _episode.title,
                style: Style().jp(
                  fontSize: 52.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pill(
    String text,
    Color color, {
    bool filled = false,
    Color? textColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: filled ? color : color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: Style().latin(
          fontSize: 32.sp,
          fontWeight: FontWeight.bold,
          color: textColor ?? (filled ? AppColors.bg : color),
        ),
      ),
    );
  }

  Widget _buildSectionHead(String title, String? action) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h, top: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Style().latin(fontSize: 42.sp, fontWeight: FontWeight.bold),
          ),
          if (action != null)
            Text(
              action,
              style: Style().latin(
                fontSize: 32.sp,
                color: AppColors.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return BlocBuilder<DownloadCubit, DownloadState>(
      builder: (context, state) {
        final job = state.activeJobs[_episode.id];
        final isDownloaded = _episode.isDownloaded && _episode.hasTranscript;
        return GestureDetector(
          onTap: (job != null && job.status != DownloadStatus.failed)
              ? null
              : () {
                  if (isDownloaded) {
                    context.router.push(
                      ShadowingPlayerRoute(episode: _episode),
                    );
                  } else if (inject<ConnectivityService>().isOnline) {
                    context.read<DownloadCubit>().downloadAudio(_episode);
                  }
                },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 34.h),
            decoration: BoxDecoration(
              color: isDownloaded ? AppColors.blue : AppColors.coral,
              borderRadius: BorderRadius.circular(50.r),
            ),
            child: Center(
              child: Text(
                isDownloaded
                    ? 'Start shadowing'
                    : (job != null ? 'Processing...' : 'Download for offline'),
                style: Style().latin(
                  fontSize: 42.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.bg,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
