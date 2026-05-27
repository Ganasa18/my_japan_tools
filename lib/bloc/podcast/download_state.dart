import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/domain/models/podcast/download_job.dart';

part 'download_state.freezed.dart';

@freezed
abstract class DownloadState with _$DownloadState {
  const factory DownloadState({
    @Default({}) Map<String, DownloadJob> activeJobs,
    String? errorMessage,
  }) = _DownloadState;
}
