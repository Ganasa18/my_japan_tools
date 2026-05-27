import 'package:flutter/foundation.dart';
import 'package:jp_transliterate/jp_transliterate.dart';
import 'package:my_japan_tools/core/services/furigana_service.dart';
import 'package:my_japan_tools/domain/models/podcast/sentence_segment.dart';
import 'package:my_japan_tools/domain/models/podcast/word_timestamp.dart';

class FuriganaAlignmentService {
  static final _kanjiRe = RegExp(r'[一-鿿㐀-䶿]');

  // Used for word-level alignment when segments already have Kuromoji tokenization.
  Future<List<WordTimestamp>> align(List<WordTimestamp> words) async {
    final List<WordTimestamp> aligned = [];
    for (int i = 0; i < words.length; i++) {
      final w = words[i];
      String? reading = w.reading;

      if (reading == null && _kanjiRe.hasMatch(w.word)) {
        // Try Kuromoji first for short words
        if (FuriganaService.isReady && w.word.length <= 100) {
          try {
            final segments = await FuriganaService.analyze(w.word);
            final readings = segments
                .where((s) => s.reading != null)
                .map((s) => s.reading!)
                .toList();
            if (readings.isNotEmpty) reading = readings.join();
          } catch (_) {}
        }

        // jp_transliterate fallback (no JVM, handles any length, no isKanji guard)
        if (reading == null) {
          try {
            final data = await JpTransliterate.transliterate(kanji: w.word);
            if (data.hiragana.isNotEmpty && data.hiragana != w.word) {
              reading = data.hiragana;
            }
          } catch (e) {
            debugPrint(
              '[FURIGANA ALIGN] jp_transliterate error for "${w.word}": $e',
            );
          }
        }
      }

      aligned.add(w.copyWith(reading: reading));
      if (i % 20 == 0) await Future.delayed(Duration.zero);
    }
    return aligned;
  }

  /// Uses jp_transliterate to add whole-sentence hiragana readings.
  /// No Kuromoji — avoids JVM OOM entirely.
  Future<List<SentenceSegment>> generateSegments(
    List<SentenceSegment> segments, {
    Function(double progress, String label)? onProgress,
  }) async {
    final List<SentenceSegment> results = [];

    for (int i = 0; i < segments.length; i++) {
      final seg = segments[i];
      onProgress?.call(
        (i + 1) / segments.length,
        'Analyzing text: ${i + 1}/${segments.length}',
      );

      // Skip if already has proper multi-word tokenization or already has a reading.
      final bool alreadyProcessed =
          seg.words.length > 1 ||
          (seg.words.length == 1 && seg.words[0].reading != null);

      if (alreadyProcessed) {
        results.add(seg);
      } else {
        String? reading;
        // Use regex check only — isKanji() may reject mixed Latin+Japanese text.
        if (_kanjiRe.hasMatch(seg.text)) {
          try {
            final data = await JpTransliterate.transliterate(kanji: seg.text);
            if (data.hiragana.isNotEmpty && data.hiragana != seg.text) {
              reading = data.hiragana;
            }
          } catch (e) {
            debugPrint(
              '[FURIGANA ALIGN] jp_transliterate error for segment $i: $e',
            );
          }
        }
        debugPrint(
          '[FURIGANA ALIGN] segment $i: ${reading != null ? "got reading" : "no kanji or error"}',
        );
        results.add(
          seg.copyWith(
            words: [
              WordTimestamp(
                word: seg.text,
                reading: reading,
                startTime: seg.startTime,
                endTime: seg.endTime,
              ),
            ],
          ),
        );
      }

      if (i % 10 == 0) await Future.delayed(Duration.zero);
    }

    return results;
  }
}
