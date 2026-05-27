import 'package:freezed_annotation/freezed_annotation.dart';

part 'kana_model.freezed.dart';
part 'kana_model.g.dart';

@freezed
abstract class KanaModel with _$KanaModel {
  const factory KanaModel({
    required String kana,
    required String romaji,
    required String group,
    String? audioUrl,
  }) = _KanaModel;

  factory KanaModel.fromJson(Map<String, dynamic> json) => _$KanaModelFromJson(json);
}
