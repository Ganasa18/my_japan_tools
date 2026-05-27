import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_channel.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';

part 'podcast_library_state.freezed.dart';

@freezed
abstract class PodcastLibraryState with _$PodcastLibraryState {
  const factory PodcastLibraryState({
    @Default(false) bool isLoading,
    @Default([]) List<PodcastChannel> discoverChannels,
    @Default([]) List<PodcastChannel> followingChannels,
    @Default([]) List<PodcastEpisode> offlineEpisodes,
    @Default([]) List<PodcastEpisode> recentEpisodes,
    @Default(true) bool isOnline,
    String? errorMessage,
  }) = _PodcastLibraryState;
}
