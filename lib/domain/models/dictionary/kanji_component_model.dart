import 'package:freezed_annotation/freezed_annotation.dart';

part 'kanji_component_model.freezed.dart';
part 'kanji_component_model.g.dart';

@freezed
abstract class KanjiComponent with _$KanjiComponent {
  const factory KanjiComponent({
    required String character,
    required String role,
    String? meaning,
    String? position,
    @JsonKey(name: 'reading_hint') String? readingHint,
  }) = _KanjiComponent;

  factory KanjiComponent.fromJson(Map<String, dynamic> json) =>
      _$KanjiComponentFromJson(json);
}
