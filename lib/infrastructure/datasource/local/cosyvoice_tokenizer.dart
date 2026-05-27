import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';

class CosyVoiceTokenizer {
  final Map<String, int> vocab;
  final List<String> merges;


  CosyVoiceTokenizer({
    required this.vocab,
    required this.merges,
  });

  static Future<CosyVoiceTokenizer> load({
    required String vocabPath,
    required String mergesPath,
  }) async {
    final vocabContent = await File(vocabPath).readAsString();
    final vocab = Map<String, int>.from(jsonDecode(vocabContent));
    
    // Debug info
    debugPrint("COSYVOICE VOCAB: Loaded ${vocab.length} tokens.");
    final firstKeys = vocab.keys.take(50).toList();
    debugPrint("COSYVOICE VOCAB SAMPLE: $firstKeys");

    final mergesContent = await File(mergesPath).readAsString();
    final merges = mergesContent
        .split('\n')
        .where((line) => line.isNotEmpty && !line.startsWith('#'))
        .toList();
    debugPrint("COSYVOICE MERGES: Loaded ${merges.length} pairs.");

    return CosyVoiceTokenizer(vocab: vocab, merges: merges);
  }

  static Map<int, String> _buildBytesToUnicode() {
    final Map<int, String> b2u = {};
    for (int b = '!'.codeUnitAt(0); b <= '~'.codeUnitAt(0); b++) {
      b2u[b] = String.fromCharCode(b);
    }
    for (int b = '¡'.codeUnitAt(0); b <= '¬'.codeUnitAt(0); b++) {
      b2u[b] = String.fromCharCode(b);
    }
    for (int b = '®'.codeUnitAt(0); b <= 'ÿ'.codeUnitAt(0); b++) {
      b2u[b] = String.fromCharCode(b);
    }
    
    int n = 0;
    for (int b = 0; b < 256; b++) {
      if (!b2u.containsKey(b)) {
        b2u[b] = String.fromCharCode(256 + n);
        n++;
      }
    }
    return b2u;
  }

  static final Map<int, String> bytesToUnicode = _buildBytesToUnicode();

  List<int> encode(String text) {
    if (text.isEmpty) return [];

    // 1. Convert text to "unicode bytes" representation
    final bytes = utf8.encode(text);
    final List<String> characters = bytes.map((b) => bytesToUnicode[b]!).toList();
    
    // 2. Initial BPE merge
    List<String> words = characters;
    
    // Convert merges to a set of pairs for faster lookup
    final Map<String, int> mergeMap = {};
    for (int i = 0; i < merges.length; i++) {
      final parts = merges[i].split(' ');
      if (parts.length == 2) {
        mergeMap[parts[0] + parts[1]] = i;
      }
    }

    // This is a simplified merge loop. For real performance, use a priority queue.
    bool changed = true;
    while (changed) {
      changed = false;
      int bestMergeIdx = -1;
      int bestPairIdx = -1;
      String bestPair = "";

      for (int i = 0; i < words.length - 1; i++) {
        final pair = words[i] + words[i + 1];
        if (mergeMap.containsKey(pair)) {
          final mIdx = mergeMap[pair]!;
          if (bestMergeIdx == -1 || mIdx < bestMergeIdx) {
            bestMergeIdx = mIdx;
            bestPairIdx = i;
            bestPair = pair;
          }
        }
      }

      if (bestMergeIdx != -1) {
        final newWords = <String>[];
        for (int i = 0; i < words.length; i++) {
          if (i == bestPairIdx) {
            newWords.add(bestPair);
            i++; // Skip next
          } else {
            newWords.add(words[i]);
          }
        }
        words = newWords;
        changed = true;
      }
    }

    // 3. Convert merged strings to IDs
    final List<int> ids = [];
    for (var word in words) {
      if (vocab.containsKey(word)) {
        ids.add(vocab[word]!);
      } else {
        // Fallback for unknown (shouldn't happen with byte-level BPE if all bytes are in vocab)
        debugPrint("COSYVOICE: Unknown token: $word");
      }
    }

    return ids;
  }
}
