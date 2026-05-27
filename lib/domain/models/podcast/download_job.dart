import 'package:freezed_annotation/freezed_annotation.dart';

part 'download_job.freezed.dart';
part 'download_job.g.dart';

enum DownloadStatus { queued, extracting, transcribing, aligning, completed, failed }

@freezed
abstract class DownloadJob with _$DownloadJob {
  const factory DownloadJob({
    required String episodeId,
    required String episodeTitle,
    @Default(DownloadStatus.queued) DownloadStatus status,
    @Default(0.0) double progress,
    @Default(false) bool transcribeDone,
    @Default(false) bool furiganaDone,
    String? errorMessage,
  }) = _DownloadJob;

  factory DownloadJob.fromJson(Map<String, dynamic> json) =>
      _$DownloadJobFromJson(json);
}
