part of 'vocab_sensei_screen.dart';

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 54.w,
            height: 54.h,
            child: CircularProgressIndicator(
              color: AppColors.lavender,
              strokeWidth: 3,
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'Sensei Yuki sedang merenung...',
            style: Style().latin(
              fontSize: 22.sp,
              color: AppColors.lavender,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off_rounded, size: 64.sp, color: Colors.redAccent),
            SizedBox(height: 16.h),
            Text(
              'Gagal Memuat Penjelasan',
              style: Style().latin(
                fontSize: 32.sp,
                fontWeight: FontWeight.w800,
                color: Colors.redAccent,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              message,
              style: Style().latin(fontSize: 18.sp, color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lavender,
                padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                'Coba Lagi',
                style: Style().latin(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.bg,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final String word;

  const _TopBar({required this.word});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Row(
        children: [
          _SquareButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onTap: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  word,
                  style: Style().jp(
                    fontSize: 42.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'SENSEI EXPLAINED',
                  style: Style().latin(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.lavender,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          // AI Pill
          Container(
            height: 62.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: AppColors.lavender,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.auto_awesome_rounded,
                  size: 32.sp,
                  color: AppColors.bg,
                ),
                SizedBox(width: 6.w),
                Text(
                  'AI',
                  style: Style().latin(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w900,
                    color: AppColors.bg,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final VocabEntry entry;
  final bool isPictograph;

  const _Hero({required this.entry, required this.isPictograph});

  @override
  Widget build(BuildContext context) {
    final word = entry.kanji ?? entry.kana;
    return AppCard(
      padding: EdgeInsets.all(24.w),
      borderRadius: 18,
      border: Border.all(color: AppColors.lavender.withValues(alpha: 0.25)),
      child: Row(
        children: [
          Container(
            width: 110.w,
            height: 110.h,
            decoration: BoxDecoration(
              color: AppColors.lavender.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(
              word,
              style: Style().jp(
                fontSize: word.length > 2 ? 32.sp : 52.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.lavender,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(width: 24.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.meaningId,
                  style: Style().latin(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  '${entry.kana} · ${entry.romaji}',
                  style: Style().jp(
                    fontSize: 22.sp,
                    color: AppColors.textMuted,
                  ),
                ),
                SizedBox(height: 12.h),
                Wrap(
                  spacing: 10.w,
                  runSpacing: 8.h,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    AppPill(
                      text: entry.jlptLevel ?? 'COMMON',
                      color: AppColors.surface,
                      textColor: AppColors.text,
                      fontSize: 18.sp,
                    ),
                    AppPill(
                      text: entry.category,
                      color: AppColors.lavender.withValues(alpha: 0.18),
                      textColor: AppColors.lavender,
                      fontSize: 18.sp,
                    ),
                    if (isPictograph)
                      AppPill(
                        text: 'PIKTOGRAF',
                        color: const Color(0xFF1E2D4A),
                        textColor: const Color(0xFF6FB8FF),
                        fontSize: 18.sp,
                      ),
                    if (entry.kanji != null)
                      Text(
                        '${entry.kanji!.length * 5 + 3} strokes',
                        style: Style().latin(
                          fontSize: 18.sp,
                          color: AppColors.textMuted,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SenseiMessage extends StatelessWidget {
  final VocabEntry entry;
  final String? haiku;
  final String? firstKanji;
  final bool isFromCache;

  const _SenseiMessage({
    required this.entry,
    this.haiku,
    this.firstKanji,
    required this.isFromCache,
  });

  @override
  Widget build(BuildContext context) {
    final word = entry.kanji ?? entry.kana;
    final String explanationText =
        haiku ??
        (firstKanji != null
            ? '$word termasuk kanji gabungan ide (会意文字) — terbentuk dari dua bagian yang masing-masing punya arti, lalu digabung jadi makna baru.'
            : '$word adalah kata kosa kata asli Jepang (Hiragana/Kana) yang memiliki penjelasan logis dan dipakai luas dalam berbagai percakapan formal maupun informal.');

    return AppCard(
      margin: EdgeInsets.only(top: 24.h),
      padding: EdgeInsets.all(24.w),
      color: AppColors.lavender.withValues(alpha: 0.08),
      borderRadius: 18,
      border: Border.all(color: AppColors.lavender.withValues(alpha: 0.22)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 62.w,
            height: 62.h,
            decoration: BoxDecoration(
              color: AppColors.surfaceHi,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.lavender.withValues(alpha: 0.45),
                width: 2,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              '先',
              style: Style().jp(fontSize: 26.sp, color: AppColors.lavender),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'SENSEI INTRO',
                      style: Style().latin(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.lavender,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: isFromCache
                            ? const Color(0xFF132F23)
                            : const Color(0xFF281E3D),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isFromCache
                              ? const Color(0xFF2E6B53)
                              : AppColors.lavender.withValues(alpha: 0.35),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        isFromCache ? 'Cached 2 hari lalu' : 'Cached baru saja',
                        style: Style().latin(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          color: isFromCache
                              ? const Color(0xFF5BF7BA)
                              : AppColors.lavender,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  explanationText,
                  style: Style().latin(
                    fontSize: 32.sp,
                    color: AppColors.text,
                    height: 1.65,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LocalKanjiLoadingCard extends StatelessWidget {
  final String kanji;

  const _LocalKanjiLoadingCard({required this.kanji});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
      borderRadius: 18,
      border: Border.all(color: AppColors.lavender.withValues(alpha: 0.15)),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 44.w,
              height: 44.h,
              child: CircularProgressIndicator(
                color: AppColors.lavender,
                strokeWidth: 2.5,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Menanyakan detail Kanji $kanji ke Sensei Yuki...',
              style: Style().latin(
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.lavender,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _LocalKanjiErrorCard extends StatelessWidget {
  final String kanji;
  final String message;
  final VoidCallback onRetry;

  const _LocalKanjiErrorCard({
    required this.kanji,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 28.h),
      borderRadius: 18,
      border: Border.all(color: Colors.redAccent.withValues(alpha: 0.25)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.warning_amber_rounded, size: 48.sp, color: Colors.redAccent),
          SizedBox(height: 12.h),
          Text(
            'Gagal memuat detail Kanji $kanji',
            style: Style().latin(
              fontSize: 26.sp,
              fontWeight: FontWeight.w800,
              color: Colors.redAccent,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            message,
            style: Style().latin(fontSize: 18.sp, color: AppColors.textMuted),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 18.h),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: Icon(Icons.refresh_rounded, size: 24.sp, color: AppColors.bg),
            label: Text(
              'Coba Lagi',
              style: Style().latin(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.bg,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lavender,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            ),
          ),
        ],
      ),
    );
  }
}

