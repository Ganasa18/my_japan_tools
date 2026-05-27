// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kana_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KanaModel _$KanaModelFromJson(Map<String, dynamic> json) => _KanaModel(
  kana: json['kana'] as String,
  romaji: json['romaji'] as String,
  group: json['group'] as String,
  audioUrl: json['audioUrl'] as String?,
);

Map<String, dynamic> _$KanaModelToJson(_KanaModel instance) =>
    <String, dynamic>{
      'kana': instance.kana,
      'romaji': instance.romaji,
      'group': instance.group,
      'audioUrl': instance.audioUrl,
    };
