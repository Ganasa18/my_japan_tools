// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kanji_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KanjiModel _$KanjiModelFromJson(Map<String, dynamic> json) => _KanjiModel(
  kanji: json['kanji'] as String,
  reading: json['reading'] as String,
  meaning: json['meaning'] as String,
  level: json['level'] as String,
  strokeCount: (json['strokeCount'] as num).toInt(),
  exampleWords: (json['exampleWords'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  svgPath: json['svgPath'] as String?,
);

Map<String, dynamic> _$KanjiModelToJson(_KanjiModel instance) =>
    <String, dynamic>{
      'kanji': instance.kanji,
      'reading': instance.reading,
      'meaning': instance.meaning,
      'level': instance.level,
      'strokeCount': instance.strokeCount,
      'exampleWords': instance.exampleWords,
      'svgPath': instance.svgPath,
    };
