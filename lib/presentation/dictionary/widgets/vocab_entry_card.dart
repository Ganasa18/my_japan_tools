import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class VocabEntryCard extends StatelessWidget {
  final VocabEntry entry;
  final VoidCallback? onTap;

  const VocabEntryCard({super.key, required this.entry, this.onTap});

  @override
  Widget build(BuildContext context) {
    final jp = entry.kanji?.isNotEmpty == true ? entry.kanji! : entry.kana;
    final kanaOnly = entry.kanji == null || entry.kanji == entry.kana;
    final tint = _partColor(entry);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AppCard(
        padding: EdgeInsets.zero,
        color: AppColors.surfaceHi,
        borderRadius: 14,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      jp,
                      style: Style().jp(
                        fontSize: 48.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text,
                        height: 1.2,
                      ),
                      softWrap: true,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    alignment: WrapAlignment.end,
                    children: [
                      AppPill(
                        text: (entry.jlptLevel ?? 'COMMON').toUpperCase(),
                        color: AppColors.lavender.withValues(alpha: 0.18),
                        textColor: AppColors.lavender,
                        fontSize: 24.sp,
                      ),
                      AppPill(
                        text: _partLabel(entry),
                        color: tint.withValues(alpha: 0.16),
                        textColor: tint,
                        fontSize: 24.sp,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!kanaOnly)
                          Wrap(
                            spacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                entry.kana,
                                style: Style().jp(
                                  fontSize: 36.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textMuted,
                                ),
                              ),
                              Text(
                                entry.romaji,
                                style: Style().latin(
                                  fontSize: 36.sp,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textDim,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ],
                          )
                        else
                          Text(
                            entry.romaji,
                            style: Style().latin(
                              fontSize: 32.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDim,
                              letterSpacing: 0.4,
                            ),
                          ),
                        const SizedBox(height: 6),
                        Text(
                          entry.meaningId,
                          style: Style().latin(
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.text,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String partOfSpeech(VocabEntry entry) {
    final cat = entry.category.toLowerCase();
    final meaning = entry.meaningId.toLowerCase();
    if (cat.contains('hiragana') || cat.contains('katakana')) return 'Kana';
    if (cat.contains('particle') || meaning.startsWith('p.')) return 'Particle';
    if (cat.contains('verb') || meaning.startsWith('v.')) return 'Verb';
    if (cat.contains('adjective') ||
        meaning.startsWith('adj.') ||
        meaning.startsWith('i-adj') ||
        meaning.startsWith('na-adj')) {
      return 'Adjective';
    }
    if (cat.contains('adverb') || meaning.startsWith('adv.')) return 'Adverb';
    if (cat.contains('noun') || meaning.startsWith('n.')) return 'Noun';
    if (cat.contains('daily') ||
        cat.contains('greeting') ||
        cat.contains('expression') ||
        meaning.startsWith('interj') ||
        meaning.startsWith('conj')) {
      return 'Expression';
    }
    return 'Noun';
  }

  String _partLabel(VocabEntry entry) => partOfSpeech(entry);

  Color _partColor(VocabEntry entry) {
    return switch (_partLabel(entry)) {
      'Verb' => AppColors.coral,
      'Adjective' => AppColors.blue,
      'Adverb' => AppColors.mint,
      'Particle' => AppColors.textMuted,
      'Expression' => AppColors.coral,
      'Kana' => AppColors.mint,
      _ => AppColors.lavender,
    };
  }
}
