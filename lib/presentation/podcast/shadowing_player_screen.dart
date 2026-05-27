import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/shadowing_bottom_controls.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/shadowing_sentence_card.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/shadowing_transcript_preview.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/waveform_bars.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

@RoutePage()
class ShadowingPlayerScreen extends StatefulWidget {
  final PodcastEpisode episode;

  const ShadowingPlayerScreen({super.key, required this.episode});

  @override
  State<ShadowingPlayerScreen> createState() => _ShadowingPlayerScreenState();
}

class _ShadowingPlayerScreenState extends State<ShadowingPlayerScreen>
    with TickerProviderStateMixin {
  late final AnimationController _waveCtrl;

  @override
  void initState() {
    super.initState();
    _waveCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat();
  }

  @override
  void dispose() {
    _waveCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          inject<ShadowingPlayerCubit>()..loadEpisode(widget.episode),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              BlocBuilder<ShadowingPlayerCubit, ShadowingPlayerState>(
                builder: (context, state) {
                  if (state.analysisProgress > 0 &&
                      state.analysisProgress < 1.0) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 45.w),
                      child: _ShadowingProgressOverlay(
                        label: state.processingLabel ?? 'Processing...',
                        progress: state.analysisProgress,
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 30.w,
                      vertical: 20.h,
                    ),
                    child: Column(
                      children: [
                        _buildArtworkSection(),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(
                            children: [
                              ShadowingSentenceCard(waveCtrl: _waveCtrl),
                              SizedBox(height: 16.h),
                              const ShadowingTranscriptPreview(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const ShadowingBottomControls(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 45.w, vertical: 20.h),
      child: Row(
        children: [
          AppIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            size: 34.sp,
            onTap: () => context.router.pop(),
          ),
          SizedBox(width: 20.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SHADOWING · LOOP SENTENCE',
                  style: Style().latin(
                    fontSize: 26.sp,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
                Text(
                  widget.episode.title,
                  style: Style().jp(
                    fontSize: 38.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: 40.w),
          _pill(
            child: Row(
              children: [
                Icon(Icons.lock_rounded, size: 20.sp, color: AppColors.mint),
                SizedBox(width: 4.w),
                Text(
                  'Offline',
                  style: Style().latin(
                    fontSize: 28.sp,
                    color: AppColors.mint,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            color: AppColors.mint,
          ),
        ],
      ),
    );
  }

  Widget _buildArtworkSection() {
    return Container(
      margin: EdgeInsets.all(16.w),
      child: AspectRatio(
        aspectRatio: 4 / 2,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(35.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.coral.withValues(alpha: 0.35),
                AppColors.lavender.withValues(alpha: 0.2),
                AppColors.drawPad,
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -10.w,
                top: -14.h,
                child: Opacity(
                  opacity: 0.2,
                  child: Text(
                    '桜',
                    style: Style().jp(
                      fontSize: 350.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: 14.h,
                    left: 14.w,
                    right: 14.w,
                  ),
                  child: WaveformBars(
                    controller: _waveCtrl,
                    color: Colors.white,
                    barCount: 12,
                    maxHeight: 28.h,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pill({required Widget child, required Color color}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: child,
    );
  }
}

class _ShadowingProgressOverlay extends StatelessWidget {
  final String label;
  final double progress;

  const _ShadowingProgressOverlay({
    required this.label,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.lavender.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lavender.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                size: 14,
                color: AppColors.lavender,
              ),
              SizedBox(width: 8.w),
              Text(
                'PREPARING FURIGANA...',
                style: Style().latin(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.lavender,
                  letterSpacing: 0.6,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: Style().jp(
              fontSize: 22.sp,
              color: AppColors.textDim,
            ),
          ),
          SizedBox(height: 10.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              backgroundColor: AppColors.surfaceHi,
              valueColor: const AlwaysStoppedAnimation(AppColors.lavender),
            ),
          ),
        ],
      ),
    );
  }
}
