import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/domain/models/podcast/word_timestamp.dart';

part 'sentence_segment.freezed.dart';
part 'sentence_segment.g.dart';

@freezed
abstract class SentenceSegment with _$SentenceSegment {
  const factory SentenceSegment({
    required String episodeId,
    required int index,
    required String text,
    required double startTime,
    required double endTime,
    String? translation,
    @Default([]) List<WordTimestamp> words,
  }) = _SentenceSegment;

  factory SentenceSegment.fromJson(Map<String, dynamic> json) =>
      _$SentenceSegmentFromJson(json);
}
