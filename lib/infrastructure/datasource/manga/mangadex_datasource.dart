import 'package:dio/dio.dart';
import 'package:my_japan_tools/domain/models/manga/manga_series.dart';
import 'package:my_japan_tools/domain/models/manga/manga_chapter.dart';

class MangaDexDataSource {
  final Dio _dio;
  static const String _baseUrl = 'https://api.mangadex.org';

  MangaDexDataSource(this._dio);

  void _checkIspBlock(dynamic data) {
    if (data is! Map) {
      final content = data.toString();
      if (content.contains('Internet Positif') || 
          content.contains('Internet Baik') ||
          content.contains('internetbaik.telkomsel.com')) {
        throw Exception('Access to MangaDex is blocked by your ISP (Internet Positif/Baik). Please use a VPN or Private DNS.');
      }
      throw Exception('Invalid response from MangaDex API: ${content.substring(0, content.length > 50 ? 50 : content.length)}...');
    }
  }

  Future<List<MangaSeries>> searchManga(String query, {int limit = 20, int offset = 0}) async {
    try {
      final queryParams = {
        'limit': limit,
        'offset': offset,
        'includes[]': 'cover_art',
        'order[followedCount]': 'desc',
        'order[rating]': 'desc',
        'availableTranslatedLanguage[]': 'ja',
      };

      if (query.isNotEmpty) {
        queryParams['title'] = query;
      }

      final response = await _dio.get('$_baseUrl/manga', queryParameters: queryParams);

      _checkIspBlock(response.data);

      final List data = response.data['data'] ?? [];
      return data.map((item) {
        final attributes = item['attributes'];
        final relationships = item['relationships'] as List;
        
        String? coverUrl;
        final coverRel = relationships.firstWhere(
          (rel) => rel['type'] == 'cover_art',
          orElse: () => null,
        );
        
        if (coverRel != null && coverRel['attributes'] != null) {
          final fileName = coverRel['attributes']['fileName'];
          coverUrl = 'https://uploads.mangadex.org/covers/${item['id']}/$fileName';
        }

        final altTitles = (attributes['altTitles'] as List?)?.firstWhere(
          (t) => (t as Map).isNotEmpty,
          orElse: () => null,
        ) as Map?;

        return MangaSeries(
          id: item['id'],
          title: attributes['title']['ja'] ?? attributes['title']['en'] ?? 'Unknown',
          altTitle: altTitles?.values.isNotEmpty == true ? altTitles!.values.first.toString() : null,
          description: attributes['description']['en'] ?? attributes['description']['ja'],
          coverUrl: coverUrl,
          tags: (attributes['tags'] as List?)
                  ?.map((t) => t['attributes']['name']['en'] as String)
                  .toList() ??
              [],
          availableLanguages: (attributes['availableTranslatedLanguages'] as List?)
                  ?.map((l) => l as String)
                  .toList() ??
              [],
          status: attributes['status'],
          lastUpdated: DateTime.tryParse(attributes['updatedAt'] ?? ''),
        );
      }).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<MangaChapter>> getChapterList(String mangaId) async {
    try {
      final response = await _dio.get('$_baseUrl/manga/$mangaId/feed', queryParameters: {
        'translatedLanguage[]': 'ja',
        'order[chapter]': 'desc',
        'limit': 100,
        'includes[]': 'scanlation_group',
      });
      
      _checkIspBlock(response.data);

      final List data = response.data['data'] ?? [];
      return data.map((item) {
        final attributes = item['attributes'];
        final relationships = item['relationships'] as List;
        
        String? groupName;
        final groupRel = relationships.firstWhere(
          (rel) => rel['type'] == 'scanlation_group',
          orElse: () => null,
        );
        if (groupRel != null && groupRel['attributes'] != null) {
          groupName = groupRel['attributes']['name'];
        }

        return MangaChapter(
          id: item['id'],
          mangaId: mangaId,
          chapterNumber: attributes['chapter'] ?? '0',
          title: attributes['title'],
          pageCount: attributes['pages'] ?? 0,
          scanlationGroup: groupName,
          publishAt: DateTime.tryParse(attributes['publishAt'] ?? ''),
        );
      // externalUrl != null means chapter is hosted on Pixiv/Twitter/etc —
      // the at-home server returns empty data[] for these, so skip them.
      }).where((ch) => ch.pageCount > 0).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<String>> getPageUrls(String chapterId) async {
    try {
      final response = await _dio.get('$_baseUrl/at-home/server/$chapterId');
      
      _checkIspBlock(response.data);

      final baseUrl = response.data['baseUrl'];
      final chapter = response.data['chapter'];
      final hash = chapter['hash'];
      final List fileNames = chapter['data'] ?? [];

      return fileNames.map((fileName) => '$baseUrl/data/$hash/$fileName').toList();
    } catch (e) {
      rethrow;
    }
  }
}
