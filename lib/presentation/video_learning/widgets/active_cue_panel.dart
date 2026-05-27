import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/ruby_segment.dart';
import 'package:my_japan_tools/theme/app_colors.dart';

class ActiveCuePanel extends StatelessWidget {
  final List<RubySegment> segments;
  final String? translation;
  final String timeStr;
  final bool showFurigana;
  final RubySegment? selectedSegment;
  final Animation<double> pulseAnimation;
  final Function(RubySegment?) onSegmentTap;

  const ActiveCuePanel({
    super.key,
    required this.segments,
    this.translation,
    required this.timeStr,
    required this.showFurigana,
    this.selectedSegment,
    required this.pulseAnimation,
    required this.onSegmentTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(18.w, 16.h, 18.w, 16.h),
      decoration: const BoxDecoration(
        color: AppColors.surfaceLo,
        border: Border(bottom: BorderSide(color: AppColors.line, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  FadeTransition(
                    opacity: pulseAnimation,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.coral,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'NOW PLAYING · $timeStr',
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: AppColors.coral,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              _buildFuriganaPill(),
            ],
          ),
          SizedBox(height: 14.h),

          // Japanese Subtitle
          if (segments.isNotEmpty)
            _buildTappableSubtitle(segments)
          else
            Text(
              '—',
              style: TextStyle(fontSize: 32.sp, color: AppColors.textDim),
            ),

          // English Translation
          if (translation != null)
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: Text(
                translation!,
                style: TextStyle(
                  fontSize: 26.sp,
                  color: AppColors.textMuted,
                  height: 1.5,
                ),
              ),
            ),

          // Tapped Word Card
          if (selectedSegment != null) _buildTappedWordCard(selectedSegment!),
        ],
      ),
    );
  }

  Widget _buildFuriganaPill() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.auto_awesome_rounded,
            color: AppColors.lavender,
            size: 16.w,
          ),
          SizedBox(width: 4.w),
          Text(
            'Furigana on',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTappableSubtitle(List<RubySegment> segments) {
    final totalChars = segments.fold(0, (sum, s) => sum + s.surface.length);
    final double mainSize;
    final double rubySize;

    if (totalChars <= 6) {
      mainSize = 86.sp;
      rubySize = 44.sp;
    } else if (totalChars <= 12) {
      mainSize = 66.sp;
      rubySize = 34.sp;
    } else if (totalChars <= 18) {
      mainSize = 52.sp;
      rubySize = 26.sp;
    } else {
      mainSize = 40.sp;
      rubySize = 20.sp;
    }

    return Wrap(
      spacing: 2,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: segments.map((s) {
        final isSelected = selectedSegment == s;
        return GestureDetector(
          onTap: () => onSegmentTap(isSelected ? null : s),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.white.withValues(alpha: 0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showFurigana && s.reading != null)
                  Text(
                    s.reading!,
                    style: TextStyle(
                      fontSize: rubySize,
                      color: isSelected
                          ? AppColors.lavender
                          : AppColors.textDim,
                      height: 1,
                    ),
                  ),
                Text(
                  s.surface,
                  style: TextStyle(
                    fontSize: mainSize,
                    color: isSelected ? Colors.white : AppColors.text,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTappedWordCard(RubySegment s) {
    return Container(
      margin: EdgeInsets.only(top: 18.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1E), // Darker surface from mockup
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Container(
            width: 52.w,
            height: 52.w,
            decoration: BoxDecoration(
              color: const Color(0xFF242429),
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(
              s.surface,
              style: TextStyle(
                fontSize: 40.sp,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '${s.reading ?? s.surface} · ',
                      style: TextStyle(
                        fontSize: 24.sp,
                        color: AppColors.textDim,
                      ),
                    ),
                    Text(
                      s.surface,
                      style: TextStyle(
                        fontSize: 24.sp,
                        color: AppColors.textDim,
                      ),
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'N4 ·',
                          style: TextStyle(
                            fontSize: 18.sp,
                            color: AppColors.lavender,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'noun',
                          style: TextStyle(
                            fontSize: 18.sp,
                            color: AppColors.textDim,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Text(
                  'order · request',
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          _buildActionIcon(
            Icons.volume_up_rounded,
            Colors.white.withValues(alpha: 0.1),
          ),
          SizedBox(width: 8.w),
          _buildActionIcon(
            Icons.bookmark_border_rounded,
            const Color(0xFF32CD32).withValues(alpha: 0.15),
            iconColor: const Color(0xFF32CD32),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon(
    IconData icon,
    Color bgColor, {
    Color iconColor = Colors.white,
  }) {
    return Container(
      width: 38.w,
      height: 38.w,
      decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
      child: Icon(icon, color: iconColor.withValues(alpha: 0.8), size: 18.w),
    );
  }
}
