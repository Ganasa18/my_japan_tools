import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_japan_tools/domain/models/ruby_segment.dart';

/// Persists furigana analysis results to disk so Kuromoji never re-runs
/// for a subtitle file that has already been processed.
///
/// Cache key  = hex hash of the subtitle content string.
/// Video tag  = video file path stored in SharedPreferences so the library
///              can show a "CACHED" badge without loading the cache file.
class FuriganaStore {
  FuriganaStore._();

  static const _processedKey = 'furigana_processed_paths_v1';

  // In-memory mirror so the library can read synchronously after markProcessed()
  static Set<String> _processedPaths = {};
  static bool _loaded = false;

  // ── Hash ──────────────────────────────────────────────────────────────────

  static String hashOf(String content) =>
      'v2_${content.hashCode.abs().toRadixString(16)}';

  // ── Directory ─────────────────────────────────────────────────────────────

  static Future<Directory> _cacheDir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory('${base.path}/furigana_cache');
    if (!dir.existsSync()) dir.createSync(recursive: true);
    return dir;
  }

  // ── Disk cache ────────────────────────────────────────────────────────────

  static Future<Map<String, List<RubySegment>>?> loadCache(
      String hash) async {
    try {
      final dir = await _cacheDir();
      final file = File('${dir.path}/$hash.json');
      if (!file.existsSync()) return null;
      final list = jsonDecode(await file.readAsString()) as List;
      return {
        for (final e in list)
          (e['text'] as String): (e['segs'] as List)
              .map((s) => RubySegment(
                    surface: s['s'] as String,
                    reading: s['r'] as String?,
                  ))
              .toList(),
      };
    } catch (e) {
      debugPrint('[FURIGANA_STORE] load error: $e');
      return null;
    }
  }

  static Future<void> saveCache(
      String hash, Map<String, List<RubySegment>> entries) async {
    try {
      final dir = await _cacheDir();
      final json = entries.entries
          .map((e) => {
                'text': e.key,
                'segs': e.value
                    .map((s) => {
                          's': s.surface,
                          if (s.reading != null) 'r': s.reading,
                        })
                    .toList(),
              })
          .toList();
      await File('${dir.path}/$hash.json').writeAsString(jsonEncode(json));
      debugPrint(
          '[FURIGANA_STORE] saved hash=$hash (${entries.length} entries)');
    } catch (e) {
      debugPrint('[FURIGANA_STORE] save error: $e');
    }
  }

  // ── Processed-path tracking ───────────────────────────────────────────────

  /// Call once on library init. Loads from disk into the in-memory set.
  static Future<void> ensureLoaded() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    _processedPaths = (prefs.getStringList(_processedKey) ?? []).toSet();
    _loaded = true;
  }

  /// Synchronous read — always up-to-date after [ensureLoaded] + [markProcessed].
  static Set<String> get processedPaths => _processedPaths;

  /// Mark a video path as "furigana ready". Updates in-memory immediately
  /// so the library shows the badge without a route refresh.
  static Future<void> markProcessed(String videoPath) async {
    if (videoPath.isEmpty) return;
    _processedPaths.add(videoPath);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_processedKey, _processedPaths.toList());
    debugPrint('[FURIGANA_STORE] marked processed: $videoPath');
  }
}
