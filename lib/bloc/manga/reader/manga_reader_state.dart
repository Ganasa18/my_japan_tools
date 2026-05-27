import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/domain/models/manga/manga_chapter.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';

part 'manga_reader_state.freezed.dart';

@freezed
abstract class MangaReaderState with _$MangaReaderState {
  const factory MangaReaderState({
    @Default(false) bool isLoading,
    MangaChapter? currentChapter,
    @Default([]) List<String> pageUrls,
    @Default(0) int currentPageIndex,
    @Default({}) Map<int, List<MangaBubble>> pageBubbles,
    @Default(false) bool isOcrProcessing,
    @Default(false) bool isTranslating,
    String? errorMessage,
  }) = _MangaReaderState;
}
