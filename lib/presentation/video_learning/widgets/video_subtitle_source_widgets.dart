import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:my_japan_tools/theme/app_colors.dart';

class VideoHeaderCard extends StatelessWidget {
  final String? videoPath;
  final String? pickedFileName;
  final VoidCallback onClearPickedFile;

  const VideoHeaderCard({
    super.key,
    this.videoPath,
    this.pickedFileName,
    required this.onClearPickedFile,
  });

  @override
  Widget build(BuildContext context) {
    final fileName = videoPath != null
        ? videoPath!.split(Platform.isWindows ? '\\' : '/').last
        : 'Unknown Video';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 100.w,
                height: 100.w * (9 / 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.drawPad,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.movie_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fileName,
                      style: TextStyle(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.text,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Local Video File',
                      style: TextStyle(
                        fontSize: 26.sp,
                        color: AppColors.textDim,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (pickedFileName != null) ...[
            const Divider(height: 24, color: AppColors.line),
            Row(
              children: [
                const Icon(
                  Icons.description_outlined,
                  size: 16,
                  color: AppColors.blue,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    pickedFileName!,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                GestureDetector(
                  onTap: onClearPickedFile,
                  child: const Icon(
                    Icons.close_rounded,
                    size: 16,
                    color: AppColors.textDim,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class SourceOptionCard extends StatelessWidget {
  final String id;
  final IconData icon;
  final Color tint;
  final String title;
  final String recommend;
  final String desc;
  final List<String> meta;
  final bool isSelected;
  final VoidCallback onTap;
  final Widget? extra;

  const SourceOptionCard({
    super.key,
    required this.id,
    required this.icon,
    required this.tint,
    required this.title,
    required this.recommend,
    required this.desc,
    required this.meta,
    required this.isSelected,
    required this.onTap,
    this.extra,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: FadeInUp(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isSelected
                ? tint.withValues(alpha: 0.08)
                : AppColors.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? tint : AppColors.line,
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 58.w,
                    height: 58.w,
                    decoration: BoxDecoration(
                      color: tint.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: tint, size: 32.sp),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 34.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                        Text(
                          recommend,
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w700,
                            color: tint,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 32.w,
                    height: 32.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? tint : AppColors.line,
                        width: 1.5,
                      ),
                      color: isSelected ? tint : Colors.transparent,
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: AppColors.bg, size: 16)
                        : null,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Text(
                desc,
                style: TextStyle(
                  fontSize: 24.sp,
                  color: AppColors.textDim,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 10.h),
              Wrap(
                spacing: 6,
                children: meta.map((m) => _MetaPill(text: m)).toList(),
              ),
              if (isSelected && extra != null) ...[
                SizedBox(height: 16.h),
                extra!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  final String text;
  const _MetaPill({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.textDim.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.textDim,
        ),
      ),
    );
  }
}

class LanguageSelector extends StatelessWidget {
  final String sourceLang;
  final String targetLang;
  final Function(String) onSourceLangChanged;
  final Function(String) onTargetLangChanged;

  const LanguageSelector({
    super.key,
    required this.sourceLang,
    required this.targetLang,
    required this.onSourceLangChanged,
    required this.onTargetLangChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Translate from:',
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            _LanguageChip(
              lang: 'Japanese',
              isSelected: sourceLang == 'Japanese',
              onTap: () => onSourceLangChanged('Japanese'),
            ),
            _LanguageChip(
              lang: 'Indonesian',
              isSelected: sourceLang == 'Indonesian',
              onTap: () => onSourceLangChanged('Indonesian'),
            ),
            _LanguageChip(
              lang: 'English',
              isSelected: sourceLang == 'English',
              onTap: () => onSourceLangChanged('English'),
            ),
          ],
        ),
        SizedBox(height: 24.h),
        Text(
          'To target language:',
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            _LanguageChip(
              lang: 'Japanese',
              isSelected: targetLang == 'Japanese',
              onTap: () => onTargetLangChanged('Japanese'),
            ),
            _LanguageChip(
              lang: 'English',
              isSelected: targetLang == 'English',
              onTap: () => onTargetLangChanged('English'),
            ),
            _LanguageChip(
              lang: 'Indonesian',
              isSelected: targetLang == 'Indonesian',
              onTap: () => onTargetLangChanged('Indonesian'),
            ),
          ],
        ),
      ],
    );
  }
}

class _LanguageChip extends StatelessWidget {
  final String lang;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageChip({
    required this.lang,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 12.w),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.blue : AppColors.line,
          ),
        ),
        child: Text(
          lang,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.bg : AppColors.textDim,
          ),
        ),
      ),
    );
  }
}

class WhisperProgressOverlay extends StatelessWidget {
  final String processingLabel;
  final double analysisProgress;
  final String targetLang;

  const WhisperProgressOverlay({
    super.key,
    required this.processingLabel,
    required this.analysisProgress,
    required this.targetLang,
  });

  @override
  Widget build(BuildContext context) {
    final isFurigana = processingLabel.contains('furigana');
    return FadeIn(
      child: Container(
        margin: EdgeInsets.only(top: 10.h),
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      size: 14,
                      color: AppColors.lavender,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      isFurigana ? 'PREPARING...' : 'AI IS THINKING...',
                      style: TextStyle(
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.lavender,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              processingLabel.isNotEmpty
                  ? processingLabel
                  : 'Translating subtitles to $targetLang...',
              style: TextStyle(fontSize: 11.sp, color: AppColors.textDim),
            ),
            if (isFurigana && analysisProgress > 0) ...[
              SizedBox(height: 8.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: analysisProgress,
                  minHeight: 4,
                  backgroundColor: AppColors.surfaceHi,
                  valueColor: const AlwaysStoppedAnimation(AppColors.lavender),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class PrimaryActionButton extends StatelessWidget {
  final String text;
  final bool isProcessing;
  final VoidCallback onTap;
  final VoidCallback? onSkipTranslation;
  final bool showSkipButton;
  final double analysisProgress;
  final String processingLabel;

  const PrimaryActionButton({
    super.key,
    required this.text,
    required this.isProcessing,
    required this.onTap,
    this.onSkipTranslation,
    this.showSkipButton = false,
    this.analysisProgress = 0,
    this.processingLabel = '',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 80.h,
          decoration: BoxDecoration(
            color: isProcessing ? AppColors.line : AppColors.lavender,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: isProcessing ? null : onTap,
              borderRadius: BorderRadius.circular(18),
              child: isProcessing
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            processingLabel.isNotEmpty
                                ? processingLabel
                                : 'Processing...',
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blue.withValues(alpha: 0.8),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 8.h),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(3),
                            child: LinearProgressIndicator(
                              value: analysisProgress > 0
                                  ? analysisProgress
                                  : null,
                              minHeight: 4,
                              backgroundColor: AppColors.blue.withValues(
                                alpha: 0.15,
                              ),
                              valueColor: AlwaysStoppedAnimation(
                                AppColors.bg.withValues(alpha: 0.75),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          text,
                          style: TextStyle(
                            fontSize: 34.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.bg,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.bg,
                          size: 18,
                        ),
                      ],
                    ),
            ),
          ),
        ),
        if (showSkipButton && onSkipTranslation != null && !isProcessing) ...[
          SizedBox(height: 10.h),
          TextButton(
            onPressed: onSkipTranslation,
            child: Text(
              'Start without translation',
              style: TextStyle(
                fontSize: 17.sp,
                color: AppColors.textDim,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
