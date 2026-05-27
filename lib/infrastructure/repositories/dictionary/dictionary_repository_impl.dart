// ignore_for_file: curly_braces_in_flow_control_structures

import 'package:kana_kit/kana_kit.dart';
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/domain/models/dictionary/vocab_model.dart';
import 'package:my_japan_tools/domain/repositories/dictionary/dictionary_repository.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/asset_json_datasource.dart';

class DictionaryRepositoryImpl implements DictionaryRepository {
  final AssetJsonDataSource _assetDataSource;

  DictionaryRepositoryImpl(this._assetDataSource);

  List<DictionaryEntry>? _cache;
  List<VocabEntry>? _vocabCache;

  @override
  Future<List<DictionaryEntry>> getEntries({String? level}) async {
    if (_cache == null) {
      final levels = ['n5', 'n4', 'n3', 'n2', 'n1'];
      final List<DictionaryEntry> allEntries = [];

      for (final lvl in levels) {
        try {
          final data = await _assetDataSource.loadJsonList(
            'assets/data/kanji_mnemonics_$lvl.json',
          );
          allEntries.addAll(data.map((json) => DictionaryEntry.fromJson(json)));
        } catch (e) {
          // Skip if file doesn't exist or is empty
          continue;
        }
      }
      _cache = allEntries;
    }

    if (level != null) {
      return _cache!
          .where((e) => e.level.toUpperCase() == level.toUpperCase())
          .toList();
    }
    return _cache!;
  }

  final _kanaKit = const KanaKit();

  @override
  Future<List<DictionaryEntry>> searchEntries(String query) async {
    final all = await getEntries();
    if (query.isEmpty) return all;

    final q = query.trim().toLowerCase();
    final h = _kanaKit.toHiragana(q);
    final k = _kanaKit.toKatakana(q);

    return all.where((e) {
      // 1. Meaning match (ID & EN)
      if (e.meaning.toLowerCase().contains(q) ||
          e.meaningId.toLowerCase().contains(q))
        return true;

      // 2. Kanji match
      if (e.kanji.contains(q)) return true;

      // 3. Reading match (On-yomi/Kun-yomi)
      // Check directly against original query (could be Romaji or Kana)
      if (e.onYomi.contains(q) || e.kunYomi.contains(q)) return true;

      // Check against converted variants (Hiragana/Katakana)
      if (e.onYomi.contains(k) || e.onYomi.contains(h)) return true;
      if (e.kunYomi.contains(h) || e.kunYomi.contains(k)) return true;

      // 4. Robust Romaji match (normalize entry to Romaji)
      final onRomaji = _kanaKit.toRomaji(e.onYomi).toLowerCase();
      final kunRomaji = _kanaKit.toRomaji(e.kunYomi).toLowerCase();
      if (onRomaji.contains(q) || kunRomaji.contains(q)) return true;

      return false;
    }).toList();
  }

  @override
  Future<List<VocabEntry>> getVocabularies({String? category}) async {
    if (_vocabCache == null) {
      final data = await _assetDataSource.loadJsonListChunks(
        'assets/data/vocabulary',
      );
      _vocabCache = data.map((json) => VocabEntry.fromJson(json)).toList();
    }

    if (category != null) {
      return _vocabCache!.where((e) => e.category == category).toList();
    }
    return _vocabCache!;
  }

  @override
  Future<List<VocabEntry>> searchVocabularies(String query) async {
    final all = await getVocabularies();
    if (query.isEmpty) return all;

    final q = query.trim().toLowerCase();
    final h = _kanaKit.toHiragana(q);
    final k = _kanaKit.toKatakana(q);

    return all.where((e) {
      // 1. Meaning match
      if (e.meaningId.toLowerCase().contains(q)) return true;

      // 2. Kanji/Kana/Romaji match
      if ((e.kanji?.contains(q) ?? false) ||
          e.kana.contains(q) ||
          e.kana.contains(h) ||
          e.kana.contains(k) ||
          e.romaji.toLowerCase().contains(q))
        return true;

      // 3. Reading match (if exists)
      if ((e.onYomi?.contains(q) ?? false) ||
          (e.onYomi?.contains(k) ?? false) ||
          (e.onYomi?.contains(h) ?? false))
        return true;
      if ((e.kunYomi?.contains(q) ?? false) ||
          (e.kunYomi?.contains(h) ?? false) ||
          (e.kunYomi?.contains(k) ?? false))
        return true;

      // 4. Robust Romaji match for readings
      if (e.onYomi != null) {
        final onRomaji = _kanaKit.toRomaji(e.onYomi!).toLowerCase();
        if (onRomaji.contains(q)) return true;
      }
      if (e.kunYomi != null) {
        final kunRomaji = _kanaKit.toRomaji(e.kunYomi!).toLowerCase();
        if (kunRomaji.contains(q)) return true;
      }

      // Also check if Romaji version of Kana matches
      final kanaRomaji = _kanaKit.toRomaji(e.kana).toLowerCase();
      if (kanaRomaji.contains(q)) return true;

      return false;
    }).toList();
  }

  @override
  Future<void> toggleFavorite(String kanji) async {
    // TODO: Implement favorites in SQLite
  }

  @override
  Future<List<DictionaryEntry>> getFavorites() async {
    // TODO: Implement favorites in SQLite
    return [];
  }
}
