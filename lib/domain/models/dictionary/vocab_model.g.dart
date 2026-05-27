// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vocab_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VocabEntry _$VocabEntryFromJson(Map<String, dynamic> json) => _VocabEntry(
  kanji: json['kanji'] as String?,
  kana: json['kana'] as String,
  romaji: json['romaji'] as String,
  meaningId: json['meaning_id'] as String,
  onYomi: json['onyomi'] as String?,
  kunYomi: json['kunyomi'] as String?,
  jlptLevel: json['jlpt_level'] as String?,
  category: json['category'] as String,
  exampleSentenceJp: json['example_sentence_jp'] as String?,
  exampleSentenceId: json['example_sentence_id'] as String?,
);

Map<String, dynamic> _$VocabEntryToJson(_VocabEntry instance) =>
    <String, dynamic>{
      'kanji': instance.kanji,
      'kana': instance.kana,
      'romaji': instance.romaji,
      'meaning_id': instance.meaningId,
      'onyomi': instance.onYomi,
      'kunyomi': instance.kunYomi,
      'jlpt_level': instance.jlptLevel,
      'category': instance.category,
      'example_sentence_jp': instance.exampleSentenceJp,
      'example_sentence_id': instance.exampleSentenceId,
    };
