import 'package:freezed_annotation/freezed_annotation.dart';

part 'word_timestamp.freezed.dart';
part 'word_timestamp.g.dart';

@freezed
abstract class WordTimestamp with _$WordTimestamp {
  const factory WordTimestamp({
    required String word,
    required double startTime,
    required double endTime,
    String? reading,
    String? meaning,
    String? jlptLevel,
  }) = _WordTimestamp;

  factory WordTimestamp.fromJson(Map<String, dynamic> json) =>
      _$WordTimestampFromJson(json);
}
