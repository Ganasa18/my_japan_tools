import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/flashcard/flashcard_type.dart';
import 'package:my_japan_tools/domain/models/flashcard/flashcard_mode.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

@RoutePage()
class FlashcardSetupScreen extends StatefulWidget {
  const FlashcardSetupScreen({super.key});

  @override
  State<FlashcardSetupScreen> createState() => _FlashcardSetupScreenState();
}

class _FlashcardSetupScreenState extends State<FlashcardSetupScreen> {
  final Set<FlashcardType> _selectedTypes = {FlashcardType.hiragana};
  FlashcardMode _selectedMode = FlashcardMode.memorization;
  Set<String> _selectedLevels = {'N5'};
  int _selectedCount = 20;

  // vocab-specific options
  String _vocabLevel = 'Semua';
  String _vocabScript = 'mix';
  bool _showFurigana = true;

  final List<String> _levels = ['N5', 'N4', 'N3'];
  final List<int> _counts = [10, 20, 30, 50, 0];

  final List<String> _vocabLevels = ['Semua', 'N5', 'N4', 'N3'];
  final List<({String value, String label})> _vocabScripts = [
    (value: 'mix', label: 'Mix'),
    (value: 'hiragana', label: 'Hiragana'),
    (value: 'katakana', label: 'Katakana'),
    (value: 'kanji', label: 'Kanji'),
  ];

  bool get _hasVocab => _selectedTypes.contains(FlashcardType.vocabulary);
  bool get _hasKanji => _selectedTypes.contains(FlashcardType.kanji);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSetting.setWidth(20),
                  vertical: AppSetting.setHeight(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeroSummary(),
                    const SizedBox(height: 32),
                    _buildSectionTitle("Study Material"),
                    const SizedBox(height: 12),
                    _buildMultiTypeSelector(),
                    const SizedBox(height: 32),
                    _buildSectionTitle("Practice Mode"),
                    const SizedBox(height: 12),
                    _buildModeSelector(),

                    // — Kanji options —
                    if (_hasKanji) ...[
                      const SizedBox(height: 32),
                      _buildSectionTitle("Kanji JLPT Level"),
                      const SizedBox(height: 12),
                      _buildLevelSelector(),
                    ],

                    // — Vocabulary options —
                    if (_hasVocab) ...[
                      const SizedBox(height: 32),
                      _buildSectionTitle("Vocabulary Level"),
                      const SizedBox(height: 12),
                      _buildVocabLevelSelector(),
                      const SizedBox(height: 32),
                      _buildSectionTitle("Script Type"),
                      const SizedBox(height: 12),
                      _buildVocabScriptSelector(),
                      const SizedBox(height: 32),
                      _buildFuriganaToggle(),
                    ],

                    const SizedBox(height: 32),
                    _buildSectionTitle("Number of Cards"),
                    const SizedBox(height: 12),
                    _buildCountSelector(),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSetting.setWidth(25),
        AppSetting.setHeight(50),
        AppSetting.setWidth(16),
        AppSetting.setHeight(4),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onPressed: () => context.router.back(),
            size: AppSetting.setWidth(40),
          ),
          Column(
            children: [
              Text(
                "CONFIGURATION",
                style: Style().latin(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDim,
                  letterSpacing: 1,
                ),
              ),
              Text(
                "Flashcard Setup",
                style: Style().latin(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Space.w(40),
        ],
      ),
    );
  }

  Widget _buildHeroSummary() {
    return AppCard(
      padding: EdgeInsets.all(AppSetting.setWidth(20)),
      color: AppColors.mint.withValues(alpha: 0.08),
      border: Border.all(color: AppColors.mint.withValues(alpha: 0.2)),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(AppSetting.setWidth(30)),
            decoration: BoxDecoration(
              color: AppColors.mint.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.auto_awesome_rounded,
              color: AppColors.mint,
              size: AppSetting.setWidth(50),
            ),
          ),
          Space.w(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Pilih Materi",
                  style: Style().latin(
                    fontSize: AppSetting.setFontSize(40),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Sesuaikan sesi latihan kamu agar lebih efektif dan terfokus.",
                  style: Style().latin(
                    fontSize: AppSetting.setFontSize(35),
                    color: AppColors.textMuted,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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

  Widget _buildModeSelector() {
    return Column(
      children: [
        _modeItem(
          "Hafalan",
          "Flip kartu, ingat sendiri",
          FlashcardMode.memorization,
          Icons.layers_rounded,
        ),
        const SizedBox(height: 12),
        _modeItem(
          "Tebak Romaji",
          "Ketik jawaban romaji",
          FlashcardMode.quiz,
          Icons.keyboard_alt_rounded,
        ),
        const SizedBox(height: 12),
        _modeItem(
          "Pilihan Ganda",
          "Pilih jawaban A / B / C / D",
          FlashcardMode.multipleChoice,
          Icons.checklist_rounded,
        ),
      ],
    );
  }

  Widget _modeItem(
    String label,
    String sub,
    FlashcardMode mode,
    IconData icon,
  ) {
    final isSelected = _selectedMode == mode;
    return GestureDetector(
      onTap: () => setState(() => _selectedMode = mode),
      child: AppCard(
        color: isSelected
            ? AppColors.blue.withValues(alpha: 0.05)
            : AppColors.surfaceLo,
        border: Border.all(
          color: isSelected ? AppColors.blue : AppColors.line,
          width: 1.5,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppSetting.setWidth(16),
          vertical: AppSetting.setHeight(14),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(AppSetting.setWidth(8)),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.blue.withValues(alpha: 0.15)
                    : AppColors.surfaceHi,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppColors.blue : AppColors.textDim,
                size: AppSetting.setWidth(50),
              ),
            ),
            Space.w(14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Style().latin(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? AppColors.text : AppColors.textMuted,
                    ),
                  ),
                  Text(
                    sub,
                    style: Style().latin(fontSize: 11, color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: isSelected ? AppColors.blue : AppColors.line,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiTypeSelector() {
    return Column(
      children: [
        _typeCheckboxItem(
          "Hiragana",
          "Karakter dasar Jepang",
          FlashcardType.hiragana,
          Icons.abc_rounded,
        ),
        const SizedBox(height: 12),
        _typeCheckboxItem(
          "Katakana",
          "Karakter kata serapan",
          FlashcardType.katakana,
          Icons.translate_rounded,
        ),
        const SizedBox(height: 12),
        _typeCheckboxItem(
          "Kanji",
          "Karakter logografis",
          FlashcardType.kanji,
          Icons.menu_book_rounded,
        ),
        const SizedBox(height: 12),
        _typeCheckboxItem(
          "Vocabulary",
          "Kumpulan kata-kata",
          FlashcardType.vocabulary,
          Icons.collections_bookmark_rounded,
        ),
      ],
    );
  }

  Widget _typeCheckboxItem(
    String label,
    String sub,
    FlashcardType type,
    IconData icon,
  ) {
    final isSelected = _selectedTypes.contains(type);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            if (_selectedTypes.length > 1) _selectedTypes.remove(type);
          } else {
            _selectedTypes.add(type);
          }
        });
      },
      child: AppCard(
        color: isSelected
            ? AppColors.mint.withValues(alpha: 0.05)
            : AppColors.surfaceLo,
        border: Border.all(
          color: isSelected ? AppColors.mint : AppColors.line,
          width: 1.5,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppSetting.setWidth(16),
          vertical: AppSetting.setHeight(14),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(AppSetting.setWidth(50)),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.mint.withValues(alpha: 0.15)
                    : AppColors.surfaceHi,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppColors.mint : AppColors.textDim,
                size: AppSetting.setWidth(70),
              ),
            ),
            Space.w(14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Style().latin(
                      fontSize: AppSetting.setFontSize(35),
                      fontWeight: FontWeight.bold,
                      color: isSelected ? AppColors.text : AppColors.textMuted,
                    ),
                  ),
                  Text(
                    sub,
                    style: Style().latin(
                      fontSize: 11,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Checkbox(
              value: isSelected,
              activeColor: AppColors.mint,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              onChanged: (val) {
                if (val == null) return;
                setState(() {
                  if (val) {
                    _selectedTypes.add(type);
                  } else if (_selectedTypes.length > 1) {
                    _selectedTypes.remove(type);
                  }
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelSelector() {
    return Row(
      children: _levels.map((level) {
        final isSelected = _selectedLevels.contains(level);
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() {
              if (isSelected && _selectedLevels.length > 1) {
                _selectedLevels.remove(level);
              } else if (!isSelected) {
                _selectedLevels.add(level);
              }
            }),
            child: Container(
              margin: EdgeInsets.only(
                right: level != _levels.last ? AppSetting.setWidth(8) : 0,
              ),
              padding: EdgeInsets.symmetric(vertical: AppSetting.setHeight(12)),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.lavender : AppColors.surfaceLo,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.lavender : AppColors.line,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                level,
                style: Style().latin(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppColors.text,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildVocabLevelSelector() {
    return Row(
      children: _vocabLevels.map((level) {
        final isSelected = _vocabLevel == level;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _vocabLevel = level),
            child: Container(
              margin: EdgeInsets.only(
                right: level != _vocabLevels.last ? AppSetting.setWidth(8) : 0,
              ),
              padding: EdgeInsets.symmetric(vertical: AppSetting.setHeight(12)),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.blue : AppColors.surfaceLo,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.blue : AppColors.line,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                level,
                style: Style().latin(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppColors.text,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildVocabScriptSelector() {
    return Row(
      children: _vocabScripts.map((s) {
        final isSelected = _vocabScript == s.value;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _vocabScript = s.value),
            child: Container(
              margin: EdgeInsets.only(
                right: s != _vocabScripts.last ? AppSetting.setWidth(8) : 0,
              ),
              padding: EdgeInsets.symmetric(vertical: AppSetting.setHeight(12)),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.mint : AppColors.surfaceLo,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.mint : AppColors.line,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                s.label,
                style: Style().latin(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppColors.text,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFuriganaToggle() {
    return AppCard(
      color: AppColors.surfaceLo,
      padding: EdgeInsets.symmetric(
        horizontal: AppSetting.setWidth(16),
        vertical: AppSetting.setHeight(12),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(AppSetting.setWidth(8)),
            decoration: BoxDecoration(
              color: _showFurigana
                  ? AppColors.lavender.withValues(alpha: 0.15)
                  : AppColors.surfaceHi,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.text_fields_rounded,
              color: _showFurigana ? AppColors.lavender : AppColors.textDim,
              size: AppSetting.setWidth(70),
            ),
          ),
          Space.w(14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Furigana",
                  style: Style().latin(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Tampilkan bacaan di atas kanji",
                  style: Style().latin(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _showFurigana,
            activeThumbColor: AppColors.lavender,
            onChanged: (val) => setState(() => _showFurigana = val),
          ),
        ],
      ),
    );
  }

  Widget _buildCountSelector() {
    return Wrap(
      spacing: AppSetting.setWidth(10),
      runSpacing: AppSetting.setHeight(10),
      children: _counts.map((count) {
        final isSelected = _selectedCount == count;
        return GestureDetector(
          onTap: () => setState(() => _selectedCount = count),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSetting.setWidth(50),
              vertical: AppSetting.setHeight(20),
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.blue : AppColors.surfaceLo,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.blue : AppColors.line,
              ),
            ),
            child: Text(
              count == 0 ? "Semua" : count.toString(),
              style: Style().latin(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : AppColors.text,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSetting.setWidth(50),
        AppSetting.setHeight(20),
        AppSetting.setWidth(50),
        AppSetting.setHeight(52),
      ),
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.line, width: 1)),
      ),
      child: SizedBox(
        width: double.infinity,
        height: AppSetting.setHeight(140),
        child: ElevatedButton(
          onPressed: () {
            context.router.push(
              FlashcardRoute(
                typeStrings: _selectedTypes.map((e) => e.name).toList(),
                levels: _selectedLevels.toList(),
                limit: _selectedCount,
                mode: _selectedMode,
                showFurigana: _showFurigana,
                vocabLevel: _vocabLevel,
                vocabScript: _vocabScript,
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blue,
            foregroundColor: AppColors.bg,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Text(
            "Mulai Latihan",
            style: Style().latin(
              fontSize: AppSetting.setFontSize(45),
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
