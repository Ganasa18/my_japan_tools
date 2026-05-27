import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class YoutubeAudioExtractorService {
  final YoutubeExplode _yt = YoutubeExplode();

  Future<String> extractAudio(
    String videoId, {
    int bitrate = 128,
    void Function(double progress)? onProgress,
  }) async {
    final dir = await getApplicationDocumentsDirectory();
    final podcastDir = Directory(p.join(dir.path, 'podcast', 'audio'));
    if (!await podcastDir.exists()) {
      await podcastDir.create(recursive: true);
    }

    final filePath = p.join(podcastDir.path, '$videoId.m4a');
    final file = File(filePath);
    if (await file.exists()) {
      final existingSize = await file.length();
      if (existingSize > 10 * 1024) return filePath;
      await file.delete();
    }

    final manifest = await _yt.videos.streams.getManifest(
      videoId,
      ytClients: [YoutubeApiClient.ios, YoutubeApiClient.androidVr],
    );

    var audioStreams = manifest.audioOnly
        .where((s) => s.container.name == 'm4a')
        .toList();
    if (audioStreams.isEmpty) {
      audioStreams = manifest.audioOnly.toList();
    }
    if (audioStreams.isEmpty) {
      throw Exception('No audio stream found for $videoId');
    }

    final streamInfo = audioStreams.reduce(
      (a, b) =>
          (a.bitrate.bitsPerSecond / 1000 - bitrate).abs() <
              (b.bitrate.bitsPerSecond / 1000 - bitrate).abs()
          ? a
          : b,
    );

    final total = streamInfo.size.totalBytes;
    final sink = file.openWrite();
    int received = 0;

    try {
      final stream = _yt.videos.streams.get(streamInfo);
      await for (final chunk in stream) {
        sink.add(chunk);
        received += chunk.length;
        if (total > 0) onProgress?.call(received / total);
      }
    } finally {
      await sink.flush();
      await sink.close();
    }

    final written = await file.length();
    if (written < 1024) {
      await file.delete();
      throw Exception(
        'Audio extraction failed: only $written bytes written. Try again.',
      );
    }

    return filePath;
  }

  Future<List<Video>> getChannelEpisodes(String youtubeChannelId) async {
    try {
      final videos = await _yt.channels
          .getUploads(youtubeChannelId)
          .take(10)
          .toList()
          .timeout(const Duration(seconds: 15));
      return videos;
    } catch (e) {
      debugPrint("YOUTUBE_SERVICE: Error fetching episodes: $e");
      return [];
    }
  }

  Future<Video?> getVideoInfo(String urlOrId) async {
    try {
      final videoId = VideoId.parseVideoId(urlOrId) ?? urlOrId;
      return await _yt.videos.get(videoId);
    } catch (e) {
      debugPrint("YOUTUBE_SERVICE: Error getting video info: $e");
      return null;
    }
  }

  void dispose() {
    _yt.close();
  }
}
