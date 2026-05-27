import 'dart:convert';
import 'package:my_japan_tools/core/database/database_helper.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_channel.dart';
import 'package:my_japan_tools/domain/models/podcast/podcast_episode.dart';
import 'package:my_japan_tools/domain/models/podcast/sentence_segment.dart';
import 'package:my_japan_tools/domain/models/podcast/shadowing_session.dart';
import 'package:my_japan_tools/domain/repositories/podcast/podcast_repository.dart';

class PodcastRepositoryImpl implements PodcastRepository {
  final DatabaseHelper _db;

  PodcastRepositoryImpl(this._db);

  @override
  Future<List<PodcastChannel>> getChannels() async {
    final rows = await _db.getPodcastChannels();
    return rows.map((row) => PodcastChannel.fromJson(_mapChannelRow(row))).toList();
  }

  @override
  Future<PodcastChannel?> getChannelById(String id) async {
    final row = await _db.getPodcastChannelById(id);
    if (row == null) return null;
    return PodcastChannel.fromJson(_mapChannelRow(row));
  }

  @override
  Future<void> saveChannel(PodcastChannel channel) async {
    final map = {
      'id': channel.id,
      'name': channel.name,
      'youtube_channel_id': channel.youtubeChannelId,
      'description': channel.description,
      'thumbnail_url': channel.thumbnailUrl,
      'tags': jsonEncode(channel.tags),
      'is_following': channel.isFollowing ? 1 : 0,
    };
    await _db.savePodcastChannel(map);
  }

  @override
  Future<void> updateChannelFollowing(String id, bool isFollowing) async {
    await _db.updatePodcastChannelFollowing(id, isFollowing);
  }

  @override
  Future<List<PodcastEpisode>> getEpisodesByChannel(String channelId) async {
    final rows = await _db.getPodcastEpisodesByChannel(channelId);
    return rows.map((row) => PodcastEpisode.fromJson(_mapEpisodeRow(row))).toList();
  }

  @override
  Future<PodcastEpisode?> getEpisodeById(String id) async {
    final row = await _db.getPodcastEpisodeById(id);
    if (row == null) return null;
    return PodcastEpisode.fromJson(_mapEpisodeRow(row));
  }

  @override
  Future<void> saveEpisode(PodcastEpisode episode) async {
    final map = {
      'id': episode.id,
      'channel_id': episode.channelId,
      'title': episode.title,
      'video_id': episode.videoId,
      'duration_seconds': episode.durationSeconds,
      'thumbnail_url': episode.thumbnailUrl,
      'description': episode.description,
      'jlpt_level': episode.jlptLevel,
      'is_downloaded': episode.isDownloaded ? 1 : 0,
      'local_audio_path': episode.localAudioPath,
      'local_transcript_path': episode.localTranscriptPath,
      'has_transcript': episode.hasTranscript ? 1 : 0,
      'has_translation': episode.hasTranslation ? 1 : 0,
      'downloaded_bitrate': episode.downloadedBitrate,
      'downloaded_at': episode.downloadedAt,
      'last_played_position': episode.lastPlayedPosition,
      'played_percent': episode.playedPercent,
    };
    await _db.savePodcastEpisode(map);
  }

  @override
  Future<List<PodcastEpisode>> getDownloadedEpisodes() async {
    final rows = await _db.getDownloadedEpisodes();
    return rows.map((row) => PodcastEpisode.fromJson(_mapEpisodeRow(row))).toList();
  }

  @override
  Future<void> deleteEpisodeData(String episodeId) async {
    await _db.deleteEpisodeData(episodeId);
  }

  @override
  Future<List<SentenceSegment>> getSegments(String episodeId) async {
    final rows = await _db.getEpisodeSegments(episodeId);
    return rows.map((row) {
      final map = Map<String, dynamic>.from(row);
      map['words'] = jsonDecode(row['words_json'] as String? ?? '[]');
      map['episodeId'] = row['episode_id'];
      map['index'] = row['segment_index'];
      map['startTime'] = (row['start_time'] as num?)?.toDouble() ?? 0.0;
      map['endTime'] = (row['end_time'] as num?)?.toDouble() ?? 0.0;
      return SentenceSegment.fromJson(map);
    }).toList();
  }

  @override
  Future<void> saveSegments(List<SentenceSegment> segments) async {
    final maps = segments.map((s) {
      return {
        'episode_id': s.episodeId,
        'segment_index': s.index,
        'text': s.text,
        'start_time': s.startTime,
        'end_time': s.endTime,
        'translation': s.translation,
        'words_json': jsonEncode(s.words.map((w) => w.toJson()).toList()),
      };
    }).toList();
    await _db.saveEpisodeSegments(maps);
  }

  @override
  Future<List<ShadowingSession>> getSessions(String episodeId) async {
    final rows = await _db.getShadowingSessions(episodeId);
    return rows.map((row) {
      final map = Map<String, dynamic>.from(row);
      map['episodeId'] = row['episode_id'];
      map['sentenceIndex'] = row['sentence_index'];
      map['recordingPath'] = row['recording_path'];
      map['feedbackPills'] = jsonDecode(row['feedback_pills_json'] as String);
      map['aiFeedback'] = row['ai_feedback'];
      map['createdAt'] = row['created_at'];
      return ShadowingSession.fromJson(map);
    }).toList();
  }

  @override
  Future<void> saveSession(ShadowingSession session) async {
    final map = {
      'id': session.id,
      'episode_id': session.episodeId,
      'sentence_index': session.sentenceIndex,
      'recording_path': session.recordingPath,
      'score': session.score,
      'feedback_pills_json': jsonEncode(session.feedbackPills),
      'ai_feedback': session.aiFeedback,
      'created_at': session.createdAt,
    };
    await _db.saveShadowingSession(map);
  }

  Map<String, dynamic> _mapChannelRow(Map<String, dynamic> row) {
    final map = Map<String, dynamic>.from(row);
    map['youtubeChannelId'] = row['youtube_channel_id'];
    map['thumbnailUrl'] = row['thumbnail_url'];
    map['tags'] = jsonDecode(row['tags'] as String);
    map['isFollowing'] = row['is_following'] == 1;
    return map;
  }

  Map<String, dynamic> _mapEpisodeRow(Map<String, dynamic> row) {
    final map = Map<String, dynamic>.from(row);
    map['channelId'] = row['channel_id'];
    map['videoId'] = row['video_id'];
    map['durationSeconds'] = row['duration_seconds'];
    map['thumbnailUrl'] = row['thumbnail_url'];
    map['jlptLevel'] = row['jlpt_level'];
    map['isDownloaded'] = row['is_downloaded'] == 1;
    map['localAudioPath'] = row['local_audio_path'];
    map['localTranscriptPath'] = row['local_transcript_path'];
    map['hasTranscript'] = row['has_transcript'] == 1;
    map['hasTranslation'] = row['has_translation'] == 1;
    map['downloadedBitrate'] = row['downloaded_bitrate'];
    map['downloadedAt'] = row['downloaded_at'];
    map['lastPlayedPosition'] = row['last_played_position'];
    map['playedPercent'] = row['played_percent'];
    return map;
  }
}
