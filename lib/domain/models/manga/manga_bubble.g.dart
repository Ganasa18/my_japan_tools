// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manga_bubble.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MangaBubble _$MangaBubbleFromJson(Map<String, dynamic> json) => _MangaBubble(
  boundingBox: _rectFromJson(json['boundingBox'] as Map<String, dynamic>),
  rawText: json['rawText'] as String,
  romaji: json['romaji'] as String?,
  translation: json['translation'] as String?,
  contextNote: json['contextNote'] as String?,
  furigana: (json['furigana'] as List<dynamic>?)
      ?.map((e) => FuriganaToken.fromJson(e as Map<String, dynamic>))
      .toList(),
  wordBreakdown: (json['wordBreakdown'] as List<dynamic>?)
      ?.map((e) => WordEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
  isCached: json['isCached'] as bool? ?? false,
);

Map<String, dynamic> _$MangaBubbleToJson(_MangaBubble instance) =>
    <String, dynamic>{
      'boundingBox': _rectToJson(instance.boundingBox),
      'rawText': instance.rawText,
      'romaji': instance.romaji,
      'translation': instance.translation,
      'contextNote': instance.contextNote,
      'furigana': instance.furigana,
      'wordBreakdown': instance.wordBreakdown,
      'isCached': instance.isCached,
    };

_FuriganaToken _$FuriganaTokenFromJson(Map<String, dynamic> json) =>
    _FuriganaToken(
      surface: json['surface'] as String,
      reading: json['reading'] as String,
      jlptLevel: json['jlptLevel'] as String?,
      meaning: json['meaning'] as String?,
      grammarRole: json['grammarRole'] as String?,
    );

Map<String, dynamic> _$FuriganaTokenToJson(_FuriganaToken instance) =>
    <String, dynamic>{
      'surface': instance.surface,
      'reading': instance.reading,
      'jlptLevel': instance.jlptLevel,
      'meaning': instance.meaning,
      'grammarRole': instance.grammarRole,
    };

_WordEntry _$WordEntryFromJson(Map<String, dynamic> json) => _WordEntry(
  word: json['word'] as String,
  reading: json['reading'] as String,
  meaning: json['meaning'] as String,
  partOfSpeech: json['partOfSpeech'] as String?,
  jlptLevel: json['jlptLevel'] as String?,
);

Map<String, dynamic> _$WordEntryToJson(_WordEntry instance) =>
    <String, dynamic>{
      'word': instance.word,
      'reading': instance.reading,
      'meaning': instance.meaning,
      'partOfSpeech': instance.partOfSpeech,
      'jlptLevel': instance.jlptLevel,
    };
