import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/podcast/download_state.dart';
import 'package:my_japan_tools/core/services/furigana_alignment_service.dart';
import 'package:my_japan_tools/core/services/whisper_transcription_service.dart';
import 'package:my_japan_tools/core/services/youtube_audio_extractor_service.dart';
import 'package:my_japan_tools/domain/models/podcast/download_job.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/domain/repositories/podcast/podcast_repository.dart';

class DownloadCubit extends Cubit<DownloadState> {
  final PodcastRepository _repository;
  final YoutubeAudioExtractorService _extractor;
  final WhisperTranscriptionService _transcriber;
  final FuriganaAlignmentService _aligner;

  DownloadCubit(
    this._repository,
    this._extractor,
    this._transcriber,
    this._aligner,
  ) : super(const DownloadState());

  void checkStatus(String episodeId) {}

  Future<void> downloadAudio(PodcastEpisode episode) async {
    if (state.activeJobs.containsKey(episode.id)) {
      final existing = state.activeJobs[episode.id];
      if (existing?.status != DownloadStatus.failed) return;
    }

    final job = DownloadJob(
      episodeId: episode.id,
      episodeTitle: episode.title,
      status: DownloadStatus.extracting,
      progress: 0.0,
    );
    _updateJob(job);

    try {
      final audioPath = await _extractor.extractAudio(
        episode.videoId,
        onProgress: (p) => _updateJob(job.copyWith(progress: p)),
      );

      final updatedEpisode = episode.copyWith(
        isDownloaded: true,
        localAudioPath: audioPath,
        hasTranscript: false,
        downloadedAt: DateTime.now().toIso8601String(),
      );
      await _repository.saveEpisode(updatedEpisode);

      _updateJob(job.copyWith(status: DownloadStatus.completed, progress: 1.0));
      Future.delayed(const Duration(seconds: 3), () => _removeJob(episode.id));
    } catch (e) {
      _updateJob(job.copyWith(status: DownloadStatus.failed, errorMessage: e.toString()));
    }
  }

  Future<void> transcribeEpisode(PodcastEpisode episode) async {
    if (episode.localAudioPath == null) return;
    if (state.activeJobs.containsKey(episode.id)) {
      final existing = state.activeJobs[episode.id];
      if (existing?.status != DownloadStatus.failed) return;
    }

    final job = DownloadJob(
      episodeId: episode.id,
      episodeTitle: episode.title,
      status: DownloadStatus.transcribing,
      progress: 0.0,
    );
    _updateJob(job);

    try {
      final segments = await _transcriber.transcribe(
        episode.localAudioPath!,
        episode.id,
        durationSeconds: episode.durationSeconds,
      );
      _updateJob(job.copyWith(progress: 0.6));

      _updateJob(job.copyWith(status: DownloadStatus.aligning, progress: 0.6));
      final alignedSegments = await _aligner.generateSegments(
        segments,
        onProgress: (p, label) {
          _updateJob(job.copyWith(progress: 0.6 + (p * 0.4)));
        },
      );

      await _repository.saveSegments(alignedSegments);

      final updatedEpisode = episode.copyWith(hasTranscript: true);
      await _repository.saveEpisode(updatedEpisode);

      _updateJob(job.copyWith(status: DownloadStatus.completed, progress: 1.0));
      Future.delayed(const Duration(seconds: 3), () => _removeJob(episode.id));
    } catch (e) {
      _updateJob(job.copyWith(status: DownloadStatus.failed, errorMessage: e.toString()));
    }
  }

  Future<void> regenerateFurigana(PodcastEpisode episode) async {
    if (state.activeJobs.containsKey(episode.id)) {
      final existing = state.activeJobs[episode.id];
      if (existing?.status != DownloadStatus.failed) return;
    }

    final job = DownloadJob(
      episodeId: episode.id,
      episodeTitle: episode.title,
      status: DownloadStatus.aligning,
      progress: 0.0,
    );
    _updateJob(job);

    try {
      final segments = await _repository.getSegments(episode.id);
      debugPrint('FURIGANA_REGEN: Starting for ${episode.id}, ${segments.length} segments');
      final aligned = await _aligner.generateSegments(
        segments,
        onProgress: (p, label) {
          debugPrint('FURIGANA_REGEN: $label (${(p * 100).toInt()}%)');
          _updateJob(job.copyWith(progress: p));
        },
      );
      int withReading = 0;
      for (final s in aligned) {
        withReading += s.words.where((w) => w.reading != null).length;
      }
      debugPrint('FURIGANA_REGEN: Done. $withReading words with readings across ${aligned.length} segments.');
      await _repository.saveSegments(aligned);
      _updateJob(job.copyWith(status: DownloadStatus.completed, progress: 1.0));
      Future.delayed(const Duration(seconds: 3), () => _removeJob(episode.id));
    } catch (e) {
      debugPrint('FURIGANA_REGEN: Error: $e');
      _updateJob(job.copyWith(status: DownloadStatus.failed, errorMessage: e.toString()));
    }
  }

  void _updateJob(DownloadJob job) {
    final newJobs = Map<String, DownloadJob>.from(state.activeJobs);
    newJobs[job.episodeId] = job;
    emit(state.copyWith(activeJobs: newJobs));
  }

  void removeJob(String episodeId) => _removeJob(episodeId);

  void _removeJob(String episodeId) {
    final newJobs = Map<String, DownloadJob>.from(state.activeJobs);
    newJobs.remove(episodeId);
    emit(state.copyWith(activeJobs: newJobs));
  }
}
