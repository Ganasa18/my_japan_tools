import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_channel.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_channel_cubit.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/routing/route.gr.dart';

@RoutePage()
class PodcastChannelDetailScreen extends StatefulWidget {
  final PodcastChannel channel;

  const PodcastChannelDetailScreen({super.key, required this.channel});

  @override
  State<PodcastChannelDetailScreen> createState() => _PodcastChannelDetailScreenState();
}

class _PodcastChannelDetailScreenState extends State<PodcastChannelDetailScreen> {
  // Mocking episodes for now until we have real YouTube fetching in place

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => inject<PodcastChannelCubit>()..loadChannelEpisodes(widget.channel),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: BlocBuilder<PodcastChannelCubit, PodcastChannelState>(
          builder: (context, state) {
            return CustomScrollView(
              slivers: [
                _buildSliverAppBar(),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildChannelHeader(),
                      const SizedBox(height: 32),
                      Text('EPISODES',
                          style: Style().latin(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w900,
                              color: AppColors.textDim,
                              letterSpacing: 2.0)),
                      const SizedBox(height: 16),
                      if (!state.isOnline)
                        Container(
                          margin: const EdgeInsets.only(bottom: 24),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.coral.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.cloud_off_rounded, color: AppColors.coral, size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Offline: Showing only downloaded episodes',
                                  style: Style().latin(fontSize: 22.sp, color: AppColors.coral, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (state.isLoading)
                        const Center(child: CircularProgressIndicator())
                      else if (state.errorMessage != null)
                        Center(child: Text(state.errorMessage!))
                      else if (state.episodes.isEmpty)
                        Center(child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Text(state.isOnline ? 'No episodes found' : 'No downloaded episodes for this channel', 
                               style: Style().latin(fontSize: 28.sp, color: AppColors.textDim)),
                        ))
                      else
                        ...state.episodes.map((ep) => _buildEpisodeTile(ep)),
                    ]),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 300.h,
      pinned: true,
      backgroundColor: AppColors.bg,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.lavender.withValues(alpha: 0.2),
                AppColors.bg,
              ],
            ),
          ),
        ),
      ),
      actions: [
        AppIconButton(
          icon: widget.channel.isFollowing ? Icons.favorite : Icons.favorite_border,
          color: widget.channel.isFollowing ? AppColors.coral : AppColors.textDim,
          onTap: () {},
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildChannelHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 160.w,
              height: 160.h,
              decoration: BoxDecoration(
                color: AppColors.lavender.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(widget.channel.name[0],
                    style: Style().jp(fontSize: 80.sp, fontWeight: FontWeight.bold, color: AppColors.lavender)),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.channel.name,
                      style: Style().jp(fontSize: 42.sp, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    children: widget.channel.tags.map((t) => _tag(t)).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(widget.channel.description ?? '',
            style: Style().latin(fontSize: 28.sp, color: AppColors.textDim, height: 1.5)),
      ],
    );
  }

  Widget _tag(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.drawPad,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.textDim.withValues(alpha: 0.1)),
      ),
      child: Text(label, style: Style().latin(fontSize: 20.sp, color: AppColors.textDim)),
    );
  }

  Widget _buildEpisodeTile(PodcastEpisode ep) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () => context.router.push(PodcastEpisodeDetailRoute(episode: ep)),
        child: AppCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 120.w,
                height: 120.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.lavender.withValues(alpha: 0.1),
                ),
                child: const Icon(Icons.play_arrow_rounded, color: AppColors.lavender, size: 32),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(ep.title,
                        style: Style().jp(fontSize: 30.sp, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    Text('${(ep.durationSeconds / 60).floor()} min',
                        style: Style().latin(fontSize: 24.sp, color: AppColors.textDim)),
                  ],
                ),
              ),
              if (ep.isDownloaded)
                const Icon(Icons.cloud_done_outlined, color: AppColors.coral, size: 24)
              else
                const Icon(Icons.chevron_right_rounded, color: AppColors.textDim),
            ],
          ),
        ),
      ),
    );
  }
}
