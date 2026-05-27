import 'package:freezed_annotation/freezed_annotation.dart';

part 'podcast_channel.freezed.dart';
part 'podcast_channel.g.dart';

@freezed
abstract class PodcastChannel with _$PodcastChannel {
  const factory PodcastChannel({
    required String id,
    required String name,
    required String youtubeChannelId,
    String? description,
    String? thumbnailUrl,
    @Default([]) List<String> tags,
    @Default(false) bool isFollowing,
  }) = _PodcastChannel;

  factory PodcastChannel.fromJson(Map<String, dynamic> json) =>
      _$PodcastChannelFromJson(json);
}
