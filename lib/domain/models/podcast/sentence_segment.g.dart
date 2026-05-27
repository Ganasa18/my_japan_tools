// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentence_segment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SentenceSegment _$SentenceSegmentFromJson(Map<String, dynamic> json) =>
    _SentenceSegment(
      episodeId: json['episodeId'] as String,
      index: (json['index'] as num).toInt(),
      text: json['text'] as String,
      startTime: (json['startTime'] as num).toDouble(),
      endTime: (json['endTime'] as num).toDouble(),
      translation: json['translation'] as String?,
      words:
          (json['words'] as List<dynamic>?)
              ?.map((e) => WordTimestamp.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$SentenceSegmentToJson(_SentenceSegment instance) =>
    <String, dynamic>{
      'episodeId': instance.episodeId,
      'index': instance.index,
      'text': instance.text,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'translation': instance.translation,
      'words': instance.words,
    };
