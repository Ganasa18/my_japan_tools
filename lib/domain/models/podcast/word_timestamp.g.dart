// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_timestamp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WordTimestamp _$WordTimestampFromJson(Map<String, dynamic> json) =>
    _WordTimestamp(
      word: json['word'] as String,
      startTime: (json['startTime'] as num).toDouble(),
      endTime: (json['endTime'] as num).toDouble(),
      reading: json['reading'] as String?,
      meaning: json['meaning'] as String?,
      jlptLevel: json['jlptLevel'] as String?,
    );

Map<String, dynamic> _$WordTimestampToJson(_WordTimestamp instance) =>
    <String, dynamic>{
      'word': instance.word,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'reading': instance.reading,
      'meaning': instance.meaning,
      'jlptLevel': instance.jlptLevel,
    };
