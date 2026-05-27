import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/quiz/quiz_generator_cubit.dart';
import 'package:my_japan_tools/bloc/quiz/quiz_generator_state.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/routing/route.gr.dart';

@RoutePage()
class QuizGeneratorScreen extends StatefulWidget {
  const QuizGeneratorScreen({super.key});

  @override
  State<QuizGeneratorScreen> createState() => _QuizGeneratorScreenState();
}

class _QuizGeneratorScreenState extends State<QuizGeneratorScreen> {
  late final QuizGeneratorCubit _cubit;

  // ---- Selections ----
  Set<String> _selectedTopics = {'mixed'}; // multi-select
  final Set<String> _selectedModes = {'multiple_choice'}; // multi-select
  String _selectedLevel = 'N5';
  int _selectedCount = 10;

  static const _topics = [
    {'id': 'mixed', 'jp': '全部', 'en': 'Mixed', 'sub': 'Semua topik'},
    {'id': 'hiragana', 'jp': 'ひらがな', 'en': 'Hiragana', 'sub': 'Baca & tulis'},
    {'id': 'katakana', 'jp': 'カタカナ', 'en': 'Katakana', 'sub': 'Baca & tulis'},
    {'id': 'kanji', 'jp': '漢字', 'en': 'Kanji', 'sub': 'Arti & baca'},
    {'id': 'kosakata', 'jp': '語彙', 'en': 'Kosakata', 'sub': 'Kosa kata'},
    {'id': 'bunpou', 'jp': '文法', 'en': 'Grammar', 'sub': 'Tata bahasa'},
    {'id': 'kaiwa', 'jp': '会話', 'en': 'Kaiwa', 'sub': 'Percakapan'},
    {'id': 'listening', 'jp': '聴く', 'en': 'Listening', 'sub': 'Mendengarkan'},
  ];

  static const _modes = [
    {
      'id': 'multiple_choice',
      'icon': Icons.quiz_rounded,
      'label': 'Pilihan ganda',
      'color': AppColors.lavender,
    },
    {
      'id': 'translation',
      'icon': Icons.translate_rounded,
      'label': 'Terjemahan',
      'color': AppColors.blue,
    },
    {
      'id': 'kana_to_romaji',
      'icon': Icons.abc_rounded,
      'label': 'Kana → Romaji',
      'color': AppColors.mint,
    },
    {
      'id': 'fill_blank',
      'icon': Icons.edit_rounded,
      'label': 'Isi jawaban',
      'color': AppColors.coral,
    },
    {
      'id': 'listening',
      'icon': Icons.headset_mic_rounded,
      'label': 'Listening',
      'color': AppColors.blue,
    },
    {
      'id': 'matching',
      'icon': Icons.compare_arrows_rounded,
      'label': 'Mencocokkan',
      'color': AppColors.mint,
    },
    {
      'id': 'drawing',
      'icon': Icons.brush_rounded,
      'label': 'Tulis kanji',
      'color': AppColors.coral,
    },
    {
      'id': 'dokkai',
      'icon': Icons.menu_book_rounded,
      'label': 'Dokkai (読解)',
      'color': AppColors.blue,
    },
  ];

  static const _levels = ['N5', 'N4', 'N3'];

  @override
  void initState() {
    super.initState();
    _cubit = inject<QuizGeneratorCubit>();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  void _toggleTopic(String id) {
    setState(() {
      if (id == 'mixed') {
        _selectedTopics = {'mixed'};
        return;
      }
      _selectedTopics.remove('mixed');
      if (_selectedTopics.contains(id)) {
        _selectedTopics.remove(id);
        if (_selectedTopics.isEmpty) _selectedTopics = {'mixed'};
      } else {
        _selectedTopics.add(id);
      }
    });
  }

  void _toggleMode(String id) {
    setState(() {
      if (_selectedModes.contains(id)) {
        if (_selectedModes.length > 1) _selectedModes.remove(id);
      } else {
        _selectedModes.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocListener<QuizGeneratorCubit, QuizGeneratorState>(
        listener: (context, state) {
          state.whenOrNull(
            success: (questions, level) {
              final category = _selectedTopics.contains('mixed')
                  ? 'Mixed'
                  : _selectedTopics.join(', ');
              context.router.push(
                QuizRoute(questions: questions, category: category),
              );
            },
            failure: (msg) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.coral,
                  content: Text(
                    msg,
                    style: Style().latin(fontSize: 13, color: Colors.white),
                  ),
                ),
              );
            },
          );
        },
        child: Scaffold(
          backgroundColor: AppColors.bg,
          body: SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      _buildHeroSummary(),
                      const SizedBox(height: 28),
                      _buildSectionTitle("Level JLPT"),
                      const SizedBox(height: 12),
                      _buildLevelPicker(),
                      const SizedBox(height: 28),
                      _buildSectionTitle("Topik (pilih bebas)"),
                      const SizedBox(height: 12),
                      _buildTopicGrid(),
                      const SizedBox(height: 28),
                      _buildSectionTitle("Mode soal (bisa lebih dari satu)"),
                      const SizedBox(height: 12),
                      _buildModeList(),
                      const SizedBox(height: 28),
                      _buildSectionTitle("Jumlah soal"),
                      const SizedBox(height: 12),
                      _buildLengthSlider(),
                    ],
                  ),
                ),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(width: 40),
          Column(
            children: [
              Text(
                "NEW SESSION",
                style: Style().latin(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted,
                  letterSpacing: 1,
                ),
              ),
              Text(
                "AI Quiz",
                style: Style().latin(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const AppPill(
            text: "AI",
            color: AppColors.lavender,
            icon: Icons.auto_awesome_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSummary() {
    return AppCard(
      color: AppColors.lavender.withValues(alpha: 0.08),
      border: Border.all(color: AppColors.lavender.withValues(alpha: 0.2)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "今日のクイズ",
            style: Style().jp(fontSize: 24, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 6),
          Text(
            "AI akan membuat soal berdasarkan pilihan topik dan mode yang kamu pilih.",
            style: Style().latin(
              fontSize: 13,
              color: AppColors.textMuted,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStatItem(_selectedCount.toString(), "SOAL"),
              _buildDivider(),
              _buildStatItem("~${(_selectedCount * 0.5).toInt()}m", "EST."),
              _buildDivider(),
              _buildStatItem(
                "+${_selectedCount * 4} XP",
                "REWARD",
                color: AppColors.mint,
              ),
              _buildDivider(),
              _buildStatItem(
                _selectedLevel,
                "LEVEL",
                color: AppColors.lavender,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String val, String label, {Color? color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          val,
          style: Style().latin(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(
          label,
          style: Style().latin(
            fontSize: 9,
            color: AppColors.textMuted,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 24,
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      color: AppColors.line,
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Style().latin(
        fontSize: 13,
        fontWeight: FontWeight.bold,
        color: AppColors.textDim,
        letterSpacing: 0.3,
      ),
    );
  }

  // ---- Level ----
  Widget _buildLevelPicker() {
    return Row(
      children: _levels.map((lv) {
        final on = _selectedLevel == lv;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedLevel = lv),
            child: Container(
              margin: EdgeInsets.only(right: lv != _levels.last ? 8 : 0),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: on ? AppColors.lavender : AppColors.surfaceLo,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: on ? AppColors.lavender : AppColors.line,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                lv,
                style: Style().latin(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: on ? AppColors.bg : AppColors.text,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ---- Topics: multi-select grid ----
  Widget _buildTopicGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      mainAxisSpacing: 10,
      crossAxisSpacing: 8,
      childAspectRatio: 0.8,
      children: _topics.map((tp) {
        final id = tp['id'] as String;
        final on = _selectedTopics.contains(id);
        return GestureDetector(
          onTap: () => _toggleTopic(id),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            decoration: BoxDecoration(
              color: on
                  ? AppColors.lavender.withValues(alpha: 0.12)
                  : AppColors.surfaceLo,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: on ? AppColors.lavender : AppColors.line,
                width: on ? 1.5 : 1,
              ),
            ),
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  tp['jp'] as String,
                  style: Style().jp(
                    fontSize: 18,
                    color: on ? AppColors.lavender : AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tp['en'] as String,
                  style: Style().latin(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: on ? AppColors.text : AppColors.textDim,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ---- Modes: multi-select list ----
  Widget _buildModeList() {
    return Column(
      children: _modes.map((m) {
        final id = m['id'] as String;
        final color = m['color'] as Color;
        final on = _selectedModes.contains(id);
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: GestureDetector(
            onTap: () => _toggleMode(id),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: on ? color.withValues(alpha: 0.08) : AppColors.surfaceLo,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: on ? color : AppColors.line,
                  width: on ? 1.5 : 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: on ? 0.18 : 0.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      m['icon'] as IconData,
                      color: on ? color : AppColors.textDim,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      m['label'] as String,
                      style: Style().latin(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: on ? AppColors.text : AppColors.textMuted,
                      ),
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: on ? color : Colors.transparent,
                      border: Border.all(
                        color: on ? color : AppColors.line,
                        width: 1.5,
                      ),
                    ),
                    child: on
                        ? Icon(
                            Icons.check_rounded,
                            size: AppSetting.setWidth(40),
                            color: AppColors.bg,
                          )
                        : null,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ---- Length slider ----
  Widget _buildLengthSlider() {
    return AppCard(
      child: Column(
        children: [
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppColors.lavender,
              inactiveTrackColor: AppColors.surfaceHi,
              thumbColor: AppColors.lavender,
              overlayColor: AppColors.lavender.withValues(alpha: 0.2),
            ),
            child: Slider(
              value: _selectedCount.toDouble(),
              min: 4,
              max: 20,
              divisions: 8,
              label: "$_selectedCount soal",
              onChanged: (val) => setState(() => _selectedCount = val.toInt()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Cepat · 4",
                  style: Style().latin(
                    fontSize: 10,
                    color: AppColors.textMuted,
                  ),
                ),
                Text(
                  "Standar · 10",
                  style: Style().latin(
                    fontSize: 10,
                    color: AppColors.textMuted,
                  ),
                ),
                Text(
                  "Panjang · 20",
                  style: Style().latin(
                    fontSize: 10,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---- Footer with generate button ----
  Widget _buildFooter() {
    return BlocBuilder<QuizGeneratorCubit, QuizGeneratorState>(
      builder: (context, state) {
        final isLoading = state is QuizGeneratorGenerating;
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: AppColors.bg,
            border: Border(top: BorderSide(color: AppColors.line)),
          ),
          child: GestureDetector(
            onTap: isLoading
                ? null
                : () {
                    // "speaking" shortcut – kalau hanya mode listening → speaking practice
                    final topics = _selectedTopics.contains('mixed')
                        ? <String>['all']
                        : _selectedTopics.toList();
                    _cubit.generate(
                      QuizGenerateParams(
                        topics: topics,
                        modes: _selectedModes,
                        level: _selectedLevel,
                        count: _selectedCount,
                      ),
                    );
                  },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 60,
              decoration: BoxDecoration(
                color: isLoading ? AppColors.surfaceHi : AppColors.lavender,
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: isLoading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          "Membuat soal…",
                          style: Style().latin(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Mulai quiz",
                          style: Style().latin(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.bg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.bg,
                          size: 20,
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}
