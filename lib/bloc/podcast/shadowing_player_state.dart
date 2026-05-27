import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/domain/models/podcast/sentence_segment.dart';
import 'package:my_japan_tools/domain/models/podcast/shadowing_session.dart';

part 'shadowing_player_state.freezed.dart';

@freezed
abstract class ShadowingPlayerState with _$ShadowingPlayerState {
  const factory ShadowingPlayerState({
    PodcastEpisode? episode,
    @Default([]) List<SentenceSegment> segments,
    @Default(0) int currentSegmentIndex,
    @Default(false) bool isPlaying,
    @Default(Duration.zero) Duration position,
    @Default(Duration.zero) Duration duration,
    @Default(false) bool isRecording,
    @Default(false) bool isLoading,
    @Default(0.0) double analysisProgress,
    String? processingLabel,
    @Default(false) bool isLooping,
    ShadowingSession? lastSession,
    String? errorMessage,
  }) = _ShadowingPlayerState;
}

extension ShadowingPlayerStateX on ShadowingPlayerState {
  SentenceSegment? get currentSegment =>
      segments.isNotEmpty && currentSegmentIndex < segments.length
          ? segments[currentSegmentIndex]
          : null;
}
