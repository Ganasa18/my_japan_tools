import 'package:freezed_annotation/freezed_annotation.dart';

part 'vocab_model.freezed.dart';
part 'vocab_model.g.dart';

@freezed
abstract class VocabEntry with _$VocabEntry {
  const factory VocabEntry({
    String? kanji,
    required String kana,
    required String romaji,
    @JsonKey(name: 'meaning_id') required String meaningId,
    @JsonKey(name: 'onyomi') String? onYomi,
    @JsonKey(name: 'kunyomi') String? kunYomi,
    @JsonKey(name: 'jlpt_level') String? jlptLevel,
    required String category,
    @JsonKey(name: 'example_sentence_jp') String? exampleSentenceJp,
    @JsonKey(name: 'example_sentence_id') String? exampleSentenceId,
  }) = _VocabEntry;

  factory VocabEntry.fromJson(Map<String, dynamic> json) => _$VocabEntryFromJson(json);
}
