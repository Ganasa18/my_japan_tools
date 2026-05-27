import 'dart:async';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/core/services/furigana_alignment_service.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/domain/models/podcast/sentence_segment.dart';
import 'package:my_japan_tools/domain/models/podcast/shadowing_session.dart';
import 'package:my_japan_tools/core/services/shadowing_score_service.dart';
import 'package:my_japan_tools/domain/repositories/ai/ai_repository.dart';
import 'package:my_japan_tools/domain/repositories/podcast/podcast_repository.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ShadowingPlayerCubit extends Cubit<ShadowingPlayerState> {
  final PodcastRepository _repository;
  final AIRepository _aiRepository;
  final ShadowingScoreService _scoreService;
  final FuriganaAlignmentService _aligner;
  final AudioPlayer _player = AudioPlayer();
  final AudioRecorder _recorder = AudioRecorder();

  StreamSubscription? _positionSub;
  StreamSubscription? _playerStateSub;
  DateTime? _recordingStartTime;

  ShadowingPlayerCubit(
    this._repository,
    this._aiRepository,
    this._scoreService,
    this._aligner,
  ) : super(const ShadowingPlayerState());

  Future<void> loadEpisode(PodcastEpisode episode) async {
    if (state.episode?.id == episode.id && state.segments.isNotEmpty) return;

    emit(state.copyWith(isLoading: true, episode: episode));
    try {
      await _player.stop(); // Stop previous if any

      var segments = await _repository.getSegments(episode.id);

      final List<SentenceSegment> finalSegments;
      // Only analyze if words are completely missing (never tokenized at all).
      // Do NOT retry OOM fallbacks here — audio player + Kuromoji causes OOM.
      bool needsAnalysis = segments.any((s) => s.words.isEmpty);

      if (needsAnalysis) {
        emit(state.copyWith(
          processingLabel: 'Analyzing Furigana...',
          analysisProgress: 0.0,
        ));
        finalSegments = await _aligner.generateSegments(
          segments,
          onProgress: (progress, label) {
            emit(state.copyWith(
              analysisProgress: progress,
              processingLabel: label,
            ));
          },
        );

        int wordsWithReadings = 0;
        for (var s in finalSegments) {
          wordsWithReadings += s.words.where((w) => w.reading != null).length;
        }
        debugPrint("SHADOWING CUBIT: Generated ${finalSegments.length} segments with $wordsWithReadings words having furigana.");
        _logSegmentFurigana(finalSegments);

        // Save back to repository
        await _repository.saveSegments(finalSegments);
      } else {
        finalSegments = segments;
        debugPrint("SHADOWING CUBIT: Loaded ${segments.length} segments from cache.");
        _logSegmentFurigana(finalSegments);
      }

      if (episode.localAudioPath != null) {
        await _player.setFilePath(episode.localAudioPath!);
      } else {
        throw Exception('Audio not downloaded');
      }

      emit(
        state.copyWith(
          isLoading: false,
          segments: finalSegments,
          duration: _player.duration ?? Duration.zero,
        ),
      );

      _setupListeners();
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void _logSegmentFurigana(List<SentenceSegment> segments) {
    for (final s in segments) {
      final hasKanji = s.words.any((w) => RegExp(r'[一-龯㐀-䶿]').hasMatch(w.word));
      if (!hasKanji) continue;
      final wordInfo = s.words.map((w) => '${w.word}→${w.reading ?? "NULL"}').join(', ');
      debugPrint('FURIGANA_CHECK [${s.index}] "${s.text}" | $wordInfo');
    }
  }

  void _setupListeners() {
    _positionSub?.cancel();
    _positionSub = _player.positionStream.listen((pos) {
      final index = _findSegmentIndex(pos.inMilliseconds / 1000.0);
      emit(state.copyWith(position: pos, currentSegmentIndex: index));

      // Handle looping
      if (state.isLooping && state.currentSegment != null) {
        if (pos.inSeconds >= state.currentSegment!.endTime) {
          _player.seek(
            Duration(
              milliseconds: (state.currentSegment!.startTime * 1000).toInt(),
            ),
          );
        }
      }
    });

    _playerStateSub?.cancel();
    _playerStateSub = _player.playerStateStream.listen((s) {
      emit(state.copyWith(isPlaying: s.playing));
    });
  }

  void toggleLooping() {
    emit(state.copyWith(isLooping: !state.isLooping));
  }

  int _findSegmentIndex(double time) {
    for (var i = 0; i < state.segments.length; i++) {
      if (time >= state.segments[i].startTime &&
          time <= state.segments[i].endTime) {
        return i;
      }
    }
    return state.currentSegmentIndex;
  }

  Future<void> play() async {
    if (state.analysisProgress > 0 && state.analysisProgress < 1.0) return;
    await _player.play();
  }
  Future<void> pause() => _player.pause();
  Future<void> seek(Duration pos) => _player.seek(pos);

  Future<void> startRecording() async {
    if (state.analysisProgress > 0 && state.analysisProgress < 1.0) return;
    if (await _recorder.hasPermission()) {
      final dir = await getTemporaryDirectory();
      final path = p.join(
        dir.path,
        'shadowing_${DateTime.now().millisecondsSinceEpoch}.m4a',
      );

      await _recorder.start(const RecordConfig(), path: path);
      _recordingStartTime = DateTime.now();
      emit(state.copyWith(isRecording: true));
    }
  }

  Future<String?> stopRecordingAndScore({List<double>? peaks}) async {
    final path = await _recorder.stop();
    final duration = DateTime.now().difference(
      _recordingStartTime ?? DateTime.now(),
    );

    emit(state.copyWith(isRecording: false));

    if (state.currentSegment != null && state.episode != null) {
      final score = await _scoreService.calculateScore(
        nativeAudioPath: state.episode!.localAudioPath ?? '',
        recordingPath: path ?? '',
        segment: state.currentSegment!,
        recordingDuration: duration,
        recordingPeaks: peaks,
      );

      final session = ShadowingSession(
        id: 'session_${DateTime.now().millisecondsSinceEpoch}',
        episodeId: state.episode!.id,
        sentenceIndex: state.currentSegmentIndex,
        recordingPath: path ?? '',
        score: score,
        feedbackPills: _scoreService.generateFeedbackPills(score),
        createdAt: DateTime.now().toIso8601String(),
      );

      await _repository.saveSession(session);
      emit(state.copyWith(lastSession: session));
    }

    return path;
  }

  void setSpeed(double speed) {
    _player.setSpeed(speed);
  }

  void seekToSentence(int index) {
    if (index >= 0 && index < state.segments.length) {
      final segment = state.segments[index];
      _player.seek(Duration(milliseconds: (segment.startTime * 1000).round()));
      emit(state.copyWith(currentSegmentIndex: index));
    }
  }

  void nextSentence() => seekToSentence(state.currentSegmentIndex + 1);
  void previousSentence() => seekToSentence(state.currentSegmentIndex - 1);

  Future<void> getAIFeedback() async {
    if (state.lastSession == null) return;

    emit(state.copyWith(isLoading: true));
    try {
      final feedback = await _aiRepository.generateShadowingFeedback(
        originalText: state.currentSegment?.text ?? '',
        score: state.lastSession!.score,
        feedbackPills: state.lastSession!.feedbackPills,
      );

      final updatedSession = state.lastSession!.copyWith(aiFeedback: feedback);
      await _repository.saveSession(updatedSession);
      emit(state.copyWith(isLoading: false, lastSession: updatedSession));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _positionSub?.cancel();
    _playerStateSub?.cancel();
    _player.dispose();
    _recorder.dispose();
    return super.close();
  }
}
