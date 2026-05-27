import 'package:my_japan_tools/domain/models/ruby_segment.dart';

/// In-session cache for furigana analysis results.
/// Populated by VideoSubtitleSourceScreen before video playback starts,
/// so VideoPlayerScreen never calls FuriganaService during playback.
class FuriganaCache {
  FuriganaCache._();

  static final Map<String, List<RubySegment>> _cache = {};

  static void set(String text, List<RubySegment> segments) =>
      _cache[text] = segments;

  static List<RubySegment>? get(String text) => _cache[text];

  static bool has(String text) => _cache.containsKey(text);

  static int get size => _cache.length;

  /// Unmodifiable snapshot — used by [FuriganaStore.saveCache].
  static Map<String, List<RubySegment>> get entries =>
      Map.unmodifiable(_cache);

  /// Bulk-load from a persisted map (skips existing keys).
  static void loadAll(Map<String, List<RubySegment>> data) =>
      _cache.addAll(data);

  static void clear() => _cache.clear();
}
