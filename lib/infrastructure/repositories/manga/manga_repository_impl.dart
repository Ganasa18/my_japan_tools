// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:my_japan_tools/core/database/database_helper.dart';
import 'package:my_japan_tools/domain/models/manga/manga_series.dart';
import 'package:my_japan_tools/domain/models/manga/manga_chapter.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';
import 'package:my_japan_tools/domain/repositories/manga/manga_repository.dart';
import 'package:my_japan_tools/infrastructure/datasource/manga/mangadex_datasource.dart';
import 'package:my_japan_tools/infrastructure/datasource/manga/manga_ocr_datasource.dart';

class MangaRepositoryImpl implements MangaRepository {
  final MangaDexDataSource _remoteDataSource;
  final MangaOcrDataSource _ocrDataSource;
  final DatabaseHelper _db;

  MangaRepositoryImpl(this._remoteDataSource, this._ocrDataSource, this._db);

  @override
  Future<List<MangaSeries>> searchManga(String query, {int offset = 0}) {
    return _remoteDataSource.searchManga(query, offset: offset);
  }

  @override
  Future<List<MangaChapter>> getChapterList(String mangaId) {
    return _remoteDataSource.getChapterList(mangaId);
  }

  @override
  Future<List<String>> getPageUrls(String chapterId) {
    return _remoteDataSource.getPageUrls(chapterId);
  }

  @override
  Future<List<MangaBubble>> recognizePage(File imageFile) {
    return _ocrDataSource.recognizePage(imageFile);
  }

  @override
  Future<String> downloadChapter(
    String chapterId, {
    void Function(double progress)? onProgress,
  }) async {
    final urls = await _remoteDataSource.getPageUrls(chapterId);
    print('DEBUG: Found ${urls.length} page URLs for chapter $chapterId');
    final dir = await getApplicationDocumentsDirectory();
    final chapterDir = Directory(p.join(dir.path, 'manga', chapterId));
    await chapterDir.create(recursive: true);

    // Phase 1: download images (0.0 → 0.5)
    final localFiles = <File>[];
    for (var i = 0; i < urls.length; i++) {
      print('DEBUG: Downloading page ${i + 1}/${urls.length}');
      final response = await http.get(Uri.parse(urls[i]));
      final file = File(
        p.join(chapterDir.path, 'page_${i.toString().padLeft(4, '0')}.jpg'),
      );
      await file.writeAsBytes(response.bodyBytes);
      localFiles.add(file);
      onProgress?.call((i + 1) / urls.length * 0.5);
    }
    print('DEBUG: All pages downloaded to ${chapterDir.path}');

    // Phase 2: OCR each page and cache (0.5 → 1.0)
    for (var i = 0; i < localFiles.length; i++) {
      print('DEBUG: Running OCR for page ${i + 1}/${localFiles.length}');
      try {
        final bytes = await localFiles[i].readAsBytes();
        final codec = await ui.instantiateImageCodec(bytes);
        final frame = await codec.getNextFrame();
        final w = frame.image.width.toDouble();
        final h = frame.image.height.toDouble();
        frame.image.dispose();

        final bubbles = await _ocrDataSource.recognizePage(localFiles[i]);
        print('DEBUG: Page ${i + 1} OCR found ${bubbles.length} bubbles');
        await _db.saveMangaPageCache(
          chapterId: chapterId,
          pageIndex: i,
          bubblesJson: jsonEncode(bubbles.map((b) => b.toJson()).toList()),
          imageWidth: w,
          imageHeight: h,
        );
      } catch (e) {
        print('WARN: OCR failed for page ${i + 1}: $e');
        // OCR failure for one page should not block the entire download
      }
      onProgress?.call(0.5 + (i + 1) / localFiles.length * 0.5);
    }

    return chapterDir.path;
  }

  @override
  Future<Map<int, List<MangaBubble>>> loadCachedBubblesForChapter(
    String chapterId,
    Map<int, ui.Size> imageSizes,
  ) async {
    final rows = await _db.getAllMangaPageCache(chapterId);
    final result = <int, List<MangaBubble>>{};
    for (final row in rows) {
      final pageIndex = row['page_index'] as int;
      final w = (row['image_width'] as num).toDouble();
      final h = (row['image_height'] as num).toDouble();
      if (w > 0 && h > 0) imageSizes[pageIndex] = ui.Size(w, h);

      final decoded = jsonDecode(row['bubbles_json'] as String) as List;
      result[pageIndex] =
          decoded.map((e) => MangaBubble.fromJson(e as Map<String, dynamic>)).toList();
    }
    return result;
  }

  @override
  Future<void> saveBubbleCache(
    String chapterId,
    int pageIndex,
    List<MangaBubble> bubbles,
    ui.Size imageSize,
  ) async {
    await _db.saveMangaPageCache(
      chapterId: chapterId,
      pageIndex: pageIndex,
      bubblesJson: jsonEncode(bubbles.map((b) => b.toJson()).toList()),
      imageWidth: imageSize.width,
      imageHeight: imageSize.height,
    );
  }

  // ── Local library ──────────────────────────────────────────────────────────

  @override
  Future<void> saveSeriesLocally(MangaSeries series) async {
    await _db.saveSeriesLocal({
      'id': series.id,
      'title': series.title,
      'title_jp': series.altTitle,
      'cover_url': series.coverUrl,
      'description': series.description,
      'status': series.status,
      'tags': jsonEncode(series.tags),
      'saved_at': DateTime.now().toIso8601String(),
    });
  }

  @override
  Future<void> saveChapterLocally({
    required MangaChapter chapter,
    required String mangaId,
    required String localPath,
  }) async {
    await _db.saveChapterLocal({
      'id': chapter.id,
      'manga_id': mangaId,
      'chapter_number': chapter.chapterNumber,
      'title': chapter.title,
      'page_count': chapter.pageCount,
      'local_path': localPath,
      'last_read_page': 0,
      'downloaded_at': DateTime.now().toIso8601String(),
    });
  }

  @override
  Future<List<MangaSeries>> getLocalSeries() async {
    final rows = await _db.getLocalSeries();
    print('DEBUG: getLocalSeries query returned ${rows.length} rows');
    return rows.map((row) {
      final tagsRaw = row['tags'] as String? ?? '[]';
      final tags = (jsonDecode(tagsRaw) as List).cast<String>();
      return MangaSeries(
        id: row['id'] as String,
        title: row['title'] as String,
        altTitle: row['title_jp'] as String?,
        coverUrl: row['cover_url'] as String?,
        description: row['description'] as String?,
        status: row['status'] as String?,
        tags: tags,
      );
    }).toList();
  }

  @override
  Future<List<MangaChapter>> getLocalChapters(String mangaId) async {
    final rows = await _db.getLocalChapters(mangaId);
    return rows.map((row) => MangaChapter(
      id: row['id'] as String,
      mangaId: mangaId,
      chapterNumber: row['chapter_number'] as String,
      title: row['title'] as String?,
      pageCount: row['page_count'] as int,
      isDownloaded: true,
      localPath: row['local_path'] as String?,
    )).toList();
  }

  @override
  Future<MangaChapter?> getMostRecentChapter() async {
    final row = await _db.getMostRecentChapter();
    if (row == null) return null;
    return MangaChapter(
      id: row['id'] as String,
      mangaId: row['manga_id'] as String,
      chapterNumber: row['chapter_number'] as String,
      title: row['title'] as String?,
      pageCount: row['page_count'] as int,
      isDownloaded: true,
      localPath: row['local_path'] as String?,
    );
  }

  @override
  Future<void> updateLastReadPage(String chapterId, int page) async {
    await _db.updateLastReadPage(chapterId, page);
  }
}
