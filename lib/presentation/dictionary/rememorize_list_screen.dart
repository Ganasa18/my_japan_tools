import 'dart:convert';
import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/core/database/database_helper.dart';
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/presentation/dictionary/dictionary_navigation.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

@RoutePage()
class RememorizeListScreen extends StatefulWidget {
  const RememorizeListScreen({super.key});

  @override
  State<RememorizeListScreen> createState() => _RememorizeListScreenState();
}

class _RememorizeListScreenState extends State<RememorizeListScreen> {
  final DatabaseHelper _db = DatabaseHelper();

  // Parsed entries – each item is either DictionaryEntry or VocabEntry
  List<_RememorizeItem> _items = [];
  List<_RememorizeItem> _shuffled = [];

  bool _isLoading = true;
  bool _isShuffled = false;

  @override
  void initState() {
    super.initState();
    _loadList();
  }

  // ── Load ────────────────────────────────────────────────────────────────

  Future<void> _loadList() async {
    setState(() => _isLoading = true);
    final rows = await _db.getRememorizeList();
    final items = <_RememorizeItem>[];
    for (final row in rows) {
      try {
        final type = row['type'] as String;
        final jsonMap =
            json.decode(row['entry_json'] as String) as Map<String, dynamic>;
        if (type == 'kanji') {
          items.add(
            _RememorizeItem(
              id: row['id'] as String,
              type: type,
              kanji: DictionaryEntry.fromJson(jsonMap),
            ),
          );
        } else {
          items.add(
            _RememorizeItem(
              id: row['id'] as String,
              type: type,
              vocab: VocabEntry.fromJson(jsonMap),
            ),
          );
        }
      } catch (e) {
        debugPrint('Rememorize parse error: $e');
      }
    }
    setState(() {
      _items = items;
      _shuffled = List.from(items);
      _isLoading = false;
    });
  }

  void _toggleShuffle() {
    setState(() {
      _isShuffled = !_isShuffled;
      if (_isShuffled) {
        _shuffled = List.from(_items)..shuffle(Random());
      } else {
        _shuffled = List.from(_items);
      }
    });
  }

  Future<void> _removeItem(_RememorizeItem item) async {
    await _db.deleteRememorize(item.id);
    HapticFeedback.lightImpact();
    await _loadList();
  }

  void _openDetail(_RememorizeItem item) {
    final allKanji = _shuffled
        .where((e) => e.type == 'kanji' && e.kanji != null)
        .map((e) => e.kanji!)
        .toList();
    final allVocab = _shuffled
        .where((e) => e.type == 'vocab' && e.vocab != null)
        .map((e) => e.vocab!)
        .toList();

    if (item.type == 'kanji' && item.kanji != null) {
      final idx = allKanji.indexOf(item.kanji!);
      DictionaryNavigation.setKanji(allKanji, idx < 0 ? 0 : idx);
      context.router.push(DictionaryDetailRoute(kanjiEntry: item.kanji));
    } else if (item.vocab != null) {
      final idx = allVocab.indexOf(item.vocab!);
      DictionaryNavigation.setVocab(allVocab, idx < 0 ? 0 : idx);
      context.router.push(DictionaryDetailRoute(vocabEntry: item.vocab));
    }
  }

  // ── Build ───────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            if (_isLoading)
              const Expanded(
                child: Center(
                  child: CircularProgressIndicator(color: AppColors.lavender),
                ),
              )
            else if (_items.isEmpty)
              _buildEmptyState()
            else
              Expanded(child: _buildList()),
          ],
        ),
      ),
    );
  }

  // ── Top bar ──────────────────────────────────────────────────────────────

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      child: Row(
        children: [
          _iconBtn(
            Icons.arrow_back_ios_new_rounded,
            () => context.router.back(),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Daftar Lupa',
                  style: Style().latin(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                  ),
                ),
                if (!_isLoading)
                  Text(
                    '${_items.length} item',
                    style: Style().latin(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
              ],
            ),
          ),
          if (_items.isNotEmpty) ...[
            // Shuffle button
            _iconBtn(
              Icons.shuffle_rounded,
              _toggleShuffle,
              iconColor: _isShuffled ? AppColors.lavender : AppColors.textDim,
              bgColor: _isShuffled
                  ? AppColors.lavender.withValues(alpha: 0.12)
                  : AppColors.surface,
            ),
            const SizedBox(width: 8),
            // Review mode button
            _iconBtn(
              Icons.play_circle_outline_rounded,
              _startReviewMode,
              iconColor: AppColors.mint,
              bgColor: AppColors.mint.withValues(alpha: 0.1),
            ),
          ],
        ],
      ),
    );
  }

  // ── List ────────────────────────────────────────────────────────────────

  Widget _buildList() {
    return RefreshIndicator(
      color: AppColors.lavender,
      onRefresh: _loadList,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        itemCount: _shuffled.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (ctx, i) => _buildCard(_shuffled[i], i),
      ),
    );
  }

  Widget _buildCard(_RememorizeItem item, int index) {
    final isKanji = item.type == 'kanji';
    final label = isKanji
        ? item.kanji!.kanji
        : (item.vocab!.kanji ?? item.vocab!.kana);
    final reading = isKanji
        ? (item.kanji!.kunYomi.isNotEmpty
              ? item.kanji!.kunYomi
              : item.kanji!.onYomi)
        : item.vocab!.kana;
    final meaning = isKanji ? item.kanji!.meaningId : item.vocab!.meaningId;
    final level = isKanji ? item.kanji!.level : (item.vocab!.jlptLevel ?? 'N5');
    final accentColor = _levelColor(level);

    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.endToStart,
      background: _dismissBg(),
      onDismissed: (_) => _removeItem(item),
      child: GestureDetector(
        onTap: () => _openDetail(item),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              // Left accent + index
              Container(
                width: 56,
                height: 72,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.08),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      label,
                      style: Style().jp(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: accentColor,
                      ),
                      maxLines: 1,
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 3),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        level,
                        style: Style().latin(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: accentColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reading,
                        style: Style().jp(
                          fontSize: 13,
                          color: AppColors.textDim,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        meaning,
                        style: Style().latin(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.text,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              // Type badge + arrow
              Padding(
                padding: const EdgeInsets.only(right: 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: isKanji
                            ? AppColors.coral.withValues(alpha: 0.1)
                            : AppColors.blue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Text(
                        isKanji ? 'KANJI' : 'VOCAB',
                        style: Style().latin(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: isKanji ? AppColors.coral : AppColors.blue,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: AppColors.textDim,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dismissBg() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.coral.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.coral.withValues(alpha: 0.3)),
      ),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: const Icon(
        Icons.delete_outline_rounded,
        color: AppColors.coral,
        size: 22,
      ),
    );
  }

  Widget _buildEmptyState() {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.lavender.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                size: 36,
                color: AppColors.lavender,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Tidak ada yang perlu diingat!',
              style: Style().latin(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tandai kanji/kosakata yang kamu lupa\ndari halaman detail kamus.',
              style: Style().latin(
                fontSize: 13,
                color: AppColors.textMuted,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ── Review mode (flashcard-style flip) ──────────────────────────────────

  void _startReviewMode() {
    final list = List<_RememorizeItem>.from(_shuffled);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ReviewSheet(
        items: list,
        onRemove: (id) async {
          await _db.deleteRememorize(id);
          _loadList();
        },
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  Widget _iconBtn(
    IconData icon,
    VoidCallback onTap, {
    Color? iconColor,
    Color? bgColor,
  }) {
    return GestureDetector(
      onTap: onTap,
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
}

// ── Data class ──────────────────────────────────────────────────────────────

class _RememorizeItem {
  final String id;
  final String type;
  final DictionaryEntry? kanji;
  final VocabEntry? vocab;

  const _RememorizeItem({
    required this.id,
    required this.type,
    this.kanji,
    this.vocab,
  });
}

// ── Review sheet (flashcard flip mode) ──────────────────────────────────────

class _ReviewSheet extends StatefulWidget {
  final List<_RememorizeItem> items;
  final Future<void> Function(String id) onRemove;

  const _ReviewSheet({required this.items, required this.onRemove});

  @override
  State<_ReviewSheet> createState() => _ReviewSheetState();
}

class _ReviewSheetState extends State<_ReviewSheet>
    with SingleTickerProviderStateMixin {
  int _index = 0;
  bool _revealed = false;

  late final AnimationController _flipCtrl;
  late final Animation<double> _flipAnim;
  bool _isFlipped = false;

  @override
  void initState() {
    super.initState();
    _flipCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _flipAnim = Tween<double>(
      begin: 0,
      end: pi,
    ).animate(CurvedAnimation(parent: _flipCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _flipCtrl.dispose();
    super.dispose();
  }

  _RememorizeItem get _current => widget.items[_index];
  bool get _isKanji => _current.type == 'kanji';

  String get _frontText => _isKanji
      ? _current.kanji!.kanji
      : (_current.vocab!.kanji ?? _current.vocab!.kana);

  String get _backReading => _isKanji
      ? (_current.kanji!.kunYomi.isNotEmpty
            ? _current.kanji!.kunYomi
            : _current.kanji!.onYomi)
      : _current.vocab!.kana;

  String get _backMeaning =>
      _isKanji ? _current.kanji!.meaningId : _current.vocab!.meaningId;

  void _flip() {
    if (_isFlipped) {
      _flipCtrl.reverse();
    } else {
      _flipCtrl.forward();
    }
    setState(() {
      _isFlipped = !_isFlipped;
      if (_isFlipped) _revealed = true;
    });
  }

  void _next() {
    if (_index < widget.items.length - 1) {
      _flipCtrl.reset();
      setState(() {
        _index++;
        _isFlipped = false;
        _revealed = false;
      });
    } else {
      Navigator.of(context).pop();
    }
  }

  void _prev() {
    if (_index > 0) {
      _flipCtrl.reset();
      setState(() {
        _index--;
        _isFlipped = false;
        _revealed = false;
      });
    }
  }

  Future<void> _markRemembered() async {
    HapticFeedback.lightImpact();
    await widget.onRemove(_current.id);
    if (widget.items.isEmpty || _index >= widget.items.length) {
      if (mounted) Navigator.of(context).pop();
      return;
    }
    _flipCtrl.reset();
    setState(() {
      _isFlipped = false;
      _revealed = false;
    });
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

  @override
  Widget build(BuildContext context) {
    final level = _isKanji
        ? _current.kanji!.level
        : (_current.vocab!.jlptLevel ?? 'N5');
    final accent = _levelColor(level);

    return Container(
      height: MediaQuery.of(context).size.height * 0.88,
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          // Handle + progress
          Padding(
            padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 30.w),
            child: Column(
              children: [
                Container(
                  width: 40.w,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${_index + 1} / ${widget.items.length}',
                      style: Style().latin(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDim,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 24),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: (_index + 1) / widget.items.length,
                            backgroundColor: AppColors.line,
                            valueColor: AlwaysStoppedAnimation<Color>(accent),
                            minHeight: 4,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Flip card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: _flip,
                child: AnimatedBuilder(
                  animation: _flipAnim,
                  builder: (ctx, child) {
                    final angle = _flipAnim.value;
                    final isFrontVisible = angle < pi / 2;

                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(angle),
                      child: isFrontVisible
                          ? _buildFront(accent, level)
                          : Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()..rotateY(pi),
                              child: _buildBack(accent),
                            ),
                    );
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // "Sudah ingat" button (visible only after reveal)
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 250),
            crossFadeState: _revealed
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: const SizedBox(height: 56),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: _markRemembered,
                  icon: const Icon(
                    Icons.check_circle_outline_rounded,
                    size: 18,
                  ),
                  label: Text(
                    'Sudah Ingat — Hapus dari Daftar',
                    style: Style().latin(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mint,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Prev / flip / next row
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Row(
              children: [
                _navBtn(
                  Icons.arrow_back_ios_rounded,
                  _index > 0 ? _prev : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: _flip,
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.lavender.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.lavender.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _isFlipped
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                            size: 18,
                            color: AppColors.lavender,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _isFlipped ? 'Sembunyikan' : 'Tampilkan',
                            style: Style().latin(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.lavender,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                _navBtn(
                  Icons.arrow_forward_ios_rounded,
                  _index < widget.items.length - 1 ? _next : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFront(Color accent, String level) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: accent.withValues(alpha: 0.25), width: 1.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${_isKanji ? 'KANJI' : 'VOCAB'} · $level',
              style: Style().latin(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: accent,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            _frontText,
            style: Style().jp(
              fontSize: 72,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.touch_app_rounded,
                size: 16,
                color: AppColors.textMuted,
              ),
              const SizedBox(width: 6),
              Text(
                'Ketuk untuk lihat jawaban',
                style: Style().latin(fontSize: 12, color: AppColors.textMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBack(Color accent) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: accent.withValues(alpha: 0.35), width: 1.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _frontText,
            style: Style().jp(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          const SizedBox(height: 12),
          Container(width: 60, height: 2, color: AppColors.line),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              _backReading,
              style: Style().jp(fontSize: 22, color: AppColors.textDim),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              _backMeaning,
              style: Style().latin(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _navBtn(IconData icon, VoidCallback? onTap) {
    final active = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: active ? AppColors.surface : AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: active ? AppColors.line : AppColors.surfaceHi,
          ),
        ),
        child: Icon(
          icon,
          size: 16,
          color: active ? AppColors.text : AppColors.textDim,
        ),
      ),
    );
  }
}
