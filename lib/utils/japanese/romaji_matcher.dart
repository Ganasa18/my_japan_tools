import 'dart:math';
import 'package:kana_kit/kana_kit.dart';

class RomajiMatcher {
  static const _kanaKit = KanaKit();

  /// Compares spoken text with target kana
  /// Normalizes both to Romaji and checks Levenshtein distance
  static bool isMatch(String spokenText, String targetKana) {
    final normalizedSpoken = _normalize(spokenText);
    final normalizedTarget = _normalize(targetKana);

    if (normalizedSpoken == normalizedTarget) return true;

    // Convert both to Romaji for a common comparison ground
    final romajiSpoken = _kanaKit.toRomaji(normalizedSpoken);
    final romajiTarget = _kanaKit.toRomaji(normalizedTarget);

    if (romajiSpoken == romajiTarget) return true;

    final distance = _levenshtein(romajiSpoken, romajiTarget);
    
    // Pass if distance is small relative to word length
    // For very short words (like "go"), allow 0 distance.
    // For longer words, allow 1.
    final threshold = romajiTarget.length <= 2 ? 0 : 1;
    return distance <= threshold;
  }

  static String _normalize(String text) {
    return text
        .replaceAll(RegExp(r'[、。！？\s]'), '') // Remove punctuation and whitespace
        .toLowerCase();
  }

  static int _levenshtein(String s1, String s2) {
    if (s1 == s2) return 0;
    if (s1.isEmpty) return s2.length;
    if (s2.isEmpty) return s1.length;

    List<int> v0 = List<int>.generate(s2.length + 1, (i) => i);
    List<int> v1 = List<int>.filled(s2.length + 1, 0);

    for (int i = 0; i < s1.length; i++) {
      v1[0] = i + 1;
      for (int j = 0; j < s2.length; j++) {
        int cost = (s1[i] == s2[j]) ? 0 : 1;
        v1[j + 1] = min(v1[j] + 1, min(v0[j + 1] + 1, v0[j] + cost));
      }
      for (int j = 0; j < v0.length; j++) {
        v0[j] = v1[j];
      }
    }

    return v0[s2.length];
  }
}
