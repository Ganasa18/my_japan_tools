import 'package:freezed_annotation/freezed_annotation.dart';

part 'kanji_model.freezed.dart';
part 'kanji_model.g.dart';

@freezed
abstract class KanjiModel with _$KanjiModel {
  const factory KanjiModel({
    required String kanji,
    required String reading,
    required String meaning,
    required String level,
    required int strokeCount,
    List<String>? exampleWords,
    String? svgPath,
  }) = _KanjiModel;

  factory KanjiModel.fromJson(Map<String, dynamic> json) => _$KanjiModelFromJson(json);
}
