import 'dart:async';
import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/podcast/podcast_offline_state.dart';
import 'package:my_japan_tools/domain/repositories/podcast/podcast_repository.dart';
import 'package:my_japan_tools/bloc/podcast/download_cubit.dart';

import 'package:my_japan_tools/core/services/youtube_audio_extractor_service.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';

class PodcastOfflineCubit extends Cubit<PodcastOfflineState> {
  final PodcastRepository _repository;
  final DownloadCubit _downloadCubit;
  final YoutubeAudioExtractorService _youtubeService;
  StreamSubscription? _downloadSub;

  PodcastOfflineCubit(
    this._repository, 
    this._downloadCubit,
    this._youtubeService,
  ) : super(const PodcastOfflineState()) {
    _init();
  }

  Future<void> startDownloadFromUrl(String url) async {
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

      _downloadCubit.downloadAudio(episode);
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void _init() {
    loadContent();
    _downloadSub = _downloadCubit.stream.listen((dState) {
      emit(state.copyWith(activeJobs: dState.activeJobs.values.toList()));
      if (dState.activeJobs.isEmpty) {
        loadContent(); // Refresh if downloads completed
      }
    });
  }

  Future<void> loadContent() async {
    emit(state.copyWith(isLoading: true));
    try {
      final episodes = await _repository.getDownloadedEpisodes();
      
      int totalSize = 0;
      for (final ep in episodes) {
        if (ep.localAudioPath != null) {
          final file = File(ep.localAudioPath!);
          if (await file.exists()) {
            totalSize += await file.length();
          }
        }
      }

      emit(state.copyWith(
        isLoading: false,
        downloadedEpisodes: episodes,
        totalSizeBytes: totalSize,
        activeJobs: _downloadCubit.state.activeJobs.values.toList(),
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void transcribeEpisode(PodcastEpisode episode) {
    _downloadCubit.transcribeEpisode(episode);
  }

  void regenerateFurigana(PodcastEpisode episode) {
    _downloadCubit.regenerateFurigana(episode);
  }

  Future<void> deleteEpisode(String id) async {
    try {
      final episode = state.downloadedEpisodes.where((e) => e.id == id).firstOrNull;
      if (episode?.localAudioPath != null) {
        final audioFile = File(episode!.localAudioPath!);
        if (await audioFile.exists()) await audioFile.delete();
      }
      await _repository.deleteEpisodeData(id);
      await loadContent();
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _downloadSub?.cancel();
    return super.close();
  }
}
