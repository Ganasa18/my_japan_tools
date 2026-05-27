import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_library_state.dart';
import 'package:my_japan_tools/domain/repositories/podcast/podcast_repository.dart';
import 'package:my_japan_tools/presentation/podcast/data/curated_channels.dart';
import 'package:my_japan_tools/core/services/youtube_audio_extractor_service.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/core/services/connectivity_service.dart';

class PodcastLibraryCubit extends Cubit<PodcastLibraryState> {
  final PodcastRepository _repository;
  final YoutubeAudioExtractorService _youtubeService;
  final ConnectivityService _connectivityService;
  StreamSubscription? _connectivitySubscription;

  PodcastLibraryCubit(
    this._repository,
    this._youtubeService,
    this._connectivityService,
  ) : super(const PodcastLibraryState()) {
    _connectivitySubscription = _connectivityService.onConnectivityChanged.listen((isOnline) {
      emit(state.copyWith(isOnline: isOnline));
      if (isOnline) {
        loadLibrary();
      }
    });
  }

  Future<void> loadLibrary() async {
    if (state.isLoading) return;
    
    emit(state.copyWith(
      isLoading: true,
      isOnline: _connectivityService.isOnline,
      errorMessage: null,
    ));
    
    debugPrint("PODCAST_CUBIT: Loading library...");
    try {
      var channels = await _repository.getChannels().timeout(const Duration(seconds: 5));
      debugPrint("PODCAST_CUBIT: Channels fetched: ${channels.length}");
      
      // Seed if empty
      if (channels.isEmpty) {
        debugPrint("PODCAST_CUBIT: Seeding channels...");
        for (final channel in kCuratedChannels) {
          await _repository.saveChannel(channel);
        }
        channels = await _repository.getChannels();
      }

      final following = channels.where((c) => c.isFollowing).toList();
      final offline = await _repository.getDownloadedEpisodes();

      emit(state.copyWith(
        isLoading: false,
        discoverChannels: channels,
        followingChannels: following,
        offlineEpisodes: offline,
        recentEpisodes: offline, // show downloaded episodes immediately
      ));
      debugPrint("PODCAST_CUBIT: Main library data loaded.");

      // Only load recent episodes if online
      if (_connectivityService.isOnline) {
        _loadRecentEpisodes(channels);
      }
    } catch (e) {
      debugPrint("PODCAST_CUBIT: Error in loadLibrary: $e");
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }

  Future<void> toggleFollow(String channelId) async {
    try {
      final channel = await _repository.getChannelById(channelId);
      if (channel == null) return;

      final newStatus = !channel.isFollowing;
      await _repository.updateChannelFollowing(channelId, newStatus);
      
      await loadLibrary(); // Refresh
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> addEpisodeByUrl(String url) async {
    if (state.isLoading) return;
    
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final video = await _youtubeService.getVideoInfo(url);
      if (video == null) {
        emit(state.copyWith(isLoading: false, errorMessage: "Could not find video info."));
        return;
      }

      final episode = PodcastEpisode(
        id: video.id.value,
        channelId: 'custom',
        title: video.title,
        videoId: video.id.value,
        durationSeconds: video.duration?.inSeconds ?? 0,
        thumbnailUrl: video.thumbnails.mediumResUrl,
        isDownloaded: false,
      );

      // Add to recent episodes at the top
      final updatedRecent = [episode, ...state.recentEpisodes];
      
      emit(state.copyWith(
        isLoading: false,
        recentEpisodes: updatedRecent,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> _loadRecentEpisodes(List<dynamic> channels) async {
    try {
      final downloaded = state.offlineEpisodes;
      final downloadedIds = downloaded.map((e) => e.id).toSet();

      // Start with downloaded episodes, then append channel episodes (deduped)
      final recent = <PodcastEpisode>[...downloaded];

      for (var i = 0; i < channels.length && i < 2; i++) {
        final ch = channels[i];
        final videos = await _youtubeService.getChannelEpisodes(ch.youtubeChannelId);

        for (var v in videos.take(3)) {
          if (downloadedIds.contains(v.id.value)) continue;
          recent.add(PodcastEpisode(
            id: v.id.value,
            channelId: ch.id,
            title: v.title,
            videoId: v.id.value,
            durationSeconds: v.duration?.inSeconds ?? 0,
            thumbnailUrl: v.thumbnails.mediumResUrl,
            isDownloaded: false,
          ));
        }
      }

      emit(state.copyWith(recentEpisodes: recent));
    } catch (e) {
      // Silently fail for background loading
    }
  }
}
