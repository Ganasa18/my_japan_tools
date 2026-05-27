import 'dart:io';
import 'package:ffmpeg_kit_flutter_new_min/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new_min/return_code.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import 'package:my_japan_tools/presentation/video_learning/models/youtube_video_item.dart';
import 'package:my_japan_tools/utils/logger/logger.dart';

class YoutubeDownloader {
  /// Downloads the highest-bitrate muxed (audio+video) stream — max 360p.
  static Future<YoutubeVideoItem> downloadMuxed({
    required Video meta,
    required void Function(double progress) onProgress,
  }) async {
    AppLogger.debug('downloadMuxed: start — ${meta.id.value} "${meta.title}"');
    final yt = YoutubeExplode();
    try {
      final manifest = await yt.videos.streams.getManifest(meta.id);
      final info = manifest.muxed.withHighestBitrate();
      AppLogger.debug('downloadMuxed: stream selected — ${info.qualityLabel} ${info.size}');
      final outputPath = await _buildOutputPath(meta.id.value);
      await _writeStream(info, outputPath, (p) => onProgress(p));
      AppLogger.debug('downloadMuxed: done → $outputPath');
      return _buildItem(meta, outputPath);
    } catch (e, st) {
      AppLogger.error('downloadMuxed: failed', error: e, stackTrace: st);
      rethrow;
    } finally {
      yt.close();
    }
  }

  /// Downloads best video-only + audio-only streams, then merges with FFmpeg.
  /// Calls [onProgress] with a value 0.0–1.0 and a step description label.
  static Future<YoutubeVideoItem> downloadHighQuality({
    required Video meta,
    required void Function(double progress, String label) onProgress,
    int maxHeight = 480,
  }) async {
    AppLogger.debug('downloadHighQuality: start — ${meta.id.value} "${meta.title}" maxHeight=$maxHeight');
    final yt = YoutubeExplode();
    try {
      final manifest = await yt.videos.streams.getManifest(meta.id);

      // Prefer MP4 containers up to maxHeight
      final videoInfos = manifest.videoOnly
          .where((s) => s.container.name == 'mp4')
          .where((s) => _heightFromLabel(s.qualityLabel) <= maxHeight)
          .toList();
      // Fallback: any container, same cap
      final videoPool = videoInfos.isNotEmpty
          ? videoInfos
          : manifest.videoOnly
                .where((s) => _heightFromLabel(s.qualityLabel) <= maxHeight)
                .toList();
      // If somehow nothing passes the cap, take the highest bitrate muxed fallback
      final videoInfo = videoPool.isNotEmpty
          ? videoPool.reduce(
              (a, b) =>
                  a.bitrate.bitsPerSecond >= b.bitrate.bitsPerSecond ? a : b,
            )
          : manifest.videoOnly.withHighestBitrate();

      final audioInfos = manifest.audioOnly
          .where((s) => s.container.name == 'mp4')
          .toList();
      final audioInfo = audioInfos.isNotEmpty
          ? audioInfos.withHighestBitrate()
          : manifest.audioOnly.withHighestBitrate();

      final qualityLabel = videoInfo.qualityLabel; // e.g. "1080p"
      AppLogger.debug('downloadHighQuality: video=${videoInfo.qualityLabel} ${videoInfo.size}, audio=${audioInfo.qualityLabel} ${audioInfo.size}');
      final id = meta.id.value;
      final dir = await _youtubeDir();
      final videoTmp = '${dir.path}/${id}_v.tmp';
      final audioTmp = '${dir.path}/${id}_a.tmp';
      final outputPath = '${dir.path}/$id.mp4';

      // Phase 1: video stream (0 → 50%)
      await _writeStream(videoInfo, videoTmp, (p) {
        onProgress(p * 0.5, 'Video ($qualityLabel) ${(p * 100).toStringAsFixed(1)}%');
      });

      // Phase 2: audio stream (50 → 85%)
      await _writeStream(audioInfo, audioTmp, (p) {
        onProgress(0.5 + p * 0.35, 'Audio ${(p * 100).toStringAsFixed(1)}%');
      });

      // Phase 3: FFmpeg merge (85 → 100%)
      onProgress(0.85, 'Merging streams...');
      AppLogger.debug('downloadHighQuality: FFmpeg merge start');
      final session = await FFmpegKit.execute(
        '-y -i "$videoTmp" -i "$audioTmp" -map 0:v:0 -map 1:a:0 -c copy "$outputPath"',
      );
      final rc = await session.getReturnCode();
      AppLogger.debug('downloadHighQuality: FFmpeg rc=$rc');

      // Cleanup temp files regardless of FFmpeg result
      try {
        await File(videoTmp).delete();
      } catch (_) {}
      try {
        await File(audioTmp).delete();
      } catch (_) {}

      if (!ReturnCode.isSuccess(rc)) {
        final logs = await session.getOutput();
        AppLogger.error('downloadHighQuality: FFmpeg failed\n$logs');
        throw Exception('FFmpeg merge failed (rc: $rc). Try 360p instead.');
      }

      onProgress(1.0, 'Done!');
      AppLogger.debug('downloadHighQuality: done → $outputPath');
      return _buildItem(meta, outputPath);
    } catch (e, st) {
      AppLogger.error('downloadHighQuality: failed', error: e, stackTrace: st);
      rethrow;
    } finally {
      yt.close();
    }
  }

  // ── Helpers ─────────────────────────────────────────────────────────────────

  // Downloads in 10 MB segments using Range headers to bypass YouTube throttling.
  static Future<void> _writeStream(
    StreamInfo info,
    String path,
    void Function(double) onProgress,
  ) async {
    AppLogger.debug('_writeStream: begin — $path (${info.size})');
    final total = info.size.totalBytes;
    final file = File(path);
    final sink = file.openWrite();
    final client = http.Client();
    int received = 0;
    int lastLoggedTenth = -1;
    const segmentSize = 10 * 1024 * 1024; // 10 MB per request

    try {
      int start = 0;
      while (start < total) {
        final end = (start + segmentSize - 1).clamp(0, total - 1);
        AppLogger.debug('_writeStream: segment $start–$end');

        final request = http.Request('GET', info.url)
          ..headers['Range'] = 'bytes=$start-$end'
          ..headers['User-Agent'] =
              'com.google.android.youtube/17.31.35 (Linux; U; Android 11) gzip';

        final response = await client
            .send(request)
            .timeout(const Duration(seconds: 30));

        await for (final chunk in response.stream.timeout(
          const Duration(seconds: 30),
          onTimeout: (s) =>
              s.addError(Exception('Segment $start stalled — no data for 30s')),
        )) {
          sink.add(chunk);
          received += chunk.length;
          final progress = total > 0 ? received / total : 0.0;
          onProgress(progress);
          final tenth = (progress * 10).floor();
          if (tenth > lastLoggedTenth) {
            lastLoggedTenth = tenth;
            AppLogger.debug(
              '_writeStream: ${(progress * 100).toStringAsFixed(0)}% ($received / $total bytes)',
            );
          }
        }

        start = end + 1;
      }
      AppLogger.debug('_writeStream: complete — $received / $total bytes');
    } finally {
      client.close();
      await sink.flush();
      await sink.close();
    }
  }

  static Future<String> _buildOutputPath(String videoId) async {
    final dir = await _youtubeDir();
    return '${dir.path}/$videoId.mp4';
  }

  /// Parses "720p", "1080p60", "480p" → height as int (0 if unparseable).
  static int _heightFromLabel(String label) {
    final match = RegExp(r'(\d+)').firstMatch(label);
    return match != null ? int.parse(match.group(1)!) : 0;
  }

  static Future<Directory> _youtubeDir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory('${base.path}/youtube');
    await dir.create(recursive: true);
    return dir;
  }

  static YoutubeVideoItem _buildItem(Video meta, String localPath) =>
      YoutubeVideoItem(
        videoId: meta.id.value,
        title: meta.title,
        thumbnailUrl: meta.thumbnails.highResUrl,
        duration: meta.duration,
        localPath: localPath,
      );
}
