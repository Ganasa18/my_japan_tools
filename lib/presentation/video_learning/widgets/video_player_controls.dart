import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:my_japan_tools/theme/app_colors.dart';

class VideoPlayerControls extends StatelessWidget {
  final VideoPlayerController controller;
  final String title;
  final String subtitle;
  final bool showFurigana;
  final bool showSubtitles;
  final bool isFullscreen;
  final double playbackSpeed;
  final VoidCallback onBack;
  final VoidCallback onToggleFurigana;
  final VoidCallback onToggleSubtitles;
  final VoidCallback onToggleFullscreen;
  final Function(double) onSpeedChange;

  const VideoPlayerControls({
    super.key,
    required this.controller,
    required this.title,
    required this.subtitle,
    required this.showFurigana,
    this.showSubtitles = true,
    this.isFullscreen = false,
    required this.playbackSpeed,
    required this.onBack,
    required this.onToggleFurigana,
    required this.onToggleSubtitles,
    required this.onToggleFullscreen,
    required this.onSpeedChange,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final isPlaying = controller.value.isPlaying;
        return Stack(
          children: [
            Positioned(top: 0, left: 0, right: 0, child: _buildTopBar()),
            Center(child: _buildPlayPauseButton(isPlaying)),
            Positioned(bottom: 0, left: 0, right: 0, child: _buildBottomBar()),
          ],
        );
      },
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 20.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
        ),
      ),
      child: Row(
        children: [
          _buildCircleIcon(Icons.arrow_back_ios_new_rounded, onBack),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 26.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 22.sp,
                    color: Colors.white.withValues(alpha: 0.65),
                  ),
                ),
              ],
            ),
          ),
          _buildCircleIcon(Icons.more_horiz_rounded, () {}),
        ],
      ),
    );
  }

  Widget _buildPlayPauseButton(bool isPlaying) {
    return GestureDetector(
      onTap: () => isPlaying ? controller.pause() : controller.play(),
      child: Container(
        width: 100.w,
        height: 100.w,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.4),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.15),
            width: 1.2,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.05),
              BlendMode.srcOver,
            ),
            child: Icon(
              isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              color: Colors.white,
              size: 36.w,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 14.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [Colors.black.withValues(alpha: 0.75), Colors.transparent],
        ),
      ),
      child: Column(
        children: [
          _buildScrubber(),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _buildSmallPill('${playbackSpeed}x', () {
                    final nextSpeed = playbackSpeed >= 2.0
                        ? 0.5
                        : playbackSpeed + 0.25;
                    onSpeedChange(nextSpeed);
                  }, active: false),
                  SizedBox(width: 6.w),
                  _buildSmallPill('JP+EN', () {}, active: true),
                  SizedBox(width: 6.w),
                  _buildSmallPill('ふり', onToggleFurigana, active: showFurigana),
                ],
              ),
              Row(
                children: [
                  _buildBottomIcon(
                    isFullscreen
                        ? Icons.fullscreen_exit_rounded
                        : Icons.crop_free_rounded,
                    onTap: onToggleFullscreen,
                  ),
                  SizedBox(width: 12.w),
                  _buildBottomIcon(
                    showSubtitles
                        ? Icons.subtitles_rounded
                        : Icons.subtitles_off_outlined,
                    onTap: onToggleSubtitles,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScrubber() {
    final pos = controller.value.position;
    final dur = controller.value.duration;
    final progress = dur.inMilliseconds > 0
        ? pos.inMilliseconds / dur.inMilliseconds
        : 0.0;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _formatDuration(pos),
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 20.sp,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              _formatDuration(dur),
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 20.sp,
                color: Colors.white.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        SizedBox(
          height: 12.h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Track
              Container(
                height: 2.5,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),

              // Progress
              Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: progress,
                  child: Container(
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: AppColors.coral,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),

              // Tick Marks
              ...[0.15, 0.32, 0.48, 0.76].map(
                (p) => Positioned(
                  left: 0,
                  right: 0,
                  child: Align(
                    alignment: Alignment(p * 2 - 1, 0),
                    child: Container(
                      width: 1.5,
                      height: 6.h,
                      color: Colors.white.withValues(alpha: 0.4),
                    ),
                  ),
                ),
              ),

              // Thumb
              Align(
                alignment: Alignment(progress * 2 - 1, 0),
                child: Container(
                  width: 12.w,
                  height: 12.w,
                  decoration: const BoxDecoration(
                    color: AppColors.coral,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomIcon(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 76.w,
        height: 76.w,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 26.w),
      ),
    );
  }

  Widget _buildCircleIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36.w,
        height: 36.w,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20.w),
      ),
    );
  }

  Widget _buildSmallPill(
    String label,
    VoidCallback onTap, {
    bool active = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: active
              ? AppColors.coral.withValues(alpha: 0.3)
              : Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: active
                ? AppColors.coral.withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.white.withValues(alpha: 0.8),
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
            fontFamily: 'monospace',
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final mins = d.inMinutes;
    final secs = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }
}
