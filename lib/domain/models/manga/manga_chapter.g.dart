// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manga_chapter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MangaChapter _$MangaChapterFromJson(Map<String, dynamic> json) =>
    _MangaChapter(
      id: json['id'] as String,
      mangaId: json['mangaId'] as String,
      chapterNumber: json['chapterNumber'] as String,
      title: json['title'] as String?,
      pageCount: (json['pageCount'] as num?)?.toInt() ?? 0,
      scanlationGroup: json['scanlationGroup'] as String?,
      publishAt: json['publishAt'] == null
          ? null
          : DateTime.parse(json['publishAt'] as String),
      isDownloaded: json['isDownloaded'] as bool? ?? false,
      localPath: json['localPath'] as String?,
      ocrStatus: json['ocrStatus'] as String? ?? 'pending',
      translatedPages: (json['translatedPages'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$MangaChapterToJson(_MangaChapter instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mangaId': instance.mangaId,
      'chapterNumber': instance.chapterNumber,
      'title': instance.title,
      'pageCount': instance.pageCount,
      'scanlationGroup': instance.scanlationGroup,
      'publishAt': instance.publishAt?.toIso8601String(),
      'isDownloaded': instance.isDownloaded,
      'localPath': instance.localPath,
      'ocrStatus': instance.ocrStatus,
      'translatedPages': instance.translatedPages,
    };
