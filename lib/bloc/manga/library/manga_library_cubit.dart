// ignore_for_file: avoid_print

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/domain/models/manga/manga_series.dart';
import 'package:my_japan_tools/domain/models/manga/manga_chapter.dart';
import 'package:my_japan_tools/domain/repositories/manga/manga_repository.dart';

class MangaLibraryState {
  final bool isLoading;
  final List<MangaSeries> series;
  final Map<String, List<MangaChapter>> chaptersBySeries;
  final MangaChapter? lastReadChapter;
  final MangaSeries? lastReadSeries;
  final String? errorMessage;

  const MangaLibraryState({
    this.isLoading = false,
    this.series = const [],
    this.chaptersBySeries = const {},
    this.lastReadChapter,
    this.lastReadSeries,
    this.errorMessage,
  });

  MangaLibraryState copyWith({
    bool? isLoading,
    List<MangaSeries>? series,
    Map<String, List<MangaChapter>>? chaptersBySeries,
    MangaChapter? lastReadChapter,
    MangaSeries? lastReadSeries,
    String? errorMessage,
  }) {
    return MangaLibraryState(
      isLoading: isLoading ?? this.isLoading,
      series: series ?? this.series,
      chaptersBySeries: chaptersBySeries ?? this.chaptersBySeries,
      lastReadChapter: lastReadChapter ?? this.lastReadChapter,
      lastReadSeries: lastReadSeries ?? this.lastReadSeries,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  int get totalChapters =>
      chaptersBySeries.values.fold(0, (sum, list) => sum + list.length);
}

class MangaLibraryCubit extends Cubit<MangaLibraryState> {
  final MangaRepository _repo;

  MangaLibraryCubit(this._repo) : super(const MangaLibraryState()) {
    load();
  }

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final series = await _repo.getLocalSeries();
      print('DEBUG: Found ${series.length} local series');
      final chapterMap = <String, List<MangaChapter>>{};
      for (final s in series) {
        final chapters = await _repo.getLocalChapters(s.id);
        chapterMap[s.id] = chapters;
        print(
          'DEBUG: Series ${s.title} (${s.id}) has ${chapters.length} chapters',
        );
      }

      final lastChapter = await _repo.getMostRecentChapter();
      MangaSeries? lastSeries;
      if (lastChapter != null) {
        try {
          lastSeries = series.firstWhere((s) => s.id == lastChapter.mangaId);
        } catch (_) {}
      }

      emit(
        state.copyWith(
          isLoading: false,
          series: series,
          chaptersBySeries: chapterMap,
          lastReadChapter: lastChapter,
          lastReadSeries: lastSeries,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
