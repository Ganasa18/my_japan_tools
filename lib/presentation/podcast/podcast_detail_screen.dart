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
import 'package:my_japan_tools/presentation/podcast/widgets/episode_pipeline_card.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/episode_transcript_preview.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/section_head.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';

@RoutePage()
class PodcastDetailScreen extends StatefulWidget {
  final PodcastEpisode episode;
  const PodcastDetailScreen({super.key, required this.episode});

  @override
  State<PodcastDetailScreen> createState() => _PodcastDetailScreenState();
}

class _PodcastDetailScreenState extends State<PodcastDetailScreen> {
  PodcastEpisode? _freshEpisode;
  PodcastEpisode get _episode => _freshEpisode ?? widget.episode;
  List<SentenceSegment> _segments = [];

  String _quality = '128';
  final List<Map<String, dynamic>> _options = [
    {'icon': Icons.visibility_rounded, 'label': 'JP transcript with furigana', 'on': true, 'tint': AppColors.mint},
    {'icon': Icons.public_rounded, 'label': 'Indonesian translation', 'on': true, 'tint': AppColors.blue},
    {'icon': Icons.speed_rounded, 'label': 'Slow-down speed presets', 'on': true, 'tint': AppColors.coral},
    {'icon': Icons.history_rounded, 'label': 'Word-level timestamps', 'on': true, 'tint': AppColors.lavender},
  ];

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

  Future<void> _refreshAfterDownload(String episodeId) async {
    final repo = inject<PodcastRepository>();
    final latest = await repo.getEpisodeById(episodeId);
    if (latest == null || !mounted) return;
    List<SentenceSegment> segs = [];
    if (latest.hasTranscript) {
      segs = await repo.getSegments(episodeId);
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
    final job = context.watch<DownloadCubit>().state.activeJobs[widget.episode.id];
    return BlocListener<DownloadCubit, DownloadState>(
      listener: (context, state) async {
        final j = state.activeJobs[widget.episode.id];
        if (j?.status == DownloadStatus.completed) {
          await _refreshAfterDownload(widget.episode.id);
          final ep = _freshEpisode;
          if (ep != null && context.mounted) {
            context.router.push(ShadowingPlayerRoute(episode: ep));
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _buildHero(),
                    const SizedBox(height: 16),
                    Text(
                      widget.episode.description ?? 'No description available for this episode.',
                      style: Style().latin(fontSize: 32.sp, color: AppColors.textMuted, height: 1.5),
                    ),
                    const SizedBox(height: 24),
                    _buildMainActions(context),
                    EpisodePipelineCard(episode: _episode),
                    if (job?.status == DownloadStatus.failed) ...[
                      const SizedBox(height: 12),
                      Text(
                        'Error: ${job?.errorMessage ?? "Unknown error"}',
                        style: Style().latin(fontSize: 24.sp, color: AppColors.coral, fontWeight: FontWeight.bold),
                      ),
                    ],
                    const SectionHead(title: 'Audio quality'),
                    _buildQualityRow(),
                    const SectionHead(title: 'Include'),
                    _buildIncludeCard(),
                    if (_segments.isNotEmpty) ...[
                      const SectionHead(title: 'Transcript'),
                      EpisodeTranscriptPreview(segments: _segments),
                    ],
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          AppIconButton(icon: Icons.arrow_back_ios_new_rounded, onTap: () => context.router.back(), size: 52.sp),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('EPISODE', style: Style().latin(fontSize: 28.sp, color: AppColors.textDim, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                Text(widget.episode.title, style: Style().jp(fontSize: 32.sp, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          AppPill(text: widget.episode.videoId.isNotEmpty ? 'YT' : 'LOCAL', color: AppColors.lavender, isFilled: true, fontSize: 32.sp),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), color: AppColors.drawPad),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (widget.episode.thumbnailUrl != null)
                CachedNetworkImage(imageUrl: widget.episode.thumbnailUrl!, fit: BoxFit.cover),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withValues(alpha: 0.7), Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AppPill(text: widget.episode.jlptLevel ?? 'N?', color: AppColors.coral, isFilled: true),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(8)),
                          child: Text(
                            '${(widget.episode.durationSeconds / 60).floor()}:${(widget.episode.durationSeconds % 60).toString().padLeft(2, '0')}',
                            style: Style().latin(fontSize: 24.sp, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(widget.episode.title, style: Style().jp(fontSize: 48.sp, fontWeight: FontWeight.bold, color: Colors.white), maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainActions(BuildContext context) {
    return BlocBuilder<DownloadCubit, DownloadState>(
      builder: (context, state) {
        final job = state.activeJobs[_episode.id];
        final isDownloaded = _episode.isDownloaded;
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              Expanded(
                child: _actionBtn(
                  job?.status == DownloadStatus.failed ? Icons.refresh_rounded : Icons.play_arrow_rounded,
                  isDownloaded ? 'START SESSION' : (job != null ? (job.status == DownloadStatus.failed ? 'RETRY' : 'PROCESSING...') : 'PREPARE'),
                  job?.status == DownloadStatus.failed ? AppColors.coral : AppColors.blue,
                  true,
                  onTap: () {
                    if (isDownloaded || _episode.localAudioPath != null) {
                      context.router.push(ShadowingPlayerRoute(episode: _episode));
                    } else if (job == null || job.status == DownloadStatus.failed) {
                      context.read<DownloadCubit>().downloadAudio(_episode);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Download started...')));
                    }
                  },
                ),
              ),
              if (isDownloaded) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: _actionBtn(Icons.delete_outline_rounded, 'DELETE', AppColors.coral, false, onTap: () => _confirmDelete(context)),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildQualityRow() {
    return Row(
      children: [
        _qualityBtn('64', 'Save data', '~0.5 MB/min'),
        const SizedBox(width: 8),
        _qualityBtn('128', 'Balanced', '~1.0 MB/min'),
        const SizedBox(width: 8),
        _qualityBtn('192', 'High', '~1.5 MB/min'),
      ],
    );
  }

  Widget _qualityBtn(String val, String label, String sub) {
    final active = _quality == val;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _quality = val),
        child: AppCard(
          padding: const EdgeInsets.all(8),
          color: active ? AppColors.surfaceHi : AppColors.surface,
          border: Border.all(color: active ? AppColors.mint : AppColors.line, width: active ? 2 : 1),
          child: Column(
            children: [
              Text(val, style: Style().latin(fontSize: 32.sp, fontWeight: FontWeight.w900, color: active ? AppColors.mint : AppColors.text)),
              Text(label, style: Style().latin(fontSize: 24.sp, fontWeight: FontWeight.bold)),
              Text(sub, style: Style().latin(fontSize: 20.sp, color: AppColors.textDim)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIncludeCard() {
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: _options.asMap().entries.map((e) {
          final i = e.key;
          final opt = e.value;
          return Column(
            children: [
              ListTile(
                leading: Icon(opt['icon'] as IconData, color: opt['tint'] as Color),
                title: Text(opt['label'] as String, style: Style().latin(fontSize: 28.sp)),
                trailing: Switch.adaptive(
                  value: opt['on'] as bool,
                  onChanged: (v) => setState(() => opt['on'] = v),
                  activeTrackColor: (opt['tint'] as Color).withValues(alpha: 0.3),
                ),
              ),
              if (i < _options.length - 1) const Divider(color: AppColors.line, height: 1),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _actionBtn(IconData icon, String label, Color color, bool filled, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: filled ? color : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: filled ? Colors.white : color, size: 28),
            const SizedBox(width: 8),
            Text(label, style: Style().latin(fontSize: 24.sp, fontWeight: FontWeight.w900, color: filled ? Colors.white : color)),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.drawPad,
        title: Text('Delete Episode', style: Style().latin(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to delete this episode and all its practice data?', style: Style().latin(fontSize: 26.sp)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel', style: Style().latin(color: AppColors.textDim))),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await inject<PodcastRepository>().deleteEpisodeData(widget.episode.id);
              if (context.mounted) context.router.pop();
            },
            child: Text('Delete', style: Style().latin(color: Colors.redAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
