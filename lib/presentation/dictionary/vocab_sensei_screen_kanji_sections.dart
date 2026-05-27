part of 'vocab_sensei_screen.dart';

class _KanjiEvolutionTimelineCard extends StatelessWidget {
  final String kanji;
  final VocabSenseiExplanation? explanation;

  const _KanjiEvolutionTimelineCard({
    required this.kanji,
    required this.explanation,
  });

  @override
  Widget build(BuildContext context) {
    final String oracleChar =
        explanation?.timelineOracleChar ?? (kanji == '車' ? '⊞' : '⊙');
    final String oracleDesc =
        explanation?.timelineOracleDesc ??
        (kanji == '車'
            ? 'Kereta perang beroda Dinasti Shang dilihat dari atas dengan poros tengah.'
            : 'Gambar representasi awal diukir pada cangkang kura-kura/tulang ramalan.');

    final String bronzeChar =
        explanation?.timelineBronzeChar ?? (kanji == '車' ? '⌬' : '☉');
    final String bronzeDesc =
        explanation?.timelineBronzeDesc ??
        (kanji == '車'
            ? 'Kedua roda disederhanakan menjadi bentuk bulat/heksagonal agar lebih mudah dipahat.'
            : 'Bentuk gambar yang disederhanakan untuk prasasti perunggu ritual.');

    final String sealChar =
        explanation?.timelineSealChar ?? (kanji == '車' ? '車' : kanji);
    final String sealDesc =
        explanation?.timelineSealDesc ??
        (kanji == '車'
            ? 'Bentuk menjadi persegi panjang vertikal yang ramping di bawah standardisasi Dinasti Qin.'
            : 'Standardisasi bentuk menjadi melengkung simetris yang ramping.');

    final String modernChar =
        explanation?.timelineModernChar ?? (kanji == '車' ? '車' : kanji);
    final String modernDesc =
        explanation?.timelineModernDesc ??
        (kanji == '車'
            ? 'Karakter kuas modern dengan tujuh guratan yang kita gunakan hari ini.'
            : 'Bentuk karakter modern dengan guratan standar tulisan tangan.');

    final eras = [
      _EvolutionEraData(
        era: '甲骨文',
        year: '~1200 BCE',
        script: 'Oracle Bone',
        char: oracleChar,
        desc: oracleDesc,
        color: const Color(0xFFF7A0A0),
      ),
      _EvolutionEraData(
        era: '金文',
        year: '~900 BCE',
        script: 'Bronze Script',
        char: bronzeChar,
        desc: bronzeDesc,
        color: const Color(0xFF8CCCF5),
      ),
      _EvolutionEraData(
        era: '篆書',
        year: '~200 BCE',
        script: 'Seal Script',
        char: sealChar,
        desc: sealDesc,
        isCustomFont: true,
        color: AppColors.lavender,
      ),
      _EvolutionEraData(
        era: '楷書',
        year: 'Modern',
        script: 'Standard Script',
        char: modernChar,
        desc: modernDesc,
        color: AppColors.mint,
      ),
    ];

    return AppCard(
      padding: EdgeInsets.all(24.w),
      color: const Color(0xFF131924),
      borderRadius: 18,
      border: Border.all(color: AppColors.lavender.withValues(alpha: 0.15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < eras.length; i++) ...[
            if (i > 0) SizedBox(height: 20.h),
            _TimelineRow(data: eras[i], isLast: i == eras.length - 1),
          ],
        ],
      ),
    );
  }
}

class _ReadingComparisonCard extends StatelessWidget {
  final VocabSenseiExplanation? explanation;
  final String kanji;

  const _ReadingComparisonCard({
    required this.explanation,
    required this.kanji,
  });

  @override
  Widget build(BuildContext context) {
    final String onyomiTitle =
        explanation?.readingOnyomiTitle ??
        (kanji == '車' ? 'シャ (On\'yomi)' : 'On\'yomi');
    final String onyomiBody =
        explanation?.readingOnyomiBody ??
        (kanji == '車'
            ? 'Dipakai untuk kata gabungan (Jukugo).\n\nContoh:\n• 電車 (densha) - kereta listrik\n• 自転車 (jitensha) - sepeda'
            : 'Digunakan saat kanji bergabung dengan kanji lain membentuk kata majemuk.');

    final String kunyomiTitle =
        explanation?.readingKunyomiTitle ??
        (kanji == '車' ? 'くるま (Kun\'yomi)' : 'Kun\'yomi');
    final String kunyomiBody =
        explanation?.readingKunyomiBody ??
        (kanji == '車'
            ? 'Dipakai saat karakter berdiri sendiri.\n\nContoh:\n• 車 (kuruma) - mobil\n• 新車 (shinsha) - mobil baru (gabungan khusus)'
            : 'Digunakan saat kanji berdiri sendiri sebagai kosa kata mandiri.');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: AppCard(
            padding: EdgeInsets.all(18.w),
            color: const Color(0xFF132038),
            borderRadius: 6,
            border: Border.all(color: const Color(0xFF1F3D68)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E3C72).withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    onyomiTitle,
                    style: Style().jp(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF7EBCFF),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  onyomiBody,
                  style: Style().latin(
                    fontSize: 30.sp,
                    color: AppColors.text,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: AppCard(
            padding: EdgeInsets.all(18.w),
            color: const Color(0xFF11261E),
            borderRadius: 6,
            border: Border.all(color: const Color(0xFF1D4A39)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1D5A47).withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    kunyomiTitle,
                    style: Style().jp(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF5CF3BA),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  kunyomiBody,
                  style: Style().latin(
                    fontSize: 30.sp,
                    color: AppColors.text,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HistoricalStoryCard extends StatelessWidget {
  final VocabSenseiExplanation? explanation;
  final String kanji;

  const _HistoricalStoryCard({required this.explanation, required this.kanji});

  @override
  Widget build(BuildContext context) {
    final String story =
        explanation?.historicalStory ??
        (kanji == '車'
            ? 'Kanji ini awalnya adalah gambar kereta perang kuno Dinasti Shang dilihat dari atas. Dua roda di samping kiri-kanan disederhanakan menjadi garis horizontal di atas dan bawah, sedangkan badan kereta serta porosnya digambarkan di bagian tengah. Seiring waktu, bentuk roda bulat ini disederhanakan menjadi garis lurus vertikal dan horizontal.'
            : 'Kanji ini merepresentasikan piktograf alamiah yang digambar oleh leluhur dengan meniru bentuk objek di dunia nyata.');

    return AppCard(
      padding: EdgeInsets.all(24.w),
      color: AppColors.surface,
      borderRadius: 18,
      border: Border.all(color: AppColors.line),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('🏯', style: Style().jp(fontSize: 34.sp)),
              SizedBox(width: 10.w),
              Text(
                'Cerita di Balik Kanji',
                style: Style().latin(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            story,
            style: Style().latin(
              fontSize: 30.sp,
              color: AppColors.textMuted,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompoundsListCard extends StatelessWidget {
  final List<VocabSenseiCompound>? compounds;
  final String kanji;

  const _CompoundsListCard({required this.compounds, required this.kanji});

  @override
  Widget build(BuildContext context) {
    final List<VocabSenseiCompound> items =
        compounds ??
        (kanji == '車'
            ? const [
                VocabSenseiCompound(
                  word: '電車',
                  kana: 'でんしゃ (densha)',
                  meaning: 'Kereta listrik',
                  readingPill: 'sha',
                ),
                VocabSenseiCompound(
                  word: '自転車',
                  kana: 'じてんしゃ (jitensha)',
                  meaning: 'Sepeda',
                  readingPill: 'sha',
                ),
                VocabSenseiCompound(
                  word: '車椅子',
                  kana: 'くるまいす (kurumaisu)',
                  meaning: 'Kursi roda',
                  readingPill: 'kuruma',
                ),
                VocabSenseiCompound(
                  word: '車内',
                  kana: 'しゃない (shanai)',
                  meaning: 'Di dalam mobil/kereta',
                  readingPill: 'sha',
                ),
              ]
            : []);

    if (items.isEmpty) return const SizedBox.shrink();

    return AppCard(
      padding: EdgeInsets.all(20.w),
      color: AppColors.surface,
      borderRadius: 18,
      border: Border.all(color: AppColors.line),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) Divider(color: AppColors.line, height: 24.h),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.bg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Text(
                    items[i].word,
                    style: Style().jp(
                      fontSize: 34.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        items[i].kana,
                        style: Style().jp(
                          fontSize: 30.sp,
                          color: AppColors.textMuted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        items[i].meaning,
                        style: Style().latin(
                          fontSize: 34.sp,
                          color: AppColors.text,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: items[i].readingPill.toLowerCase() == 'sha'
                        ? const Color(0xFF1C2F4D)
                        : const Color(0xFF133629),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: items[i].readingPill.toLowerCase() == 'sha'
                          ? const Color(0xFF3F649B)
                          : const Color(0xFF2E6B53),
                    ),
                  ),
                  child: Text(
                    items[i].readingPill.toUpperCase(),
                    style: Style().latin(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w900,
                      color: items[i].readingPill.toLowerCase() == 'sha'
                          ? const Color(0xFF7CB8FF)
                          : const Color(0xFF5BF7BA),
                    ),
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

