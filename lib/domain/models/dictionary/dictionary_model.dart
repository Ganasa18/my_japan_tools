import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:my_japan_tools/domain/models/dictionary/kanji_component_model.dart';
import 'package:my_japan_tools/domain/models/dictionary/radical_model.dart';

part 'dictionary_model.freezed.dart';
part 'dictionary_model.g.dart';

@freezed
abstract class DictionaryEntry with _$DictionaryEntry {
  const factory DictionaryEntry({
    required String kanji,
    required String level,
    required String meaning,
    @JsonKey(name: 'meaning_id') required String meaningId,
    @JsonKey(name: 'on_yomi') required String onYomi,
    @JsonKey(name: 'kun_yomi') required String kunYomi,
    @JsonKey(name: 'mnemonic_scene') required String mnemonicScene,
    @JsonKey(name: 'example_words') List<String>? exampleWords,
    Radical? radical,
    List<KanjiComponent>? components,
    @Default(false) bool isFavorite,
  }) = _DictionaryEntry;

  factory DictionaryEntry.fromJson(Map<String, dynamic> json) =>
      _$DictionaryEntryFromJson(json);
}
