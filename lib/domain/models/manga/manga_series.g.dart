// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manga_series.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MangaSeries _$MangaSeriesFromJson(Map<String, dynamic> json) => _MangaSeries(
  id: json['id'] as String,
  title: json['title'] as String,
  altTitle: json['altTitle'] as String?,
  description: json['description'] as String?,
  coverUrl: json['coverUrl'] as String?,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  availableLanguages:
      (json['availableLanguages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  originalLanguage: json['originalLanguage'] as String? ?? 'ja',
  status: json['status'] as String?,
  lastUpdated: json['lastUpdated'] == null
      ? null
      : DateTime.parse(json['lastUpdated'] as String),
  isFavorite: json['isFavorite'] as bool? ?? false,
);

Map<String, dynamic> _$MangaSeriesToJson(_MangaSeries instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'altTitle': instance.altTitle,
      'description': instance.description,
      'coverUrl': instance.coverUrl,
      'tags': instance.tags,
      'availableLanguages': instance.availableLanguages,
      'originalLanguage': instance.originalLanguage,
      'status': instance.status,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
      'isFavorite': instance.isFavorite,
    };
