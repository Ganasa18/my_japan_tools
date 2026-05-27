import 'dart:io';
import 'package:path/path.dart' as p;

/// A lightweight in-session model for a locally picked video file.
class LocalVideoFile {
  final String path;

  const LocalVideoFile({required this.path});

  String get name => p.basenameWithoutExtension(path);
  String get extension => p.extension(path).replaceFirst('.', '').toUpperCase();

  File get file => File(path);

  int get sizeBytes {
    try {
      return file.lengthSync();
    } catch (_) {
      return 0;
    }
  }

  String get sizeLabel {
    final mb = sizeBytes / (1024 * 1024);
    return mb >= 1 ? '${mb.toStringAsFixed(1)} MB' : '${(sizeBytes / 1024).toStringAsFixed(0)} KB';
  }

  @override
  bool operator ==(Object other) => other is LocalVideoFile && other.path == path;

  @override
  int get hashCode => path.hashCode;
}
