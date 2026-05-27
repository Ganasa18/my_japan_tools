import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/download_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/download_state.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_library_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_library_state.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/domain/models/podcast/download_job.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/section_head.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/podcast_episode_tile.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

@RoutePage()
class PodcastLibraryScreen extends StatefulWidget {
  const PodcastLibraryScreen({super.key});

  @override
  State<PodcastLibraryScreen> createState() => _PodcastLibraryScreenState();
}

class _PodcastLibraryScreenState extends State<PodcastLibraryScreen>
    with TickerProviderStateMixin {
  String _activeTab = 'discover';
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => inject<PodcastLibraryCubit>()..loadLibrary(),
      child: BlocListener<DownloadCubit, DownloadState>(
        listenWhen: (prev, curr) => curr.activeJobs.values.any(
          (j) =>
              j.status == DownloadStatus.completed &&
              prev.activeJobs[j.episodeId]?.status != DownloadStatus.completed,
        ),
        listener: (context, _) =>
            context.read<PodcastLibraryCubit>().loadLibrary(),
        child: BlocConsumer<PodcastLibraryCubit, PodcastLibraryState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage!),
                  backgroundColor: Colors.redAccent,
                ),
              );
            }
          },
          builder: (context, libraryState) {
            return Scaffold(
              backgroundColor: AppColors.bg,
              body: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 30.w,
                    vertical: 20.h,
                  ),
                  child: Column(
                    children: [
                      _buildHeader(context),
                      _buildTabs(libraryState),
                      Expanded(
                        child: libraryState.isLoading
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.coral,
                                ),
                              )
                            : SingleChildScrollView(
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Mini Player Pill (Shown if playing)
                                    BlocBuilder<
                                      ShadowingPlayerCubit,
                                      ShadowingPlayerState
                                    >(
                                      builder: (context, playerState) {
                                        if (playerState.episode == null) {
                                          return const SizedBox.shrink();
                                        }
                                        return _buildMiniPlayerPill(
                                          playerState,
                                        );
                                      },
                                    ),
                                    SizedBox(height: 16.h),

                                    // // Source Banner
                                    // _buildSourceBanner(),
                                    // SizedBox(height: 24.h),

                                    // Content based on tab
                                    _buildTabContent(libraryState),
                                    SizedBox(height: 120.h),
                                  ],
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LISTEN · SHADOW · SPEAK',
                style: Style().latin(
                  fontSize: 32.sp,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              Text(
                'Podcast',
                style: Style().latin(
                  fontSize: 52.sp,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          Row(
            children: [
              // AppIconButton(icon: Icons.search_rounded, size: 48.sp),
              SizedBox(width: 8.w),
              AppIconButton(
                icon: Icons.download_outlined,
                color: AppColors.mint,
                size: 52.sp,
                onTap: () => context.router.push(const PodcastDownloadsRoute()),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabs(PodcastLibraryState state) {
    final offlineCount = state.offlineEpisodes.length;
    final tabs = [
      {'id': 'discover', 'label': 'Discover'},
      {'id': 'offline', 'label': 'Offline · $offlineCount'},
    ];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          children: tabs.map((t) {
            final active = _activeTab == t['id'];
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _activeTab = t['id']!),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  decoration: BoxDecoration(
                    color: active ? AppColors.lavender : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Center(
                    child: Text(
                      t['label']!,
                      style: Style().latin(
                        fontSize: 36.sp,
                        fontWeight: FontWeight.bold,
                        color: active ? AppColors.bg : AppColors.textMuted,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildMiniPlayerPill(ShadowingPlayerState state) {
    return GestureDetector(
      onTap: () =>
          context.router.push(ShadowingPlayerRoute(episode: state.episode!)),
      child: AppCard(
        padding: EdgeInsets.all(24.w),
        color: AppColors.drawPad,
        child: Row(
          children: [
            Container(
              width: 150.w,
              height: 150.h,
              decoration: BoxDecoration(
                color: AppColors.bg,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.music_note_rounded,
                color: AppColors.textMuted,
                size: 40.sp,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.episode?.title ?? 'No Title',
                    style: Style().jp(
                      fontSize: 36.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Expanded(
                        child: AnimatedBuilder(
                          animation: _waveController,
                          builder: (context, _) => Row(
                            children: List.generate(50, (i) {
                              return Container(
                                width: 2.w,
                                height:
                                    10.h +
                                    (5.h *
                                        (i % 3 == 0
                                            ? _waveController.value
                                            : 1 - _waveController.value)),
                                margin: EdgeInsets.only(right: 2.w),
                                color: AppColors.coral,
                              );
                            }),
                          ),
                        ),
                      ),
                      Text(
                        '04:12 / 08:24',
                        style: Style().latin(
                          fontSize: 28.sp,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            AppIconButton(
              icon: state.isPlaying
                  ? Icons.pause_rounded
                  : Icons.play_arrow_rounded,
              size: 48.sp,
              onTap: () {
                if (state.isPlaying) {
                  context.read<ShadowingPlayerCubit>().pause();
                } else {
                  context.read<ShadowingPlayerCubit>().play();
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(PodcastLibraryState state) {
    if (_activeTab == 'following') {
      return Center(
        child: Padding(
          padding: EdgeInsets.only(top: 100.h),
          child: Text(
            'Following tab is empty',
            style: Style().latin(fontSize: 36.sp, color: AppColors.textMuted),
          ),
        ),
      );
    }

    if (_activeTab == 'offline') {
      return Column(
        children: [
          const SectionHead(title: 'Available offline', action: 'All'),
          ...state.offlineEpisodes.map(
            (ep) => PodcastEpisodeTile(episode: ep, isOffline: true),
          ),
        ],
      );
    }

    return Column(
      children: [
        const SectionHead(title: 'Recommended for you', action: 'Mixed levels'),
        ...state.recentEpisodes.map((ep) => PodcastEpisodeTile(episode: ep)),
      ],
    );
  }
}
