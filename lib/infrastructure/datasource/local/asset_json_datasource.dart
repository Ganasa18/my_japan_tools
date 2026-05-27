import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:my_japan_tools/domain/models/kana/kana_model.dart';
import 'package:my_japan_tools/domain/models/kanji/kanji_model.dart';

class AssetJsonDataSource {
  Future<List<KanaModel>> getHiragana() async {
    final String response = await rootBundle.loadString(
      'assets/data/hiragana.json',
    );
    final data = await json.decode(response) as List;
    return data.map((e) => KanaModel.fromJson(e)).toList();
  }

  Future<List<KanaModel>> getKatakana() async {
    final String response = await rootBundle.loadString(
      'assets/data/katakana.json',
    );
    final data = await json.decode(response) as List;
    return data.map((e) => KanaModel.fromJson(e)).toList();
  }

  Future<List<KanjiModel>> getKanjiN5() async {
    final String response = await rootBundle.loadString(
      'assets/data/kanji_mnemonics_n5.json',
    );
    final data = await json.decode(response) as List;
    return data.map((e) => KanjiModel.fromJson(e)).toList();
  }

  Future<List<Map<String, dynamic>>> loadJsonList(String path) async {
    final String response = await rootBundle.loadString(path);
    final data = await json.decode(response) as List;
    return data.cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> loadJsonListChunks(
    String pathPrefix, {
    int startIndex = 1,
  }) async {
    final items = <Map<String, dynamic>>[];

    for (var index = startIndex; ; index++) {
      try {
        items.addAll(await loadJsonList('$pathPrefix$index.json'));
      } on FlutterError catch (e) {
        if (_isMissingAssetError(e) && index > startIndex) break;
        rethrow;
      }
    }

    return items;
  }

  bool _isMissingAssetError(FlutterError error) {
    return error.message.contains('Unable to load asset');
  }
}
