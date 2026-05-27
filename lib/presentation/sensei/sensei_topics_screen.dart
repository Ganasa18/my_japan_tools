// lib/presentation/sensei/sensei_topics_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/sensei_avatar.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

@RoutePage()
class SenseiTopicsScreen extends StatefulWidget {
  const SenseiTopicsScreen({super.key});

  @override
  State<SenseiTopicsScreen> createState() => _SenseiTopicsScreenState();
}

// ── Learning mode ─────────────────────────────────────────────────

enum _LearningMode { kaiwa, bunpou, joshi }

// ── Data classes ──────────────────────────────────────────────────

class _Scenario {
  final String jp;
  final String en;
  final String sub;
  final Color tint;
  final IconData icon;
  final List<String> missions;
  const _Scenario(this.jp, this.en, this.sub, this.tint, this.icon, this.missions);
}

class _Topic {
  final String label;
  final String example;
  final String en;
  const _Topic(this.label, this.example, this.en);
}

// ── Static content ────────────────────────────────────────────────

const _scenarios = [
  _Scenario(
    'カフェで', 'Di Kafe', 'Pesan, minta menu, bayar',
    AppColors.mint, Icons.local_cafe_rounded,
    ['Tanya menu rekomendasi', 'Pesan minuman & makanan', 'Minta tagihan (お会計お願いします)'],
  ),
  _Scenario(
    '自己紹介', 'Perkenalan Diri', 'Nama, asal, pekerjaan, hobi',
    AppColors.lavender, Icons.person_rounded,
    ['Sebutkan nama & asal', 'Ceritakan pekerjaan/status', 'Ungkapkan 1 hobi'],
  ),
  _Scenario(
    '道を聞く', 'Tanya Jalan', 'Arah ke stasiun, lampu, kanan/kiri',
    AppColors.blue, Icons.map_rounded,
    ['Permisi dengan sopan (すみません)', 'Tanya lokasi tujuan', 'Konfirmasi arah (右/左ですか？)'],
  ),
  _Scenario(
    '友達と', 'Ngobrol dengan Teman', 'Bahasa santai, rencana akhir pekan',
    AppColors.coral, Icons.people_rounded,
    ['Tanya kabar (元気？)', 'Bahas rencana akhir pekan', 'Ajak hangout (いっしょに行こう！)'],
  ),
  _Scenario(
    'レストランで', 'Di Restoran', 'Pesan makanan, meja, tagihan',
    AppColors.mint, Icons.restaurant_rounded,
    ['Minta meja untuk N orang', 'Baca & pesan dari menu', 'Minta tagihan dan bayar'],
  ),
  _Scenario(
    '買い物', 'Belanja', 'Tanya harga, ukuran, warna',
    AppColors.lavender, Icons.shopping_bag_rounded,
    ['Tanya apakah ada ukuran/warna tertentu', 'Tanya harga (いくらですか)', 'Minta pembungkus kado'],
  ),
];

const _bunpouByLevel = {
  'N5': [
    _Topic('〜たい', 'たべたい・いきたい', 'Ingin melakukan ~'),
    _Topic('〜ましょう', 'いきましょう・たべましょう', 'Ayo ~'),
    _Topic('〜て-form', 'たべて・のんで', 'Bentuk Te (menghubungkan kalimat)'),
    _Topic('〜ている', 'たべている・はたらいている', 'Sedang ~ / Kebiasaan'),
    _Topic('〜ない-form', 'たべない・こない', 'Bentuk negatif biasa'),
    _Topic('〜ません', 'いきません・たべません', 'Negatif sopan'),
  ],
  'N4': [
    _Topic('〜てください', 'みてください・まってください', 'Tolong lakukan ~'),
    _Topic('〜たことがある', 'たべたことがある', 'Pernah melakukan ~'),
    _Topic('〜ないでください', 'はなさないでください', 'Tolong jangan ~'),
    _Topic('〜ようにする', 'まいにちれんしゅうするようにする', 'Berusaha untuk ~'),
    _Topic('〜てしまう', 'たべてしまった', 'Terlanjur / menyesal melakukan ~'),
    _Topic('〜そうだ', 'あめがふりそうだ', 'Kelihatannya / sepertinya ~'),
  ],
  'N3': [
    _Topic('〜ので', 'いそがしいので', 'Karena ~ (formal)'),
    _Topic('〜のに', 'べんきょうしたのに…', 'Padahal ~ (kontras/menyesal)'),
    _Topic('〜ながら', 'おんがくをきながら', 'Sambil ~'),
    _Topic('〜ようだ', 'かれはびょうきのようだ', 'Tampaknya ~'),
    _Topic('〜によると', 'てんきよほうによると', 'Menurut ~'),
    _Topic('〜はずだ', 'くるはずだ', 'Seharusnya ~'),
  ],
  'Auto': [
    _Topic('〜たい', 'たべたい', 'Ingin melakukan ~'),
    _Topic('〜て-form', 'たべて・のんで', 'Bentuk Te'),
    _Topic('〜ている', 'はたらいている', 'Sedang ~'),
  ],
};

const _joshiByLevel = {
  'N5': [
    _Topic('は vs が', '私は学生 / 猫が好き', 'Topic vs Subject marker'),
    _Topic('を', '本を読む・ごはんを食べる', 'Object marker'),
    _Topic('に', '学校に行く・3時に', 'Direction / Time marker'),
    _Topic('で', '電車で行く・公園で遊ぶ', 'Means / Place of action'),
    _Topic('へ', '東京へ行く', 'Direction (destination)'),
    _Topic('も', '私も・これも', 'Also / Too'),
  ],
  'N4': [
    _Topic('には', '東京には電車がある', 'Topic + destination'),
    _Topic('では', '学校では日本語を話す', 'In (context/place)'),
    _Topic('から / まで', '月曜から金曜まで', 'From ~ to ~'),
    _Topic('だけ', '一つだけ・ひとりだけ', 'Only ~'),
    _Topic('より', '電車よりバスが好き', 'More than ~'),
    _Topic('と', '友達と行く・猫と犬', 'With / And'),
  ],
  'N3': [
    _Topic('について', '日本について話す', 'About ~'),
    _Topic('において', '試験において重要だ', 'In / At (formal)'),
    _Topic('として', '先生として働く', 'As ~ (role)'),
    _Topic('にとって', '私にとって大切', 'For me / From my perspective'),
    _Topic('に対して', '質問に対して答える', 'Toward / Against ~'),
    _Topic('によって', '人によって違う', 'Depending on ~'),
  ],
  'Auto': [
    _Topic('は vs が', '私は学生 / 猫が好き', 'Topic vs Subject marker'),
    _Topic('に vs で', '学校に行く / 公園で遊ぶ', 'Direction vs Place of action'),
    _Topic('を', '本を読む', 'Object marker'),
  ],
};

// ── Screen ────────────────────────────────────────────────────────

class _SenseiTopicsScreenState extends State<SenseiTopicsScreen> {
  String _level = 'N5';
  _LearningMode _mode = _LearningMode.kaiwa;

  void _startScenario(String scenario) {
    context.pushRoute(SenseiChatRoute(scenario: scenario, level: _level));
  }

  void _startTopic(_Topic topic, String prefix) {
    final encoded = '$prefix::${topic.label}::$_level';
    context.pushRoute(SenseiChatRoute(scenario: encoded, level: _level));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                children: [
                  _buildHeroCard(),
                  const SizedBox(height: 24),
                  _buildLevelPicker(),
                  const SizedBox(height: 16),
                  _buildModeChips(),
                  const SizedBox(height: 24),
                  if (_mode == _LearningMode.kaiwa) ...[
                    _buildSectionLabel('Pilih skenario roleplay'),
                    const SizedBox(height: 12),
                    _buildScenarioGrid(),
                    const SizedBox(height: 20),
                    _buildFreeChat(),
                  ] else if (_mode == _LearningMode.bunpou) ...[
                    _buildSectionLabel('Drill tata bahasa — $_level'),
                    const SizedBox(height: 12),
                    _buildTopicList(_bunpouByLevel[_level] ?? [], 'bunpou'),
                  ] else ...[
                    _buildSectionLabel('Drill partikel — $_level'),
                    const SizedBox(height: 12),
                    _buildTopicList(_joshiByLevel[_level] ?? [], 'joshi'),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
            color: AppColors.text,
            onPressed: () => context.router.maybePop(),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CHAT BARU',
                  style: Style().latin(fontSize: 10, color: AppColors.textMuted, fontWeight: FontWeight.w700, letterSpacing: 1),
                ),
                Text(
                  'Sensei Chat',
                  style: Style().latin(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.lavender.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.auto_awesome, size: 12, color: AppColors.lavender),
                const SizedBox(width: 4),
                Text('AI', style: Style().latin(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.lavender)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    final modeLabel = switch (_mode) {
      _LearningMode.kaiwa  => 'Roleplay percakapan situasi nyata',
      _LearningMode.bunpou => 'Latihan pola tata bahasa terarah',
      _LearningMode.joshi  => 'Drill penggunaan partikel Jepang',
    };
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.lavender.withValues(alpha: 0.08),
        border: Border.all(color: AppColors.lavender.withValues(alpha: 0.20)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const SenseiAvatar(size: 60, ring: true),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('こんにちは！', style: Style().jp(fontSize: 18, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Text(
                  modeLabel,
                  style: Style().latin(fontSize: 12, color: AppColors.textMuted, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelPicker() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        children: ['N5', 'N4', 'N3', 'Auto'].map((l) {
          final active = _level == l;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _level = l),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: active ? AppColors.lavender : Colors.transparent,
                  borderRadius: BorderRadius.circular(99),
                ),
                alignment: Alignment.center,
                child: Text(
                  l,
                  style: Style().latin(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: active ? AppColors.bg : AppColors.textMuted,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildModeChips() {
    const modes = [
      (_LearningMode.kaiwa, 'Kaiwa', Icons.chat_bubble_outline_rounded, AppColors.coral),
      (_LearningMode.bunpou, 'Bunpou', Icons.auto_stories_rounded, AppColors.blue),
      (_LearningMode.joshi, 'Joshi', Icons.tag_rounded, AppColors.mint),
    ];
    return Row(
      children: modes.map((m) {
        final active = _mode == m.$1;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _mode = m.$1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: active ? m.$4.withValues(alpha: 0.14) : AppColors.surface,
                border: Border.all(
                  color: active ? m.$4.withValues(alpha: 0.55) : AppColors.line,
                  width: active ? 1.5 : 1,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Icon(m.$3, size: 18, color: active ? m.$4 : AppColors.textMuted),
                  const SizedBox(height: 4),
                  Text(
                    m.$2,
                    style: Style().latin(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: active ? m.$4 : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSectionLabel(String title) {
    return Text(title, style: Style().latin(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textMuted));
  }

  Widget _buildScenarioGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 0.95,
      children: _scenarios.map((s) => _ScenarioCard(scenario: s, onTap: () => _startScenario(s.jp))).toList(),
    );
  }

  Widget _buildTopicList(List<_Topic> topics, String prefix) {
    if (topics.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text('Topik untuk level ini segera hadir!', style: Style().latin(fontSize: 13, color: AppColors.textMuted)),
        ),
      );
    }
    final accentColor = prefix == 'joshi' ? AppColors.mint : AppColors.blue;
    return Column(
      children: topics.map((t) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          child: InkWell(
            onTap: () => _startTopic(t, prefix),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border.all(color: AppColors.line),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      t.label,
                      style: Style().jp(fontSize: 13, fontWeight: FontWeight.w700, color: accentColor),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.en, style: Style().latin(fontSize: 13, fontWeight: FontWeight.w600)),
                        Text(t.example, style: Style().jp(fontSize: 11.5, color: AppColors.textMuted)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 13, color: AppColors.textMuted),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFreeChat() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => _startScenario('Free conversation — any topic'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lavender,
          foregroundColor: AppColors.bg,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          elevation: 0,
        ),
        icon: const Icon(Icons.auto_awesome, size: 16),
        label: Text('Ngobrol bebas saja', style: Style().latin(fontSize: 14, fontWeight: FontWeight.w800)),
      ),
    );
  }
}

// ── Scenario card widget ──────────────────────────────────────────

class _ScenarioCard extends StatelessWidget {
  final _Scenario scenario;
  final VoidCallback onTap;
  const _ScenarioCard({required this.scenario, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: scenario.tint.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(scenario.icon, size: 18, color: scenario.tint),
            ),
            const Spacer(),
            Text(scenario.jp, style: Style().jp(fontSize: 17, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(scenario.en, style: Style().latin(fontSize: 12, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.checklist_rounded, size: 11, color: AppColors.textMuted),
                const SizedBox(width: 3),
                Text('${scenario.missions.length} misi', style: Style().latin(fontSize: 10.5, color: AppColors.textMuted)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
