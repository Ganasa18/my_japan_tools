import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_japan_tools/core/database/database_helper.dart';
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/asset_json_datasource.dart';
import 'package:my_japan_tools/presentation/dictionary/dictionary_navigation.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/vocab_detail_sections.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/vocab_hero_card.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/detail_examples_section.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/detail_kanji_info_section.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/detail_readings_section.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/detail_stroke_section.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/kanji_hero_card.dart';
import 'package:my_japan_tools/presentation/widgets/kanji_stroke_animator.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:path_provider/path_provider.dart';

@RoutePage()
class DictionaryDetailScreen extends StatefulWidget {
  final DictionaryEntry? kanjiEntry;
  final VocabEntry? vocabEntry;

  const DictionaryDetailScreen({super.key, this.kanjiEntry, this.vocabEntry});

  @override
  State<DictionaryDetailScreen> createState() => _DictionaryDetailScreenState();
}

class _DictionaryDetailScreenState extends State<DictionaryDetailScreen>
    with SingleTickerProviderStateMixin {
  final AssetJsonDataSource _assetDataSource = AssetJsonDataSource();
  final GlobalKey<KanjiStrokeAnimatorState> _animatorKey = GlobalKey();
  final ScrollController _scrollController = ScrollController();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // Current entry — changes when prev/next is tapped
  DictionaryEntry? _currentKanjiEntry;
  VocabEntry? _currentVocabEntry;

  // Navigation list (populated from DictionaryNavigation singleton)
  List<DictionaryEntry> _kanjiNavList = const [];
  int _kanjiNavIndex = 0;
  List<VocabEntry> _vocabNavList = const [];
  int _vocabNavIndex = 0;

  bool _hideFurigana = false;
  List<VocabEntry> _relatedVocab = [];

  late final AnimationController _flipController;
  late final Animation<double> _flipAnimation;
  bool _isFlipped = false;
  File? _mnemonicImage;
  bool _isLoadingImage = false;
  Map<String, dynamic>? _radicalMetadata;
  bool _isRememorizing = false;

  @override
  void initState() {
    super.initState();
    _currentKanjiEntry = widget.kanjiEntry;
    _currentVocabEntry = widget.vocabEntry;

    // Consume navigation list set by the calling screen
    if (DictionaryNavigation.kanjiList != null) {
      _kanjiNavList = DictionaryNavigation.kanjiList!;
      _kanjiNavIndex = DictionaryNavigation.kanjiIndex;
    }
    if (DictionaryNavigation.vocabList != null) {
      _vocabNavList = DictionaryNavigation.vocabList!;
      _vocabNavIndex = DictionaryNavigation.vocabIndex;
    }
    DictionaryNavigation.consume();

    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _flipAnimation = Tween<double>(begin: 0, end: pi).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOut),
    );

    if (_currentKanjiEntry != null) {
      _loadRelatedVocab(_currentKanjiEntry!.kanji);
      _loadMnemonicImage(_currentKanjiEntry!.kanji);
      _loadRadicalMetadata(_currentKanjiEntry!);
    }
    _checkRememorizeStatus();
  }

  @override
  void dispose() {
    _flipController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ── Data loading ──────────────────────────────────────────────────────────

  Future<void> _loadRelatedVocab(String kanjiChar) async {
    try {
      final data = await _assetDataSource.loadJsonListChunks(
        'assets/data/vocabulary',
      );
      final list = data
          .map(VocabEntry.fromJson)
          .where((v) => v.kanji != null && v.kanji!.contains(kanjiChar))
          .toList();
      if (mounted) setState(() => _relatedVocab = list);
    } catch (e) {
      debugPrint('Error loading related vocab: $e');
    }
  }

  Future<String> _getKanjiImageFolder() async {
    Directory? base;
    if (Platform.isAndroid) base = await getExternalStorageDirectory();
    base ??= await getApplicationDocumentsDirectory();
    final folder = Directory('${base.path}/kanji_mnemonic_images');
    if (!folder.existsSync()) folder.createSync(recursive: true);
    return folder.path;
  }

  Future<void> _loadMnemonicImage(String kanji) async {
    final folder = await _getKanjiImageFolder();
    final file = File('$folder/$kanji.webp');
    if (file.existsSync() && mounted) setState(() => _mnemonicImage = file);
  }

  Future<void> _loadRadicalMetadata(DictionaryEntry entry) async {
    try {
      final level = entry.level.toLowerCase();
      final raw = await rootBundle.loadString(
        'assets/data/kanji_mnemonics_$level.json',
      );
      final list = json.decode(raw) as List<dynamic>;
      final match = list.cast<Map<String, dynamic>>().firstWhere(
        (item) => item['kanji'] == entry.kanji,
        orElse: () => const <String, dynamic>{},
      );
      if (match.isNotEmpty && mounted) {
        setState(() => _radicalMetadata = match);
      }
    } catch (e) {
      debugPrint('Error loading radical metadata: $e');
    }
  }

  // ── Navigation ────────────────────────────────────────────────────────────

  Future<void> _navigateTo(int delta) async {
    if (_currentKanjiEntry != null) {
      final newIndex = _kanjiNavIndex + delta;
      if (newIndex < 0 || newIndex >= _kanjiNavList.length) return;
      final newEntry = _kanjiNavList[newIndex];
      _flipController.reset();
      setState(() {
        _kanjiNavIndex = newIndex;
        _currentKanjiEntry = newEntry;
        _isFlipped = false;
        _mnemonicImage = null;
        _radicalMetadata = null;
        _relatedVocab = [];
      });
      _scrollController.jumpTo(0);
      await Future.wait([
        _loadRelatedVocab(newEntry.kanji),
        _loadMnemonicImage(newEntry.kanji),
        _loadRadicalMetadata(newEntry),
      ]);
    } else if (_currentVocabEntry != null) {
      final newIndex = _vocabNavIndex + delta;
      if (newIndex < 0 || newIndex >= _vocabNavList.length) return;
      setState(() {
        _vocabNavIndex = newIndex;
        _currentVocabEntry = _vocabNavList[newIndex];
      });
      _scrollController.jumpTo(0);
    }
    _checkRememorizeStatus();
  }

  // ── Image actions ─────────────────────────────────────────────────────────

  Future<void> _pickAndSaveImage() async {
    final kanji = _currentKanjiEntry?.kanji;
    if (kanji == null) return;

    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    setState(() => _isLoadingImage = true);
    try {
      final folder = await _getKanjiImageFolder();
      final targetFile = File('$folder/$kanji.webp');

      final bytes = await FlutterImageCompress.compressWithFile(
        picked.path,
        format: CompressFormat.webp,
        quality: 82,
        minWidth: 1024,
        minHeight: 1024,
      );

      if (bytes != null) {
        await targetFile.writeAsBytes(bytes);
        if (mounted) setState(() => _mnemonicImage = targetFile);
      }
    } catch (e) {
      debugPrint('Error saving mnemonic image: $e');
    } finally {
      if (mounted) setState(() => _isLoadingImage = false);
    }
  }

  Future<void> _showFolderPathDialog() async {
    final folderPath = await _getKanjiImageFolder();
    if (!mounted) return;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(
              Icons.folder_open_rounded,
              color: AppColors.mint,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              'Folder Backup',
              style: Style().latin(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Semua gambar mnemonic tersimpan di:',
              style: Style().latin(fontSize: 12, color: AppColors.textDim),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surfaceHi,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.line),
              ),
              child: Text(
                folderPath,
                style: Style().latin(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.mint,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '• Backup: salin folder ini ke PC / Google Drive\n• Restore: salin kembali folder ke path yang sama, buka ulang app',
              style: Style().latin(
                fontSize: 11,
                color: AppColors.textMuted,
                height: 1.6,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              'OK',
              style: Style().latin(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.mint,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleFlip() {
    if (_isFlipped) {
      _flipController.reverse();
    } else {
      _flipController.forward();
    }
    setState(() => _isFlipped = !_isFlipped);
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final kanjiEntry = _currentKanjiEntry;
    final vocabEntry = _currentVocabEntry;
    final onYomi = kanjiEntry?.onYomi ?? vocabEntry?.onYomi;
    final kunYomi = kanjiEntry?.kunYomi ?? vocabEntry?.kunYomi;
    final hasReadings =
        (onYomi?.isNotEmpty ?? false) || (kunYomi?.isNotEmpty ?? false);
    final hasBreakdown =
        kanjiEntry != null &&
        (kanjiEntry.radical != null ||
            (kanjiEntry.components?.isNotEmpty ?? false));
    final hasExamples =
        (kanjiEntry?.exampleWords?.isNotEmpty ?? false) ||
        (vocabEntry?.exampleSentenceJp?.isNotEmpty ?? false);

    return Scaffold(
      backgroundColor: AppColors.bg,
      bottomNavigationBar: _buildNavBar(),
      body: SafeArea(
        child: ListView(
          controller: _scrollController,
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            _buildTopBar(context),
            if (kanjiEntry != null)
              KanjiHeroCard(
                entry: kanjiEntry,
                levelColor: _levelColor(kanjiEntry.level),
                flipAnimation: _flipAnimation,
                mnemonicImage: _mnemonicImage,
                radicalVariant: _radicalVariantForHero(
                  kanjiEntry.radical?.character,
                  kanjiEntry.radical?.position,
                ),
                onTap: _toggleFlip,
                hideFurigana: _hideFurigana,
              ),
            if (kanjiEntry != null)
              VocabSenseiSummary(
                entry: VocabEntry(
                  kanji: kanjiEntry.kanji,
                  kana: kanjiEntry.kunYomi.isNotEmpty ? kanjiEntry.kunYomi : kanjiEntry.onYomi,
                  romaji: '',
                  meaningId: kanjiEntry.meaning,
                  jlptLevel: kanjiEntry.level,
                  category: 'Kanji',
                ),
              ),
            if (vocabEntry != null)
              VocabHeroCard(entry: vocabEntry, hideFurigana: _hideFurigana),
            if (vocabEntry != null) VocabSenseiSummary(entry: vocabEntry),
            // if (vocabEntry != null) VocabUsageSection(entry: vocabEntry),
            if (hasReadings)
              ReadingsSection(
                onYomi: onYomi,
                kunYomi: kunYomi,
                hideFurigana: _hideFurigana,
              ),
            StrokeOrderSection(
              character:
                  kanjiEntry?.kanji ??
                  vocabEntry?.kanji ??
                  vocabEntry?.kana ??
                  '',
              animatorKey: _animatorKey,
            ),
            if (kanjiEntry != null && kanjiEntry.mnemonicScene.isNotEmpty)
              MnemonicSection(entry: kanjiEntry),
            if (hasBreakdown)
              BreakdownSection(
                entry: kanjiEntry,
                radicalMetadata: _radicalMetadata,
              ),
            if (hasExamples)
              ExamplesSection(
                kanjiEntry: kanjiEntry,
                vocabEntry: vocabEntry,
                hideFurigana: _hideFurigana,
              ),
            if (_relatedVocab.isNotEmpty && kanjiEntry != null)
              RelatedVocabButton(
                kanjiChar: kanjiEntry.kanji,
                vocabList: _relatedVocab,
              ),
          ],
        ),
      ),
    );
  }

  // ── Top bar ───────────────────────────────────────────────────────────────

  Widget _buildTopBar(BuildContext context) {
    final kanjiEntry = _currentKanjiEntry;
    final vocabEntry = _currentVocabEntry;
    final title =
        kanjiEntry?.kanji ?? vocabEntry?.kanji ?? vocabEntry?.kana ?? '';
    final subtitle = kanjiEntry != null
        ? 'Kanji · ${kanjiEntry.level}'
        : 'Vocab · ${vocabEntry!.jlptLevel ?? "N5"}';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
      child: Row(
        children: [
          _iconButton(
            Icons.arrow_back_ios_new_rounded,
            () => context.router.back(),
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: Style().jp(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    height: 1,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle.toUpperCase(),
                  style: Style().latin(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDim,
                    letterSpacing: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          if (kanjiEntry != null) ...[
            _isLoadingImage
                ? const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  )
                : _iconButton(
                    Icons.add_photo_alternate_outlined,
                    _pickAndSaveImage,
                    iconColor: _mnemonicImage != null
                        ? AppColors.mint
                        : AppColors.textDim,
                    bgColor: _mnemonicImage != null
                        ? AppColors.mint.withValues(alpha: 0.1)
                        : AppColors.surface,
                    onLongPress: _showFolderPathDialog,
                  ),
            const SizedBox(width: 8),
          ],
          _iconButton(
            _isRememorizing
                ? Icons.bookmark_rounded
                : Icons.bookmark_border_rounded,
            _toggleRememorize,
            iconColor: _isRememorizing ? AppColors.coral : AppColors.textDim,
            bgColor: _isRememorizing
                ? AppColors.coral.withValues(alpha: 0.1)
                : AppColors.surface,
          ),
          const SizedBox(width: 8),
          _iconButton(
            _hideFurigana
                ? Icons.visibility_off_rounded
                : Icons.visibility_rounded,
            () => setState(() => _hideFurigana = !_hideFurigana),
            iconColor: _hideFurigana ? AppColors.coral : AppColors.textDim,
            bgColor: _hideFurigana
                ? AppColors.coral.withValues(alpha: 0.1)
                : AppColors.surface,
          ),
        ],
      ),
    );
  }

  // ── Bottom prev/next navigation bar ──────────────────────────────────────

  Widget? _buildNavBar() {
    final isKanji = _currentKanjiEntry != null;
    final navList = isKanji ? _kanjiNavList : _vocabNavList;
    if (navList.isEmpty) return null;

    final index = isKanji ? _kanjiNavIndex : _vocabNavIndex;
    final total = navList.length;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          _navArrow(
            Icons.arrow_back_ios_rounded,
            index > 0 ? () => _navigateTo(-1) : null,
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${index + 1} / $total',
                  style: Style().latin(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  isKanji ? 'KANJI' : 'VOCAB',
                  style: Style().latin(
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textMuted,
                    letterSpacing: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          _navArrow(
            Icons.arrow_forward_ios_rounded,
            index < total - 1 ? () => _navigateTo(1) : null,
          ),
        ],
      ),
    );
  }

  Widget _navArrow(IconData icon, VoidCallback? onTap) {
    final active = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active
              ? AppColors.mint.withValues(alpha: 0.1)
              : AppColors.surfaceHi,
          border: Border.all(
            color: active
                ? AppColors.mint.withValues(alpha: 0.3)
                : AppColors.line,
          ),
        ),
        child: Icon(
          icon,
          size: 16,
          color: active ? AppColors.mint : AppColors.textDim,
        ),
      ),
    );
  }

  // ── Rememorize ────────────────────────────────────────────────────────────

  String _rememorizeId() {
    final k = _currentKanjiEntry;
    final v = _currentVocabEntry;
    if (k != null) return 'kanji_${k.kanji}';
    return 'vocab_${v?.kanji ?? v?.kana ?? ''}${v?.kana ?? ''}';
  }

  Future<void> _checkRememorizeStatus() async {
    final id = _rememorizeId();
    if (id.isEmpty) return;
    final result = await _dbHelper.checkIsRememorizing(id);
    if (mounted) setState(() => _isRememorizing = result);
  }

  Future<void> _toggleRememorize() async {
    final k = _currentKanjiEntry;
    final v = _currentVocabEntry;
    final id = _rememorizeId();
    if (id.isEmpty) return;

    if (_isRememorizing) {
      await _dbHelper.deleteRememorize(id);
      if (mounted) setState(() => _isRememorizing = false);
    } else {
      final type = k != null ? 'kanji' : 'vocab';
      final entryId = k?.kanji ?? v?.kanji ?? v?.kana ?? '';
      final entryJson = k != null
          ? jsonEncode(k.toJson())
          : jsonEncode(v!.toJson());
      await _dbHelper.insertRememorize(id, entryId, type, entryJson);
      if (mounted) setState(() => _isRememorizing = true);
    }
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  Widget _iconButton(
    IconData icon,
    VoidCallback onTap, {
    Color? iconColor,
    Color? bgColor,
    VoidCallback? onLongPress,
  }) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: bgColor ?? AppColors.surface,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: AppColors.line),
        ),
        child: Icon(icon, color: iconColor ?? AppColors.text, size: 20),
      ),
    );
  }

  Color _levelColor(String? level) {
    return switch (level) {
      'N5' => AppColors.mint,
      'N4' => AppColors.blue,
      'N3' => AppColors.lavender,
      'N2' => const Color(0xFFF0A040),
      'N1' => AppColors.coral,
      _ => AppColors.mint,
    };
  }

  String? _radicalVariantForHero(String? base, String? position) {
    final radical = _radicalMetadata?['radical'];
    if (radical is Map<String, dynamic>) {
      final variant = radical['variant'];
      if (variant is String && variant.isNotEmpty) return variant;
    }
    if (base == null) return null;
    return switch ((base, position)) {
      ('人', 'left') => '亻',
      ('人', 'top') => '𠆢',
      ('水', 'left') => '氵',
      ('火', 'bottom') => '灬',
      ('手', 'left') => '扌',
      ('心', 'bottom') => '心',
      ('心', 'left') => '忄',
      ('言', 'left') => '訁',
      ('示', 'left') => '礻',
      ('辵', _) => '辶',
      ('艸', _) => '艹',
      ('竹', _) => '⺮',
      ('糸', 'left') => '糹',
      ('金', 'left') => '釒',
      ('玉', 'left') => '王',
      ('刀', 'right') => '刂',
      ('攴', 'right') => '攵',
      ('邑', 'right') => '阝',
      ('阜', 'left') => '阝',
      ('雨', 'top') => '⻗',
      ('食', 'left') => '飠',
      ('老', _) => '耂',
      _ => base,
    };
  }
}
