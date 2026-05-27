import 'package:my_japan_tools/domain/models/podcast/podcast_channel.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/domain/models/podcast/sentence_segment.dart';
import 'package:my_japan_tools/domain/models/podcast/shadowing_session.dart';

abstract class PodcastRepository {
  // Channels
  Future<List<PodcastChannel>> getChannels();
  Future<PodcastChannel?> getChannelById(String id);
  Future<void> saveChannel(PodcastChannel channel);
  Future<void> updateChannelFollowing(String id, bool isFollowing);

  // Episodes
  Future<List<PodcastEpisode>> getEpisodesByChannel(String channelId);
  Future<PodcastEpisode?> getEpisodeById(String id);
  Future<void> saveEpisode(PodcastEpisode episode);
  Future<List<PodcastEpisode>> getDownloadedEpisodes();
  Future<void> deleteEpisodeData(String episodeId);

  // Segments
  Future<List<SentenceSegment>> getSegments(String episodeId);
  Future<void> saveSegments(List<SentenceSegment> segments);

  // Sessions
  Future<List<ShadowingSession>> getSessions(String episodeId);
  Future<void> saveSession(ShadowingSession session);
}
