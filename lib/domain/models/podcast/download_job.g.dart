// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'download_job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DownloadJob _$DownloadJobFromJson(Map<String, dynamic> json) => _DownloadJob(
  episodeId: json['episodeId'] as String,
  episodeTitle: json['episodeTitle'] as String,
  status:
      $enumDecodeNullable(_$DownloadStatusEnumMap, json['status']) ??
      DownloadStatus.queued,
  progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
  transcribeDone: json['transcribeDone'] as bool? ?? false,
  furiganaDone: json['furiganaDone'] as bool? ?? false,
  errorMessage: json['errorMessage'] as String?,
);

Map<String, dynamic> _$DownloadJobToJson(_DownloadJob instance) =>
    <String, dynamic>{
      'episodeId': instance.episodeId,
      'episodeTitle': instance.episodeTitle,
      'status': _$DownloadStatusEnumMap[instance.status]!,
      'progress': instance.progress,
      'transcribeDone': instance.transcribeDone,
      'furiganaDone': instance.furiganaDone,
      'errorMessage': instance.errorMessage,
    };

const _$DownloadStatusEnumMap = {
  DownloadStatus.queued: 'queued',
  DownloadStatus.extracting: 'extracting',
  DownloadStatus.transcribing: 'transcribing',
  DownloadStatus.aligning: 'aligning',
  DownloadStatus.completed: 'completed',
  DownloadStatus.failed: 'failed',
};
