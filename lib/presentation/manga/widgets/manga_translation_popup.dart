import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class MangaTranslationPopup extends StatelessWidget {
  final MangaBubble? bubble;
  final bool isTranslating;
  final int pageIndex;

  const MangaTranslationPopup({
    super.key,
    this.bubble,
    this.isTranslating = false,
    this.pageIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    final rawText = bubble?.rawText ?? '';
    final hasContent = rawText.isNotEmpty;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 10.h, 24.w, 36.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 48.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          SizedBox(height: 14.h),
          if (!hasContent)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 32.h),
              child: Center(
                child: Text(
                  'Tap a bubble on the page to analyze it.',
                  style: Style().latin(fontSize: 34.sp, color: AppColors.textDim),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else ...[
            _buildHeader(pageIndex),
            SizedBox(height: 16.h),
            _buildJpText(),
            if (bubble?.romaji != null && bubble!.romaji!.isNotEmpty) ...[
              SizedBox(height: 4.h),
              Text(
                bubble!.romaji!,
                style: Style().latin(fontSize: 28.sp, color: AppColors.textMuted),
              ),
            ],
            SizedBox(height: 16.h),
            const Divider(color: AppColors.line, height: 1),
            SizedBox(height: 16.h),
            _buildTranslationSection(),
            if (bubble?.furigana != null && bubble!.furigana!.isNotEmpty) ...[
              SizedBox(height: 20.h),
              _buildWordChips(),
            ],
            SizedBox(height: 20.h),
            _buildActions(),
          ],
        ],
      ),
    );
  }

  Widget _buildHeader(int pageIndex) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
          decoration: BoxDecoration(
            color: AppColors.lavender.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.auto_awesome, size: 22.sp, color: AppColors.lavender),
              SizedBox(width: 5.w),
              Text(
                'MANGA-OCR',
                style: Style().latin(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.lavender,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        Text(
          'Page ${pageIndex + 1}',
          style: Style().latin(fontSize: 26.sp, color: AppColors.textMuted),
        ),
      ],
    );
  }

  Widget _buildJpText() {
    final furigana = bubble?.furigana;
    if (furigana == null || furigana.isEmpty) {
      return Text(
        bubble!.rawText,
        style: Style().jp(fontSize: 56.sp, fontWeight: FontWeight.w700),
      );
    }
    return _FuriganaLine(tokens: furigana);
  }

  Widget _buildTranslationSection() {
    if (isTranslating) {
      return Row(
        children: [
          SizedBox(
            width: 18.sp,
            height: 18.sp,
            child: const CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.lavender,
            ),
          ),
          SizedBox(width: 10.w),
          Text(
            'Menganalisis...',
            style: Style().latin(fontSize: 32.sp, color: AppColors.textMuted),
          ),
        ],
      );
    }

    final translation = bubble?.translation;
    final contextNote = bubble?.contextNote;

    if (translation == null) {
      return Text(
        'Tap lagi untuk terjemahan AI',
        style: Style().latin(fontSize: 30.sp, color: AppColors.textDim),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: AppColors.surfaceHi,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.line),
              ),
              child: Text(
                'ID · OpenRouter · Haiku',
                style: Style().latin(
                  fontSize: 22.sp,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Text(
          '"$translation"',
          style: Style().latin(
            fontSize: 48.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
            height: 1.3,
          ),
        ),
        if (contextNote != null && contextNote.isNotEmpty) ...[
          SizedBox(height: 6.h),
          Text(
            contextNote,
            style: Style().latin(
              fontSize: 28.sp,
              color: AppColors.textMuted,
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildWordChips() {
    final furigana = bubble!.furigana!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: furigana.map((t) => _WordChip(token: t)).toList(),
      ),
    );
  }

  Widget _buildActions() {
    final saveCount = bubble?.furigana
            ?.where((t) =>
                t.jlptLevel != null &&
                _isKanji(t.surface))
            .length ??
        0;

    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.volume_up, size: 18.sp, color: AppColors.text),
            label: Text(
              'Listen',
              style: Style().latin(fontSize: 34.sp, fontWeight: FontWeight.w600),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.text,
              side: const BorderSide(color: AppColors.line),
              padding: EdgeInsets.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: saveCount > 0 ? () {} : null,
            icon: Icon(Icons.bookmark_add, size: 18.sp, color: AppColors.bg),
            label: Text(
              saveCount > 0 ? 'Save $saveCount words' : 'Save words',
              style: Style().latin(
                fontSize: 34.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.bg,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lavender,
              disabledBackgroundColor: AppColors.surfaceHi,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceHi,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.line),
          ),
          child: IconButton(
            icon: Icon(Icons.auto_awesome, size: 22.sp, color: AppColors.lavender),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  bool _isKanji(String s) =>
      s.runes.any((r) => r >= 0x4E00 && r <= 0x9FFF);
}

class _FuriganaLine extends StatelessWidget {
  final List<FuriganaToken> tokens;
  const _FuriganaLine({required this.tokens});

  bool _needsFurigana(String surface) =>
      surface.runes.any((r) => r >= 0x4E00 && r <= 0x9FFF);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.end,
      spacing: 1,
      children: tokens.map((t) {
        if (!_needsFurigana(t.surface) || t.reading.isEmpty || t.reading == t.surface) {
          return Text(t.surface, style: Style().jp(fontSize: 56.sp, fontWeight: FontWeight.w700));
        }
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              t.reading,
              style: Style().jp(fontSize: 22.sp, color: AppColors.lavender, height: 1.2),
            ),
            Text(t.surface, style: Style().jp(fontSize: 56.sp, fontWeight: FontWeight.w700)),
          ],
        );
      }).toList(),
    );
  }
}

class _WordChip extends StatelessWidget {
  final FuriganaToken token;
  const _WordChip({required this.token});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 8.w),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (token.reading.isNotEmpty && token.reading != token.surface)
            Text(
              token.reading,
              style: Style().jp(fontSize: 22.sp, color: AppColors.lavender, height: 1.2),
            ),
          Text(
            token.surface,
            style: Style().jp(fontSize: 38.sp, fontWeight: FontWeight.w700),
          ),
          if (token.meaning != null && token.meaning!.isNotEmpty)
            Text(
              token.meaning!,
              style: Style().latin(fontSize: 22.sp, color: AppColors.textMuted),
            ),
          if (token.grammarRole != null)
            Text(
              token.grammarRole!,
              style: Style().latin(
                fontSize: 20.sp,
                color: AppColors.textDim,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}
