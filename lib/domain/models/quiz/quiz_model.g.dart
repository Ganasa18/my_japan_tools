// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuizPair _$QuizPairFromJson(Map<String, dynamic> json) =>
    _QuizPair(jp: json['jp'] as String, id: json['id'] as String);

Map<String, dynamic> _$QuizPairToJson(_QuizPair instance) => <String, dynamic>{
  'jp': instance.jp,
  'id': instance.id,
};

_QuizModel _$QuizModelFromJson(Map<String, dynamic> json) => _QuizModel(
  id: json['id'] as String,
  type: json['type'] as String,
  prompt: json['prompt'] as String,
  hint: json['hint'] as String?,
  options: (json['options'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  audioPrompt: json['audioPrompt'] as String?,
  pairs: (json['pairs'] as List<dynamic>?)
      ?.map((e) => QuizPair.fromJson(e as Map<String, dynamic>))
      .toList(),
  targetKanji: json['targetKanji'] as String?,
  correctAnswer: json['correctAnswer'] as String,
  explanation: json['explanation'] as String,
  passage: json['passage'] as String?,
  detailExplanation: json['detailExplanation'] as String?,
);

Map<String, dynamic> _$QuizModelToJson(_QuizModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'prompt': instance.prompt,
      'hint': instance.hint,
      'options': instance.options,
      'audioPrompt': instance.audioPrompt,
      'pairs': instance.pairs,
      'targetKanji': instance.targetKanji,
      'correctAnswer': instance.correctAnswer,
      'explanation': instance.explanation,
      'passage': instance.passage,
      'detailExplanation': instance.detailExplanation,
    };
