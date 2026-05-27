import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/waveform_bars.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class PodcastMiniPlayer extends StatelessWidget {
  final AnimationController waveController;
  final String? episodeTitle;
  final bool isPlaying;
  final VoidCallback onToggle;
  final VoidCallback onTap;

  const PodcastMiniPlayer({
    super.key,
    required this.waveController,
    this.episodeTitle,
    required this.isPlaying,
    required this.onToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (episodeTitle == null) return const SizedBox.shrink();

    return Container(
      color: AppColors.bg,
      padding: EdgeInsets.fromLTRB(20, 0, 20, 32.h),
      child: GestureDetector(
        onTap: onTap,
        child: AppCard(
          padding: const EdgeInsets.all(12),
          color: AppColors.coral.withValues(alpha: 0.1),
          border: Border.all(color: AppColors.coral.withValues(alpha: 0.2)),
          child: Row(
            children: [
              Container(
                width: 160.w,
                height: 100.h,
                decoration: BoxDecoration(
                  color: AppColors.coral.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: isPlaying
                    ? WaveformBars(
                        controller: waveController,
                        color: AppColors.coral,
                        barCount: 6,
                        maxHeight: 40.h)
                    : Center(
                        child: Icon(Icons.music_note_rounded,
                            color: AppColors.coral.withValues(alpha: 0.5), size: 32.sp)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'NOW PLAYING',
                      style: Style().latin(
                        fontSize: 16.sp,
                        color: AppColors.coral,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      episodeTitle!,
                      style: Style().jp(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              AppIconButton(
                icon: isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: AppColors.coral,
                onTap: onToggle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
