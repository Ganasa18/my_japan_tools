import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/domain/models/manga/manga_series.dart';
import 'package:my_japan_tools/domain/models/manga/manga_chapter.dart';
import 'package:my_japan_tools/domain/repositories/manga/manga_repository.dart';

part 'manga_browse_cubit.freezed.dart';

@freezed
abstract class MangaBrowseState with _$MangaBrowseState {
  const factory MangaBrowseState({
    @Default(false) bool isLoading,
    @Default([]) List<MangaSeries> results,
    MangaSeries? selectedSeries,
    @Default([]) List<MangaChapter> chapters,
    @Default(0) int chapterPage,
    @Default(true) bool hasMore,
    // mangaId → readable chapter count; -1 = still fetching
    @Default({}) Map<String, int> chapterCounts,
    @Default(false) bool showReadableOnly,
    String? errorMessage,
  }) = _MangaBrowseState;
}

class MangaBrowseCubit extends Cubit<MangaBrowseState> {
  final MangaRepository _mangaRepository;
  String _currentQuery = '';
  // Incremented on each new search to cancel in-flight prefetches
  int _prefetchGeneration = 0;

  MangaBrowseCubit(this._mangaRepository) : super(const MangaBrowseState()) {
    searchManga('');
  }

  Future<void> searchManga(String query) async {
    _currentQuery = query;
    _prefetchGeneration++;
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      results: [],
      chapterCounts: {},
      hasMore: true,
      chapterPage: 0,
      selectedSeries: null,
      chapters: [],
    ));
    try {
      final results = await _mangaRepository.searchManga(query, offset: 0);

      final sortedResults = List<MangaSeries>.from(results)..sort((a, b) {
        final aHasJa = a.availableLanguages.contains('ja');
        final bHasJa = b.availableLanguages.contains('ja');
        if (aHasJa && !bHasJa) return -1;
        if (!aHasJa && bHasJa) return 1;
        return 0;
      });

      emit(state.copyWith(isLoading: false, results: sortedResults, hasMore: sortedResults.length >= 20));
      _prefetchChapterCounts(sortedResults, _prefetchGeneration);
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || !state.hasMore) return;

    emit(state.copyWith(isLoading: true));
    try {
      final newResults = await _mangaRepository.searchManga(_currentQuery, offset: state.results.length);

      if (newResults.isEmpty) {
        emit(state.copyWith(isLoading: false, hasMore: false));
        return;
      }

      final updatedResults = [...state.results, ...newResults];
      emit(state.copyWith(isLoading: false, results: updatedResults, hasMore: newResults.length >= 20));
      _prefetchChapterCounts(newResults, _prefetchGeneration);
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  // Fetches readable chapter counts for a batch of manga in the background.
  // Uses [generation] to cancel if a new search starts before this finishes.
  void _prefetchChapterCounts(List<MangaSeries> batch, int generation) async {
    for (final series in batch) {
      if (_prefetchGeneration != generation || isClosed) return;
      try {
        final chapters = await _mangaRepository.getChapterList(series.id);
        if (_prefetchGeneration != generation || isClosed) return;
        final updated = Map<String, int>.from(state.chapterCounts);
        updated[series.id] = chapters.length;
        emit(state.copyWith(chapterCounts: updated));
      } catch (_) {
        if (_prefetchGeneration != generation || isClosed) return;
        final updated = Map<String, int>.from(state.chapterCounts);
        updated[series.id] = 0;
        emit(state.copyWith(chapterCounts: updated));
      }
      // Small delay between requests to respect the 5 req/sec rate limit
      await Future.delayed(const Duration(milliseconds: 250));
    }
  }

  Future<void> selectSeries(MangaSeries series) async {
    if (state.selectedSeries?.id == series.id) {
      emit(state.copyWith(selectedSeries: null, chapters: [], chapterPage: 0));
      return;
    }

    emit(state.copyWith(isLoading: true, selectedSeries: series, chapters: [], errorMessage: null, chapterPage: 0));
    try {
      final chapters = await _mangaRepository.getChapterList(series.id);
      // Update the count in chapterCounts from the real fetch result
      final updatedCounts = Map<String, int>.from(state.chapterCounts);
      updatedCounts[series.id] = chapters.length;
      emit(state.copyWith(isLoading: false, chapters: chapters, chapterCounts: updatedCounts));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void toggleReadableOnly() {
    emit(state.copyWith(showReadableOnly: !state.showReadableOnly));
  }

  void setChapterPage(int page) {
    emit(state.copyWith(chapterPage: page));
  }
}
