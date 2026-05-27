import 'package:freezed_annotation/freezed_annotation.dart';

part 'radical_model.freezed.dart';
part 'radical_model.g.dart';

@freezed
abstract class Radical with _$Radical {
  const factory Radical({
    required String character,
    required String name,
    @JsonKey(name: 'name_id') String? nameId,
    @JsonKey(name: 'radical_number') required int radicalNumber,
    @JsonKey(name: 'stroke_count') required int strokeCount,
    String? position,
  }) = _Radical;

  factory Radical.fromJson(Map<String, dynamic> json) =>
      _$RadicalFromJson(json);
}
