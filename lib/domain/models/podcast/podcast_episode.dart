import 'package:freezed_annotation/freezed_annotation.dart';

part 'podcast_episode.freezed.dart';
part 'podcast_episode.g.dart';

@freezed
abstract class PodcastEpisode with _$PodcastEpisode {
  const factory PodcastEpisode({
    required String id,
    required String channelId,
    required String title,
    required String videoId,
    required int durationSeconds,
    String? thumbnailUrl,
    String? description,
    String? jlptLevel,
    @Default(false) bool isDownloaded,
    String? localAudioPath,
    String? localTranscriptPath,
    @Default(false) bool hasTranscript,
    @Default(false) bool hasTranslation,
    @Default(0) int downloadedBitrate,
    String? downloadedAt,
    @Default(0) double lastPlayedPosition,
    @Default(0) int playedPercent,
  }) = _PodcastEpisode;

  factory PodcastEpisode.fromJson(Map<String, dynamic> json) =>
      _$PodcastEpisodeFromJson(json);
}
