import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/subtitle_cue.dart';
import 'package:my_japan_tools/theme/app_colors.dart';

class TranscriptList extends StatelessWidget {
  final List<SubtitleCue> cues;
  final int currentCueIndex;
  final Map<String, String>? translations;
  final ScrollController scrollController;
  final Function(SubtitleCue) onCueTap;

  const TranscriptList({
    super.key,
    required this.cues,
    required this.currentCueIndex,
    this.translations,
    required this.scrollController,
    required this.onCueTap,
  });

  @override
  Widget build(BuildContext context) {
    if (cues.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      controller: scrollController,
      padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 32.h),
      itemCount: cues.length,
      itemBuilder: (context, index) {
        final cue = cues[index];
        final isActive = currentCueIndex == index;
        final translation = translations?[cue.text];
        final isPast = currentCueIndex > index;

        return _buildTranscriptLine(cue, translation, isActive, isPast);
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.subtitles_off_rounded,
            size: 40,
            color: AppColors.textDim.withValues(alpha: 0.3),
          ),
          SizedBox(height: 12.h),
          Text(
            'No subtitles loaded',
            style: TextStyle(fontSize: 24.sp, color: AppColors.textDim),
          ),
        ],
      ),
    );
  }

  Widget _buildTranscriptLine(
    SubtitleCue cue,
    String? translation,
    bool isActive,
    bool isPast,
  ) {
    final mins = cue.start.inMinutes;
    final secs = (cue.start.inSeconds % 60).toString().padLeft(2, '0');
    final timeStr = '$mins:$secs';

    return GestureDetector(
      onTap: () => onCueTap(cue),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(vertical: 32.h, horizontal: 12.w),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.lavender.withValues(alpha: 0.08)
              : Colors.transparent,
          border: const Border(
            bottom: BorderSide(color: Color(0xFF222225), width: 1),
          ),
        ),
        child: Opacity(
          opacity: isPast ? 0.4 : 1.0,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Time stamp - very small and dim as per mockup
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: SizedBox(
                  width: 48.w,
                  child: Text(
                    timeStr,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 18.sp,
                      color: isActive
                          ? AppColors.coral
                          : const Color(0xFF55555A),
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 14.w),
              // Subtitle content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cue.text,
                      style: TextStyle(
                        fontSize: 36.sp,
                        color: isActive ? Colors.white : AppColors.text,
                        height: 1.4,
                        fontWeight: isActive
                            ? FontWeight.w600
                            : FontWeight.w500,
                        letterSpacing: -0.2,
                      ),
                    ),
                    if (translation != null)
                      Padding(
                        padding: EdgeInsets.only(top: 2.h),
                        child: Text(
                          translation,
                          style: TextStyle(
                            fontSize: 36.sp,
                            color: AppColors.textMuted,
                            height: 1.3,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
