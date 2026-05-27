import 'dart:io';
import 'package:path/path.dart' as p;

class YoutubeVideoItem {
  final String videoId;
  final String title;
  final String? thumbnailUrl;
  final Duration? duration;
  final String localPath;

  const YoutubeVideoItem({
    required this.videoId,
    required this.title,
    this.thumbnailUrl,
    this.duration,
    required this.localPath,
  });

  File get file => File(localPath);
  bool get isDownloaded => localPath.isNotEmpty && file.existsSync();
  String get fileName => p.basename(localPath);

  String get durationLabel {
    if (duration == null) return '';
    final m = duration!.inMinutes;
    final s = (duration!.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String get sizeLabel {
    if (!isDownloaded) return '';
    try {
      final bytes = file.lengthSync();
      final mb = bytes / (1024 * 1024);
      return mb >= 1 ? '${mb.toStringAsFixed(1)} MB' : '${(bytes / 1024).toStringAsFixed(0)} KB';
    } catch (_) {
      return '';
    }
  }

  Map<String, dynamic> toJson() => {
        'videoId': videoId,
        'title': title,
        'thumbnailUrl': thumbnailUrl,
        'durationMs': duration?.inMilliseconds,
        'localPath': localPath,
      };

  factory YoutubeVideoItem.fromJson(Map<String, dynamic> json) => YoutubeVideoItem(
        videoId: json['videoId'] as String,
        title: json['title'] as String,
        thumbnailUrl: json['thumbnailUrl'] as String?,
        duration: json['durationMs'] != null
            ? Duration(milliseconds: json['durationMs'] as int)
            : null,
        localPath: json['localPath'] as String,
      );

  @override
  bool operator ==(Object other) => other is YoutubeVideoItem && other.videoId == videoId;

  @override
  int get hashCode => videoId.hashCode;
}
