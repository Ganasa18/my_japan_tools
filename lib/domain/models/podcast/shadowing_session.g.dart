// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shadowing_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShadowingSession _$ShadowingSessionFromJson(Map<String, dynamic> json) =>
    _ShadowingSession(
      id: json['id'] as String,
      episodeId: json['episodeId'] as String,
      sentenceIndex: (json['sentenceIndex'] as num).toInt(),
      recordingPath: json['recordingPath'] as String,
      score: (json['score'] as num?)?.toDouble() ?? 0.0,
      feedbackPills:
          (json['feedbackPills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      aiFeedback: json['aiFeedback'] as String?,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$ShadowingSessionToJson(_ShadowingSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'episodeId': instance.episodeId,
      'sentenceIndex': instance.sentenceIndex,
      'recordingPath': instance.recordingPath,
      'score': instance.score,
      'feedbackPills': instance.feedbackPills,
      'aiFeedback': instance.aiFeedback,
      'createdAt': instance.createdAt,
    };
