// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'podcast_channel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PodcastChannel _$PodcastChannelFromJson(Map<String, dynamic> json) =>
    _PodcastChannel(
      id: json['id'] as String,
      name: json['name'] as String,
      youtubeChannelId: json['youtubeChannelId'] as String,
      description: json['description'] as String?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      isFollowing: json['isFollowing'] as bool? ?? false,
    );

Map<String, dynamic> _$PodcastChannelToJson(_PodcastChannel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'youtubeChannelId': instance.youtubeChannelId,
      'description': instance.description,
      'thumbnailUrl': instance.thumbnailUrl,
      'tags': instance.tags,
      'isFollowing': instance.isFollowing,
    };
