import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/domain/models/podcast/download_job.dart';

part 'podcast_offline_state.freezed.dart';

@freezed
abstract class PodcastOfflineState with _$PodcastOfflineState {
  const factory PodcastOfflineState({
    @Default([]) List<PodcastEpisode> downloadedEpisodes,
    @Default([]) List<DownloadJob> activeJobs,
    @Default(0) int totalSizeBytes,
    @Default(500 * 1024 * 1024) int storageLimitBytes, // 500 MB mock limit
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _PodcastOfflineState;
}
