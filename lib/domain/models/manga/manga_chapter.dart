import 'package:freezed_annotation/freezed_annotation.dart';

part 'manga_chapter.freezed.dart';
part 'manga_chapter.g.dart';

@freezed
abstract class MangaChapter with _$MangaChapter {
  const factory MangaChapter({
    required String id,
    required String mangaId,
    required String chapterNumber,
    String? title,
    @Default(0) int pageCount,
    String? scanlationGroup,
    DateTime? publishAt,
    @Default(false) bool isDownloaded,
    String? localPath,
    @Default('pending') String ocrStatus, // 'pending', 'processing', 'done', 'failed'
    @Default(0) int translatedPages,
  }) = _MangaChapter;

  factory MangaChapter.fromJson(Map<String, dynamic> json) => _$MangaChapterFromJson(json);
}
