// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'podcast_episode.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PodcastEpisode _$PodcastEpisodeFromJson(Map<String, dynamic> json) =>
    _PodcastEpisode(
      id: json['id'] as String,
      channelId: json['channelId'] as String,
      title: json['title'] as String,
      videoId: json['videoId'] as String,
      durationSeconds: (json['durationSeconds'] as num).toInt(),
      thumbnailUrl: json['thumbnailUrl'] as String?,
      description: json['description'] as String?,
      jlptLevel: json['jlptLevel'] as String?,
      isDownloaded: json['isDownloaded'] as bool? ?? false,
      localAudioPath: json['localAudioPath'] as String?,
      localTranscriptPath: json['localTranscriptPath'] as String?,
      hasTranscript: json['hasTranscript'] as bool? ?? false,
      hasTranslation: json['hasTranslation'] as bool? ?? false,
      downloadedBitrate: (json['downloadedBitrate'] as num?)?.toInt() ?? 0,
      downloadedAt: json['downloadedAt'] as String?,
      lastPlayedPosition: (json['lastPlayedPosition'] as num?)?.toDouble() ?? 0,
      playedPercent: (json['playedPercent'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PodcastEpisodeToJson(_PodcastEpisode instance) =>
    <String, dynamic>{
      'id': instance.id,
      'channelId': instance.channelId,
      'title': instance.title,
      'videoId': instance.videoId,
      'durationSeconds': instance.durationSeconds,
      'thumbnailUrl': instance.thumbnailUrl,
      'description': instance.description,
      'jlptLevel': instance.jlptLevel,
      'isDownloaded': instance.isDownloaded,
      'localAudioPath': instance.localAudioPath,
      'localTranscriptPath': instance.localTranscriptPath,
      'hasTranscript': instance.hasTranscript,
      'hasTranslation': instance.hasTranslation,
      'downloadedBitrate': instance.downloadedBitrate,
      'downloadedAt': instance.downloadedAt,
      'lastPlayedPosition': instance.lastPlayedPosition,
      'playedPercent': instance.playedPercent,
    };
