import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/core/services/youtube_audio_extractor_service.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_channel.dart';
import 'package:my_japan_tools/domain/repositories/podcast/podcast_repository.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';

import 'package:my_japan_tools/core/services/connectivity_service.dart';

part 'podcast_channel_cubit.freezed.dart';

@freezed
abstract class PodcastChannelState with _$PodcastChannelState {
  const factory PodcastChannelState({
    @Default(false) bool isLoading,
    @Default([]) List<PodcastEpisode> episodes,
    @Default(true) bool isOnline,
    String? errorMessage,
  }) = _PodcastChannelState;
}

class PodcastChannelCubit extends Cubit<PodcastChannelState> {
  final YoutubeAudioExtractorService _youtubeService;
  final PodcastRepository _repository;
  final ConnectivityService _connectivity;

  PodcastChannelCubit(this._youtubeService, this._repository, this._connectivity) 
      : super(const PodcastChannelState());

  Future<void> loadChannelEpisodes(PodcastChannel channel) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isOnline: _connectivity.isOnline));
    
    if (!_connectivity.isOnline) {
      try {
        final downloaded = await _repository.getDownloadedEpisodes();
        final channelEpisodes = downloaded.where((ep) => ep.channelId == channel.id).toList();
        emit(state.copyWith(isLoading: false, episodes: channelEpisodes));
      } catch (e) {
        emit(state.copyWith(isLoading: false, errorMessage: 'Offline: Failed to load downloaded episodes'));
      }
      return;
    }

    try {
      final videos = await _youtubeService.getChannelEpisodes(channel.youtubeChannelId);
      
      final episodes = videos.map((v) => PodcastEpisode(
        id: v.id.value,
        channelId: channel.id,
        title: v.title,
        videoId: v.id.value,
        durationSeconds: v.duration?.inSeconds ?? 0,
        thumbnailUrl: v.thumbnails.mediumResUrl,
        description: v.description,
        isDownloaded: false,
      )).toList();

      final updatedEpisodes = await Future.wait(episodes.map((ep) async {
        final localEp = await _repository.getEpisodeById(ep.id);
        return localEp ?? ep;
      }));

      emit(state.copyWith(isLoading: false, episodes: updatedEpisodes));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
