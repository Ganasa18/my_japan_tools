// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'radical_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Radical _$RadicalFromJson(Map<String, dynamic> json) => _Radical(
  character: json['character'] as String,
  name: json['name'] as String,
  nameId: json['name_id'] as String?,
  radicalNumber: (json['radical_number'] as num).toInt(),
  strokeCount: (json['stroke_count'] as num).toInt(),
  position: json['position'] as String?,
);

Map<String, dynamic> _$RadicalToJson(_Radical instance) => <String, dynamic>{
  'character': instance.character,
  'name': instance.name,
  'name_id': instance.nameId,
  'radical_number': instance.radicalNumber,
  'stroke_count': instance.strokeCount,
  'position': instance.position,
};
