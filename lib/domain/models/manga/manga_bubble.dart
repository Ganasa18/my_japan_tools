import 'dart:ui';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'manga_bubble.freezed.dart';
part 'manga_bubble.g.dart';

@freezed
abstract class MangaBubble with _$MangaBubble {
  const factory MangaBubble({
    @JsonKey(fromJson: _rectFromJson, toJson: _rectToJson) required Rect boundingBox,
    required String rawText,
    String? romaji,
    String? translation,
    String? contextNote,
    List<FuriganaToken>? furigana,
    List<WordEntry>? wordBreakdown,
    @Default(false) bool isCached,
  }) = _MangaBubble;

  factory MangaBubble.fromJson(Map<String, dynamic> json) => _$MangaBubbleFromJson(json);
}

@freezed
abstract class FuriganaToken with _$FuriganaToken {
  const factory FuriganaToken({
    required String surface,
    required String reading,
    String? jlptLevel,
    String? meaning,
    String? grammarRole,
  }) = _FuriganaToken;

  factory FuriganaToken.fromJson(Map<String, dynamic> json) => _$FuriganaTokenFromJson(json);
}

@freezed
abstract class WordEntry with _$WordEntry {
  const factory WordEntry({
    required String word,
    required String reading,
    required String meaning,
    String? partOfSpeech,
    String? jlptLevel,
  }) = _WordEntry;

  factory WordEntry.fromJson(Map<String, dynamic> json) => _$WordEntryFromJson(json);
}

/// Plain DTO returned by the AI analysis — not freezed, not persisted.
class MangaBubbleAnalysis {
  final String romaji;
  final String translation;
  final String contextNote;
  final List<FuriganaToken> furigana;

  const MangaBubbleAnalysis({
    required this.romaji,
    required this.translation,
    required this.contextNote,
    required this.furigana,
  });
}

Rect _rectFromJson(Map<String, dynamic> json) {
  return Rect.fromLTWH(
    (json['left'] as num).toDouble(),
    (json['top'] as num).toDouble(),
    (json['width'] as num).toDouble(),
    (json['height'] as num).toDouble(),
  );
}

Map<String, dynamic> _rectToJson(Rect rect) {
  return {
    'left': rect.left,
    'top': rect.top,
    'width': rect.width,
    'height': rect.height,
  };
}
