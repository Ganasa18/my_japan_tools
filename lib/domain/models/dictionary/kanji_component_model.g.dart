// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kanji_component_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KanjiComponent _$KanjiComponentFromJson(Map<String, dynamic> json) =>
    _KanjiComponent(
      character: json['character'] as String,
      role: json['role'] as String,
      meaning: json['meaning'] as String?,
      position: json['position'] as String?,
      readingHint: json['reading_hint'] as String?,
    );

Map<String, dynamic> _$KanjiComponentToJson(_KanjiComponent instance) =>
    <String, dynamic>{
      'character': instance.character,
      'role': instance.role,
      'meaning': instance.meaning,
      'position': instance.position,
      'reading_hint': instance.readingHint,
    };
