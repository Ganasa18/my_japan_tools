import 'package:flutter/foundation.dart';
import 'package:kana_kit/kana_kit.dart';
import 'package:kuromoji/kuromoji.dart';
import 'package:my_japan_tools/domain/models/ruby_segment.dart';

class FuriganaService {
  static dynamic _tokenizer;
  static const _kanaKit = KanaKit();
  static Future<void>? _initFuture;
  static bool get isReady => _tokenizer != null;

  static Future<void> init() async {
    if (_tokenizer != null) return;
    if (_initFuture != null) return _initFuture;

    _initFuture = _doInit();
    return _initFuture;
  }

  static Future<void> _doInit() async {
    try {
      debugPrint("FURIGANA: Initializing Kuromoji...");
      _tokenizer = await TokenizerBuilder().build();
      debugPrint("FURIGANA: Kuromoji ready.");
    } catch (e) {
      debugPrint("FURIGANA ERROR: $e");
      _initFuture = null; // Allow retry
      rethrow;
    }
  }

  /// Release the tokenizer after pre-analysis is complete.
  /// Frees JVM heap so video playback doesn't compete with the dictionary.
  static void dispose() {
    _tokenizer = null;
    _initFuture = null;
  }

  static final _kanjiRegex = RegExp(r'[\u4e00-\u9faf\u3400-\u4dbf]');

  static Future<List<RubySegment>> analyze(String text) async {
    if (text.isEmpty) return [];

    // Optimization: If no Kanji, no need to tokenize for furigana
    if (!_kanjiRegex.hasMatch(text)) {
      return [RubySegment(surface: text)];
    }

    if (_tokenizer == null) {
      await init();
    }

    if (_tokenizer == null) return [RubySegment(surface: text)];

    try {
      final tokens = _tokenizer!.tokenize(text);
      final List<RubySegment> segments = [];
      int readingsFound = 0;

      for (var i = 0; i < tokens.length; i++) {
        final t = tokens[i];
        if (i == 0) {
          debugPrint("FURIGANA TOKEN KEYS: ${t.keys}");
          debugPrint("FURIGANA TOKEN 0: $t");
        }
        final String surface = t['surface_form'] ?? t['surface'] ?? "";
        final String? readingKatakana =
            (t['reading'] as String?) ?? (t['pronunciation'] as String?);
        
        if (readingKatakana != null &&
            readingKatakana != "*" &&
            readingKatakana != surface) {
          final hiragana = _kanaKit.toHiragana(readingKatakana);
          segments.add(RubySegment(surface: surface, reading: hiragana));
          readingsFound++;
        } else {
          segments.add(RubySegment(surface: surface));
        }
      }
      debugPrint("FURIGANA: Analyzed text length ${text.length}, found $readingsFound readings in ${tokens.length} tokens.");
      return segments;
    } catch (e) {
      debugPrint("FURIGANA ANALYZE ERROR: $e");
      // If OOM happens, we might want to clear some references if possible,
      // but in Dart we just return fallback.
      return [RubySegment(surface: text)];
    }
  }
}
