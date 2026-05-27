// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dictionary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DictionaryEntry _$DictionaryEntryFromJson(Map<String, dynamic> json) =>
    _DictionaryEntry(
      kanji: json['kanji'] as String,
      level: json['level'] as String,
      meaning: json['meaning'] as String,
      meaningId: json['meaning_id'] as String,
      onYomi: json['on_yomi'] as String,
      kunYomi: json['kun_yomi'] as String,
      mnemonicScene: json['mnemonic_scene'] as String,
      exampleWords: (json['example_words'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      radical: json['radical'] == null
          ? null
          : Radical.fromJson(json['radical'] as Map<String, dynamic>),
      components: (json['components'] as List<dynamic>?)
          ?.map((e) => KanjiComponent.fromJson(e as Map<String, dynamic>))
          .toList(),
      isFavorite: json['isFavorite'] as bool? ?? false,
    );

Map<String, dynamic> _$DictionaryEntryToJson(_DictionaryEntry instance) =>
    <String, dynamic>{
      'kanji': instance.kanji,
      'level': instance.level,
      'meaning': instance.meaning,
      'meaning_id': instance.meaningId,
      'on_yomi': instance.onYomi,
      'kun_yomi': instance.kunYomi,
      'mnemonic_scene': instance.mnemonicScene,
      'example_words': instance.exampleWords,
      'radical': instance.radical,
      'components': instance.components,
      'isFavorite': instance.isFavorite,
    };
