// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProgress _$UserProgressFromJson(Map<String, dynamic> json) =>
    _UserProgress(
      xp: (json['xp'] as num?)?.toInt() ?? 0,
      level: (json['level'] as num?)?.toInt() ?? 1,
      streak: (json['streak'] as num?)?.toInt() ?? 0,
      currentJlpt: json['currentJlpt'] as String? ?? "N5",
      currentJlptProgress:
          (json['currentJlptProgress'] as num?)?.toDouble() ?? 0.0,
      lastActiveDateString: json['lastActiveDateString'] as String?,
    );

Map<String, dynamic> _$UserProgressToJson(_UserProgress instance) =>
    <String, dynamic>{
      'xp': instance.xp,
      'level': instance.level,
      'streak': instance.streak,
      'currentJlpt': instance.currentJlpt,
      'currentJlptProgress': instance.currentJlptProgress,
      'lastActiveDateString': instance.lastActiveDateString,
    };
