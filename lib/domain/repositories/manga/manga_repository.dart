import 'dart:io';
import 'dart:ui';
import 'package:my_japan_tools/domain/models/manga/manga_series.dart';
import 'package:my_japan_tools/domain/models/manga/manga_chapter.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';

abstract class MangaRepository {
  Future<List<MangaSeries>> searchManga(String query, {int offset = 0});
  Future<List<MangaChapter>> getChapterList(String mangaId);
  Future<List<String>> getPageUrls(String chapterId);
  Future<List<MangaBubble>> recognizePage(File imageFile);

  /// Downloads all pages then runs OCR on each page (progress 0.0–1.0).
  /// Returns the local directory path.
  Future<String> downloadChapter(
    String chapterId, {
    void Function(double progress)? onProgress,
  });

  /// Loads all cached OCR+translation results for a chapter from SQLite.
  /// Returns map of pageIndex → bubbles, and populates [imageSizes] in-place.
  Future<Map<int, List<MangaBubble>>> loadCachedBubblesForChapter(
    String chapterId,
    Map<int, Size> imageSizes,
  );

  /// Persists OCR+translation results for one page to SQLite.
  Future<void> saveBubbleCache(
    String chapterId,
    int pageIndex,
    List<MangaBubble> bubbles,
    Size imageSize,
  );

  // ── Local library ──────────────────────────────────────────────────────────

  Future<void> saveSeriesLocally(MangaSeries series);
  Future<void> saveChapterLocally({
    required MangaChapter chapter,
    required String mangaId,
    required String localPath,
  });
  Future<List<MangaSeries>> getLocalSeries();
  Future<List<MangaChapter>> getLocalChapters(String mangaId);
  Future<MangaChapter?> getMostRecentChapter();
  Future<void> updateLastReadPage(String chapterId, int page);
}
