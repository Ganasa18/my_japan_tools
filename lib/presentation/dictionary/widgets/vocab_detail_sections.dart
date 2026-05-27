import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/core/database/database_helper.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/dictionary/vocab_sensei_screen.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class VocabSenseiSummary extends StatefulWidget {
  final VocabEntry entry;

  const VocabSenseiSummary({super.key, required this.entry});

  @override
  State<VocabSenseiSummary> createState() => _VocabSenseiSummaryState();
}

class _VocabSenseiSummaryState extends State<VocabSenseiSummary> {
  bool _isCached = false;
  bool _checking = true;

  @override
  void initState() {
    super.initState();
    _checkCacheStatus();
  }

  @override
  void didUpdateWidget(covariant VocabSenseiSummary oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entry.kanji != widget.entry.kanji ||
        oldWidget.entry.kana != widget.entry.kana) {
      _checkCacheStatus();
    }
  }

  Future<void> _checkCacheStatus() async {
    if (!mounted) return;
    setState(() => _checking = true);

    final word = widget.entry.kanji ?? widget.entry.kana;
    try {
      final dbHelper = inject<DatabaseHelper>();
      final cachedJson = await dbHelper.getVocabSenseiCache(word);
      if (mounted) {
        setState(() {
          _isCached = cachedJson != null;
          _checking = false;
        });
      }
    } catch (e) {
      debugPrint('Error checking cache in VocabSenseiSummary: $e');
      if (mounted) {
        setState(() => _checking = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final word = widget.entry.kanji ?? widget.entry.kana;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHead(
            title: 'Sensei explains',
            action: _isCached ? 'Tap to open' : 'Ready to analyze',
          ),
          InkWell(
            onTap: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => VocabSenseiScreen(entry: widget.entry),
                ),
              );
              // Refresh cache status when returning back
              _checkCacheStatus();
            },
            borderRadius: BorderRadius.circular(6),
            child: AppCard(
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 20.h),
              color: _isCached
                  ? AppColors.lavender.withValues(alpha: 0.08)
                  : AppColors.surfaceHi.withValues(alpha: 0.3),
              borderRadius: 6,
              border: Border.all(
                color: _isCached
                    ? AppColors.lavender.withValues(alpha: 0.35)
                    : AppColors.line.withValues(alpha: 0.8),
                width: 1.8,
              ),
              child: Row(
                children: [
                  _SenseiAvatar(cached: _isCached),
                  SizedBox(width: 18.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Penjelasan $word',
                                style: Style().latin(
                                  fontSize: 30.sp,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.text,
                                ),
                              ),
                            ),
                            if (_isCached) ...[
                              AppPill(
                                text: 'SUDAH DICACHE',
                                color: AppColors.mint.withValues(alpha: 0.18),
                                textColor: AppColors.mint,
                                fontSize: 16.sp,
                              ),
                            ] else ...[
                              AppPill(
                                text: 'BELUM DICACHE',
                                color: const Color(0xFF4A341E),
                                textColor: const Color(0xFFFFB259),
                                fontSize: 16.sp,
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          _isCached
                              ? 'Etimologi, nuansa kata, pola kalimat, dan pemakaian sehari-hari tersedia offline.'
                              : 'Belum pernah digenerate. Ketuk untuk menanyakan Sensei Yuki lewat AI.',
                          style: Style().latin(
                            fontSize: 24.sp,
                            color: _isCached
                                ? AppColors.textMuted
                                : AppColors.textMuted.withValues(alpha: 0.8),
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: _isCached
                          ? AppColors.lavender
                          : AppColors.surfaceHi,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _isCached ? Colors.transparent : AppColors.line,
                      ),
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 36.sp,
                      color: _isCached ? AppColors.bg : AppColors.textDim,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class VocabUsageSection extends StatelessWidget {
  final VocabEntry entry;

  const VocabUsageSection({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    final word = entry.kanji ?? entry.kana;
    final phrases = [
      _UsagePhrase(
        '$wordを使う',
        '${entry.kana}を つかう',
        'menggunakan kata $word',
        'umum',
      ),
      _UsagePhrase(
        '$wordが分かる',
        '${entry.kana}gа わかると',
        'memahami $word',
        'sering',
      ),
      _UsagePhrase(
        '$wordを覚える',
        '${entry.kana}gа おぼえる',
        'menghafal $word',
        'belajar',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHead(
          title: 'Penggunaan sehari-hari',
          action: '${phrases.length} phrases',
        ),
        AppCard(
          padding: EdgeInsets.zero,
          borderRadius: 18,
          child: Column(
            children: [
              for (var i = 0; i < phrases.length; i++)
                _UsageTile(phrase: phrases[i], isLast: i == phrases.length - 1),
            ],
          ),
        ),
      ],
    );
  }
}

class _UsageTile extends StatelessWidget {
  final _UsagePhrase phrase;
  final bool isLast;

  const _UsageTile({required this.phrase, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        border: Border(
          bottom: isLast
              ? BorderSide.none
              : const BorderSide(color: AppColors.line),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phrase.jp,
                  style: Style().jp(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  phrase.kana,
                  style: Style().jp(
                    fontSize: 24.sp,
                    color: AppColors.textMuted,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  phrase.meaning,
                  style: Style().latin(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 16.w),
          Column(
            children: [
              Container(
                width: 52.w,
                height: 52.h,
                decoration: BoxDecoration(
                  color: AppColors.blue.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.volume_up_rounded,
                  size: 24.sp,
                  color: AppColors.blue,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                phrase.badge.toUpperCase(),
                style: Style().latin(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDim,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHead extends StatelessWidget {
  final String title;
  final String? action;

  const _SectionHead({required this.title, this.action});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 28.h, 16.w, 12.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Style().latin(
                fontSize: 32.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),
          ),
          if (action != null)
            Text(
              action!,
              style: Style().latin(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textMuted,
              ),
            ),
        ],
      ),
    );
  }
}

class _SenseiAvatar extends StatelessWidget {
  final bool cached;

  const _SenseiAvatar({required this.cached});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 64.w,
          height: 64.h,
          decoration: BoxDecoration(
            color: cached ? AppColors.surfaceHi : AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(
              color: cached
                  ? AppColors.lavender.withValues(alpha: 0.6)
                  : AppColors.line.withValues(alpha: 0.6),
              width: 2.2,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            '先',
            style: Style().jp(
              fontSize: 30.sp,
              fontWeight: FontWeight.w700,
              color: cached ? AppColors.lavender : AppColors.textMuted,
            ),
          ),
        ),
        if (cached)
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 26.w,
              height: 26.h,
              decoration: const BoxDecoration(
                color: AppColors.mint,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.check_rounded,
                size: 16.sp,
                color: AppColors.bg,
              ),
            ),
          ),
      ],
    );
  }
}

class _UsagePhrase {
  final String jp;
  final String kana;
  final String meaning;
  final String badge;

  const _UsagePhrase(this.jp, this.kana, this.meaning, this.badge);
}
