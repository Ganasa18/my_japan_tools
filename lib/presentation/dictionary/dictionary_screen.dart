// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/domain/repositories/dictionary/dictionary_repository.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/dictionary_kanji_grid.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/dictionary_top_controls.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/dictionary_vocab_list.dart';
import 'package:my_japan_tools/presentation/dictionary/widgets/vocab_entry_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

@RoutePage()
class LocalDictionaryScreen extends StatefulWidget {
  const LocalDictionaryScreen({super.key});

  @override
  State<LocalDictionaryScreen> createState() => _LocalDictionaryScreenState();
}

class _LocalDictionaryScreenState extends State<LocalDictionaryScreen>
    with SingleTickerProviderStateMixin {
  final DictionaryRepository _repo = inject<DictionaryRepository>();
  final TextEditingController _searchController = TextEditingController();

  late TabController _tabController;

  // --- Kanji tab state ---
  List<DictionaryEntry> _kanjiEntries = [];
  String _selectedLevel = 'ALL';
  int _kanjiPage = 1;

  // --- Vocab tab state ---
  List<VocabEntry> _allVocabEntries = [];
  List<VocabEntry> _vocabEntries = [];
  String _selectedVocabLevel = 'ALL';
  String _selectedPartOfSpeech = 'ALL';
  String _selectedVocabSort = 'Frequency';
  int _vocabPage = 1;

  bool _isLoading = true;
  Timer? _debounce;

  final ScrollController _kanjiScrollController = ScrollController();
  final ScrollController _vocabScrollController = ScrollController();

  static const int _pageSize = 60;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_onTabChanged);
    _loadKanji();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _kanjiScrollController.dispose();
    _vocabScrollController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    _searchController.clear();
    setState(() {
      _isLoading = true;
      _kanjiPage = 1;
      _vocabPage = 1;
    });
    if (_tabController.index == 0) {
      _loadKanji();
    } else {
      _loadVocab();
    }
  }

  int get _totalKanjiPages => (_kanjiEntries.length / _pageSize).ceil();
  int get _totalVocabPages => (_vocabEntries.length / _pageSize).ceil();

  List<DictionaryEntry> get _paginatedKanji {
    final start = (_kanjiPage - 1) * _pageSize;
    int end = start + _pageSize;
    if (start >= _kanjiEntries.length) return [];
    if (end > _kanjiEntries.length) end = _kanjiEntries.length;
    return _kanjiEntries.sublist(start, end);
  }

  List<VocabEntry> get _paginatedVocab {
    final start = (_vocabPage - 1) * _pageSize;
    int end = start + _pageSize;
    if (start >= _vocabEntries.length) return [];
    if (end > _vocabEntries.length) end = _vocabEntries.length;
    return _vocabEntries.sublist(start, end);
  }

  Future<void> _loadKanji() async {
    final data = await _repo.getEntries(
      level: _selectedLevel == 'ALL' ? null : _selectedLevel,
    );
    if (mounted)
      setState(() {
        _kanjiEntries = data;
        _kanjiPage = 1;
        _isLoading = false;
      });
  }

  Future<void> _loadVocab() async {
    final data = await _repo.getVocabularies();
    if (mounted)
      setState(() {
        _allVocabEntries = data;
        _vocabEntries = _filterAndSortVocab(data);
        _vocabPage = 1;
        _isLoading = false;
      });
  }

  void _onSearch(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () async {
      if (query.isEmpty) {
        _tabController.index == 0 ? _loadKanji() : _loadVocab();
        return;
      }
      setState(() => _isLoading = true);
      if (_tabController.index == 0) {
        final data = await _repo.searchEntries(query);
        if (mounted)
          setState(() {
            _kanjiEntries = data;
            _kanjiPage = 1;
            _isLoading = false;
          });
      } else {
        final data = await _repo.searchVocabularies(query);
        if (mounted)
          setState(() {
            _allVocabEntries = data;
            _vocabEntries = _filterAndSortVocab(data);
            _vocabPage = 1;
            _isLoading = false;
          });
      }
    });
  }

  void _applyVocabFilters() {
    setState(() {
      _vocabEntries = _filterAndSortVocab(_allVocabEntries);
      _vocabPage = 1;
    });
  }

  List<VocabEntry> _filterAndSortVocab(List<VocabEntry> source) {
    final filtered = source.where((entry) {
      final level = (entry.jlptLevel ?? 'COMMON').toUpperCase();
      final part = VocabEntryCard.partOfSpeech(entry);
      final levelOk =
          _selectedVocabLevel == 'ALL' || level == _selectedVocabLevel;
      final partOk =
          _selectedPartOfSpeech == 'ALL' || part == _selectedPartOfSpeech;
      return levelOk && partOk;
    }).toList();

    filtered.sort((a, b) {
      switch (_selectedVocabSort) {
        case 'JLPT':
          return _jlptRank(a.jlptLevel).compareTo(_jlptRank(b.jlptLevel));
        case 'A-Z':
          return a.romaji.compareTo(b.romaji);
        case 'Recent':
          return _allVocabEntries
              .indexOf(b)
              .compareTo(_allVocabEntries.indexOf(a));
        default:
          return _allVocabEntries
              .indexOf(a)
              .compareTo(_allVocabEntries.indexOf(b));
      }
    });
    return filtered;
  }

  int _jlptRank(String? level) {
    return switch ((level ?? 'COMMON').toUpperCase()) {
      'N5' => 1,
      'N4' => 2,
      'N3' => 3,
      'N2' => 4,
      'N1' => 5,
      _ => 6,
    };
  }

  Map<String, int> get _partOfSpeechCounts {
    final Map<String, int> counts = {
      'ALL': 0,
      'Noun': 0,
      'Verb': 0,
      'Adjective': 0,
      'Adverb': 0,
      'Particle': 0,
      'Expression': 0,
      'Kana': 0,
    };
    for (final entry in _allVocabEntries) {
      final level = (entry.jlptLevel ?? 'COMMON').toUpperCase();
      if (_selectedVocabLevel != 'ALL' && level != _selectedVocabLevel)
        continue;
      final part = VocabEntryCard.partOfSpeech(entry);
      counts['ALL'] = (counts['ALL'] ?? 0) + 1;
      if (counts.containsKey(part)) {
        counts[part] = (counts[part] ?? 0) + 1;
      }
    }
    return counts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            DictionaryTopControls(
              tabController: _tabController,
              searchController: _searchController,
              onSearch: _onSearch,
              selectedKanjiLevel: _selectedLevel,
              onKanjiLevelChanged: (value) {
                setState(() {
                  _selectedLevel = value;
                  _isLoading = true;
                });
                _loadKanji();
              },
              selectedVocabLevel: _selectedVocabLevel,
              selectedPartOfSpeech: _selectedPartOfSpeech,
              selectedVocabSort: _selectedVocabSort,
              vocabResultCount: _vocabEntries.length,
              partOfSpeechCounts: _partOfSpeechCounts,
              onVocabLevelChanged: (value) {
                _selectedVocabLevel = value;
                _applyVocabFilters();
              },
              onPartOfSpeechChanged: (value) {
                _selectedPartOfSpeech = value;
                _applyVocabFilters();
              },
              onVocabSortChanged: (value) {
                _selectedVocabSort = value;
                _applyVocabFilters();
              },
            ),
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.mint,
                        strokeWidth: 2,
                      ),
                    )
                  : TabBarView(
                      controller: _tabController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [_buildKanjiList(), _buildVocabList()],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKanjiList() {
    return DictionaryKanjiGrid(
      allEntries: _kanjiEntries,
      pageEntries: _paginatedKanji,
      currentPage: _kanjiPage,
      totalPages: _totalKanjiPages,
      pageSize: _pageSize,
      scrollController: _kanjiScrollController,
      emptyBuilder: _buildEmpty,
      onPageChanged: (p) {
        setState(() => _kanjiPage = p);
        _kanjiScrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      },
    );
  }

  Widget _buildVocabList() {
    return DictionaryVocabList(
      allEntries: _vocabEntries,
      pageEntries: _paginatedVocab,
      currentPage: _vocabPage,
      totalPages: _totalVocabPages,
      pageSize: _pageSize,
      scrollController: _vocabScrollController,
      emptyBuilder: _buildEmpty,
      onPageChanged: (p) {
        setState(() => _vocabPage = p);
        _vocabScrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      },
    );
  }

  Widget _buildEmpty(String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: AppSetting.setWidth(48),
            color: AppColors.textDim,
          ),
          Space.h(12),
          Text(message, style: Style().latin(color: AppColors.textDim)),
        ],
      ),
    );
  }
}
