import 'package:freezed_annotation/freezed_annotation.dart';

part 'openrouter_model.freezed.dart';
part 'openrouter_model.g.dart';

@freezed
abstract class OpenRouterModel with _$OpenRouterModel {
  const factory OpenRouterModel({
    required String id,             // "anthropic/claude-3-haiku"
    String? name,
    @JsonKey(name: 'canonical_slug') String? canonicalSlug,
  }) = _OpenRouterModel;

  factory OpenRouterModel.fromJson(Map<String, dynamic> json) =>
      _$OpenRouterModelFromJson(json);
}
