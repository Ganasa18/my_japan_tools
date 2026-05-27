// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'podcast_episode.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PodcastEpisode {

 String get id; String get channelId; String get title; String get videoId; int get durationSeconds; String? get thumbnailUrl; String? get description; String? get jlptLevel; bool get isDownloaded; String? get localAudioPath; String? get localTranscriptPath; bool get hasTranscript; bool get hasTranslation; int get downloadedBitrate; String? get downloadedAt; double get lastPlayedPosition; int get playedPercent;
/// Create a copy of PodcastEpisode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastEpisodeCopyWith<PodcastEpisode> get copyWith => _$PodcastEpisodeCopyWithImpl<PodcastEpisode>(this as PodcastEpisode, _$identity);

  /// Serializes this PodcastEpisode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastEpisode&&(identical(other.id, id) || other.id == id)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.title, title) || other.title == title)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel)&&(identical(other.isDownloaded, isDownloaded) || other.isDownloaded == isDownloaded)&&(identical(other.localAudioPath, localAudioPath) || other.localAudioPath == localAudioPath)&&(identical(other.localTranscriptPath, localTranscriptPath) || other.localTranscriptPath == localTranscriptPath)&&(identical(other.hasTranscript, hasTranscript) || other.hasTranscript == hasTranscript)&&(identical(other.hasTranslation, hasTranslation) || other.hasTranslation == hasTranslation)&&(identical(other.downloadedBitrate, downloadedBitrate) || other.downloadedBitrate == downloadedBitrate)&&(identical(other.downloadedAt, downloadedAt) || other.downloadedAt == downloadedAt)&&(identical(other.lastPlayedPosition, lastPlayedPosition) || other.lastPlayedPosition == lastPlayedPosition)&&(identical(other.playedPercent, playedPercent) || other.playedPercent == playedPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channelId,title,videoId,durationSeconds,thumbnailUrl,description,jlptLevel,isDownloaded,localAudioPath,localTranscriptPath,hasTranscript,hasTranslation,downloadedBitrate,downloadedAt,lastPlayedPosition,playedPercent);

@override
String toString() {
  return 'PodcastEpisode(id: $id, channelId: $channelId, title: $title, videoId: $videoId, durationSeconds: $durationSeconds, thumbnailUrl: $thumbnailUrl, description: $description, jlptLevel: $jlptLevel, isDownloaded: $isDownloaded, localAudioPath: $localAudioPath, localTranscriptPath: $localTranscriptPath, hasTranscript: $hasTranscript, hasTranslation: $hasTranslation, downloadedBitrate: $downloadedBitrate, downloadedAt: $downloadedAt, lastPlayedPosition: $lastPlayedPosition, playedPercent: $playedPercent)';
}


}

/// @nodoc
abstract mixin class $PodcastEpisodeCopyWith<$Res>  {
  factory $PodcastEpisodeCopyWith(PodcastEpisode value, $Res Function(PodcastEpisode) _then) = _$PodcastEpisodeCopyWithImpl;
@useResult
$Res call({
 String id, String channelId, String title, String videoId, int durationSeconds, String? thumbnailUrl, String? description, String? jlptLevel, bool isDownloaded, String? localAudioPath, String? localTranscriptPath, bool hasTranscript, bool hasTranslation, int downloadedBitrate, String? downloadedAt, double lastPlayedPosition, int playedPercent
});




}
/// @nodoc
class _$PodcastEpisodeCopyWithImpl<$Res>
    implements $PodcastEpisodeCopyWith<$Res> {
  _$PodcastEpisodeCopyWithImpl(this._self, this._then);

  final PodcastEpisode _self;
  final $Res Function(PodcastEpisode) _then;

/// Create a copy of PodcastEpisode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? channelId = null,Object? title = null,Object? videoId = null,Object? durationSeconds = null,Object? thumbnailUrl = freezed,Object? description = freezed,Object? jlptLevel = freezed,Object? isDownloaded = null,Object? localAudioPath = freezed,Object? localTranscriptPath = freezed,Object? hasTranscript = null,Object? hasTranslation = null,Object? downloadedBitrate = null,Object? downloadedAt = freezed,Object? lastPlayedPosition = null,Object? playedPercent = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,isDownloaded: null == isDownloaded ? _self.isDownloaded : isDownloaded // ignore: cast_nullable_to_non_nullable
as bool,localAudioPath: freezed == localAudioPath ? _self.localAudioPath : localAudioPath // ignore: cast_nullable_to_non_nullable
as String?,localTranscriptPath: freezed == localTranscriptPath ? _self.localTranscriptPath : localTranscriptPath // ignore: cast_nullable_to_non_nullable
as String?,hasTranscript: null == hasTranscript ? _self.hasTranscript : hasTranscript // ignore: cast_nullable_to_non_nullable
as bool,hasTranslation: null == hasTranslation ? _self.hasTranslation : hasTranslation // ignore: cast_nullable_to_non_nullable
as bool,downloadedBitrate: null == downloadedBitrate ? _self.downloadedBitrate : downloadedBitrate // ignore: cast_nullable_to_non_nullable
as int,downloadedAt: freezed == downloadedAt ? _self.downloadedAt : downloadedAt // ignore: cast_nullable_to_non_nullable
as String?,lastPlayedPosition: null == lastPlayedPosition ? _self.lastPlayedPosition : lastPlayedPosition // ignore: cast_nullable_to_non_nullable
as double,playedPercent: null == playedPercent ? _self.playedPercent : playedPercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastEpisode].
extension PodcastEpisodePatterns on PodcastEpisode {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastEpisode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastEpisode() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastEpisode value)  $default,){
final _that = this;
switch (_that) {
case _PodcastEpisode():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastEpisode value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastEpisode() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String channelId,  String title,  String videoId,  int durationSeconds,  String? thumbnailUrl,  String? description,  String? jlptLevel,  bool isDownloaded,  String? localAudioPath,  String? localTranscriptPath,  bool hasTranscript,  bool hasTranslation,  int downloadedBitrate,  String? downloadedAt,  double lastPlayedPosition,  int playedPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastEpisode() when $default != null:
return $default(_that.id,_that.channelId,_that.title,_that.videoId,_that.durationSeconds,_that.thumbnailUrl,_that.description,_that.jlptLevel,_that.isDownloaded,_that.localAudioPath,_that.localTranscriptPath,_that.hasTranscript,_that.hasTranslation,_that.downloadedBitrate,_that.downloadedAt,_that.lastPlayedPosition,_that.playedPercent);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String channelId,  String title,  String videoId,  int durationSeconds,  String? thumbnailUrl,  String? description,  String? jlptLevel,  bool isDownloaded,  String? localAudioPath,  String? localTranscriptPath,  bool hasTranscript,  bool hasTranslation,  int downloadedBitrate,  String? downloadedAt,  double lastPlayedPosition,  int playedPercent)  $default,) {final _that = this;
switch (_that) {
case _PodcastEpisode():
return $default(_that.id,_that.channelId,_that.title,_that.videoId,_that.durationSeconds,_that.thumbnailUrl,_that.description,_that.jlptLevel,_that.isDownloaded,_that.localAudioPath,_that.localTranscriptPath,_that.hasTranscript,_that.hasTranslation,_that.downloadedBitrate,_that.downloadedAt,_that.lastPlayedPosition,_that.playedPercent);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String channelId,  String title,  String videoId,  int durationSeconds,  String? thumbnailUrl,  String? description,  String? jlptLevel,  bool isDownloaded,  String? localAudioPath,  String? localTranscriptPath,  bool hasTranscript,  bool hasTranslation,  int downloadedBitrate,  String? downloadedAt,  double lastPlayedPosition,  int playedPercent)?  $default,) {final _that = this;
switch (_that) {
case _PodcastEpisode() when $default != null:
return $default(_that.id,_that.channelId,_that.title,_that.videoId,_that.durationSeconds,_that.thumbnailUrl,_that.description,_that.jlptLevel,_that.isDownloaded,_that.localAudioPath,_that.localTranscriptPath,_that.hasTranscript,_that.hasTranslation,_that.downloadedBitrate,_that.downloadedAt,_that.lastPlayedPosition,_that.playedPercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PodcastEpisode implements PodcastEpisode {
  const _PodcastEpisode({required this.id, required this.channelId, required this.title, required this.videoId, required this.durationSeconds, this.thumbnailUrl, this.description, this.jlptLevel, this.isDownloaded = false, this.localAudioPath, this.localTranscriptPath, this.hasTranscript = false, this.hasTranslation = false, this.downloadedBitrate = 0, this.downloadedAt, this.lastPlayedPosition = 0, this.playedPercent = 0});
  factory _PodcastEpisode.fromJson(Map<String, dynamic> json) => _$PodcastEpisodeFromJson(json);

@override final  String id;
@override final  String channelId;
@override final  String title;
@override final  String videoId;
@override final  int durationSeconds;
@override final  String? thumbnailUrl;
@override final  String? description;
@override final  String? jlptLevel;
@override@JsonKey() final  bool isDownloaded;
@override final  String? localAudioPath;
@override final  String? localTranscriptPath;
@override@JsonKey() final  bool hasTranscript;
@override@JsonKey() final  bool hasTranslation;
@override@JsonKey() final  int downloadedBitrate;
@override final  String? downloadedAt;
@override@JsonKey() final  double lastPlayedPosition;
@override@JsonKey() final  int playedPercent;

/// Create a copy of PodcastEpisode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastEpisodeCopyWith<_PodcastEpisode> get copyWith => __$PodcastEpisodeCopyWithImpl<_PodcastEpisode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastEpisodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastEpisode&&(identical(other.id, id) || other.id == id)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.title, title) || other.title == title)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel)&&(identical(other.isDownloaded, isDownloaded) || other.isDownloaded == isDownloaded)&&(identical(other.localAudioPath, localAudioPath) || other.localAudioPath == localAudioPath)&&(identical(other.localTranscriptPath, localTranscriptPath) || other.localTranscriptPath == localTranscriptPath)&&(identical(other.hasTranscript, hasTranscript) || other.hasTranscript == hasTranscript)&&(identical(other.hasTranslation, hasTranslation) || other.hasTranslation == hasTranslation)&&(identical(other.downloadedBitrate, downloadedBitrate) || other.downloadedBitrate == downloadedBitrate)&&(identical(other.downloadedAt, downloadedAt) || other.downloadedAt == downloadedAt)&&(identical(other.lastPlayedPosition, lastPlayedPosition) || other.lastPlayedPosition == lastPlayedPosition)&&(identical(other.playedPercent, playedPercent) || other.playedPercent == playedPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,channelId,title,videoId,durationSeconds,thumbnailUrl,description,jlptLevel,isDownloaded,localAudioPath,localTranscriptPath,hasTranscript,hasTranslation,downloadedBitrate,downloadedAt,lastPlayedPosition,playedPercent);

@override
String toString() {
  return 'PodcastEpisode(id: $id, channelId: $channelId, title: $title, videoId: $videoId, durationSeconds: $durationSeconds, thumbnailUrl: $thumbnailUrl, description: $description, jlptLevel: $jlptLevel, isDownloaded: $isDownloaded, localAudioPath: $localAudioPath, localTranscriptPath: $localTranscriptPath, hasTranscript: $hasTranscript, hasTranslation: $hasTranslation, downloadedBitrate: $downloadedBitrate, downloadedAt: $downloadedAt, lastPlayedPosition: $lastPlayedPosition, playedPercent: $playedPercent)';
}


}

/// @nodoc
abstract mixin class _$PodcastEpisodeCopyWith<$Res> implements $PodcastEpisodeCopyWith<$Res> {
  factory _$PodcastEpisodeCopyWith(_PodcastEpisode value, $Res Function(_PodcastEpisode) _then) = __$PodcastEpisodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String channelId, String title, String videoId, int durationSeconds, String? thumbnailUrl, String? description, String? jlptLevel, bool isDownloaded, String? localAudioPath, String? localTranscriptPath, bool hasTranscript, bool hasTranslation, int downloadedBitrate, String? downloadedAt, double lastPlayedPosition, int playedPercent
});




}
/// @nodoc
class __$PodcastEpisodeCopyWithImpl<$Res>
    implements _$PodcastEpisodeCopyWith<$Res> {
  __$PodcastEpisodeCopyWithImpl(this._self, this._then);

  final _PodcastEpisode _self;
  final $Res Function(_PodcastEpisode) _then;

/// Create a copy of PodcastEpisode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? channelId = null,Object? title = null,Object? videoId = null,Object? durationSeconds = null,Object? thumbnailUrl = freezed,Object? description = freezed,Object? jlptLevel = freezed,Object? isDownloaded = null,Object? localAudioPath = freezed,Object? localTranscriptPath = freezed,Object? hasTranscript = null,Object? hasTranslation = null,Object? downloadedBitrate = null,Object? downloadedAt = freezed,Object? lastPlayedPosition = null,Object? playedPercent = null,}) {
  return _then(_PodcastEpisode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,isDownloaded: null == isDownloaded ? _self.isDownloaded : isDownloaded // ignore: cast_nullable_to_non_nullable
as bool,localAudioPath: freezed == localAudioPath ? _self.localAudioPath : localAudioPath // ignore: cast_nullable_to_non_nullable
as String?,localTranscriptPath: freezed == localTranscriptPath ? _self.localTranscriptPath : localTranscriptPath // ignore: cast_nullable_to_non_nullable
as String?,hasTranscript: null == hasTranscript ? _self.hasTranscript : hasTranscript // ignore: cast_nullable_to_non_nullable
as bool,hasTranslation: null == hasTranslation ? _self.hasTranslation : hasTranslation // ignore: cast_nullable_to_non_nullable
as bool,downloadedBitrate: null == downloadedBitrate ? _self.downloadedBitrate : downloadedBitrate // ignore: cast_nullable_to_non_nullable
as int,downloadedAt: freezed == downloadedAt ? _self.downloadedAt : downloadedAt // ignore: cast_nullable_to_non_nullable
as String?,lastPlayedPosition: null == lastPlayedPosition ? _self.lastPlayedPosition : lastPlayedPosition // ignore: cast_nullable_to_non_nullable
as double,playedPercent: null == playedPercent ? _self.playedPercent : playedPercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
