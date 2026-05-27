import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/podcast/sentence_segment.dart';
import 'package:my_japan_tools/domain/models/ruby_segment.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/furigana_text.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class EpisodeTranscriptPreview extends StatelessWidget {
  final List<SentenceSegment> segments;

  const EpisodeTranscriptPreview({super.key, required this.segments});

  String _fmt(double secs) {
    final m = secs ~/ 60;
    final s = (secs % 60).toInt();
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final preview = segments.take(4).toList();
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.text_fields_rounded,
                size: 32.sp,
                color: AppColors.mint,
              ),
              SizedBox(width: 8.w),
              Text(
                'TRANSCRIPT PREVIEW',
                style: Style().latin(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w900,
                  color: AppColors.mint,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          ...preview.map((seg) {
            final hasFurigana = seg.words.any((w) => w.reading != null);
            return Padding(
              padding: EdgeInsets.only(bottom: 14.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 100.w,
                    child: Text(
                      _fmt(seg.startTime),
                      style: Style().latin(
                        fontSize: 28.sp,
                        color: AppColors.textDim,
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: hasFurigana
                        ? FuriganaText(
                            segments: seg.words
                                .map(
                                  (w) => RubySegment(
                                    surface: w.word,
                                    reading: w.reading,
                                  ),
                                )
                                .toList(),
                            surfaceStyle: Style().jp(
                              fontSize: 36.sp,
                              height: 1.5,
                            ),
                            rubyStyle: TextStyle(
                              fontSize: 20.sp,
                              color: AppColors.textDim,
                              fontFamily: 'Poppins',
                              height: 1,
                            ),
                          )
                        : Text(
                            seg.text,
                            style: Style().jp(fontSize: 36.sp, height: 1.5),
                          ),
                  ),
                ],
              ),
            );
          }),
          if (segments.length > 4)
            Text(
              '+ ${segments.length - 4} more sentences',
              style: Style().latin(fontSize: 28.sp, color: AppColors.textDim),
            ),
        ],
      ),
    );
  }
}
