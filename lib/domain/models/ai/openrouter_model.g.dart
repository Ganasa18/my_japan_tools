// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'openrouter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OpenRouterModel _$OpenRouterModelFromJson(Map<String, dynamic> json) =>
    _OpenRouterModel(
      id: json['id'] as String,
      name: json['name'] as String?,
      canonicalSlug: json['canonical_slug'] as String?,
    );

Map<String, dynamic> _$OpenRouterModelToJson(_OpenRouterModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'canonical_slug': instance.canonicalSlug,
    };
