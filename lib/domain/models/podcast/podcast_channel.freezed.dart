// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'podcast_channel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PodcastChannel {

 String get id; String get name; String get youtubeChannelId; String? get description; String? get thumbnailUrl; List<String> get tags; bool get isFollowing;
/// Create a copy of PodcastChannel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastChannelCopyWith<PodcastChannel> get copyWith => _$PodcastChannelCopyWithImpl<PodcastChannel>(this as PodcastChannel, _$identity);

  /// Serializes this PodcastChannel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastChannel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.youtubeChannelId, youtubeChannelId) || other.youtubeChannelId == youtubeChannelId)&&(identical(other.description, description) || other.description == description)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,youtubeChannelId,description,thumbnailUrl,const DeepCollectionEquality().hash(tags),isFollowing);

@override
String toString() {
  return 'PodcastChannel(id: $id, name: $name, youtubeChannelId: $youtubeChannelId, description: $description, thumbnailUrl: $thumbnailUrl, tags: $tags, isFollowing: $isFollowing)';
}


}

/// @nodoc
abstract mixin class $PodcastChannelCopyWith<$Res>  {
  factory $PodcastChannelCopyWith(PodcastChannel value, $Res Function(PodcastChannel) _then) = _$PodcastChannelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String youtubeChannelId, String? description, String? thumbnailUrl, List<String> tags, bool isFollowing
});




}
/// @nodoc
class _$PodcastChannelCopyWithImpl<$Res>
    implements $PodcastChannelCopyWith<$Res> {
  _$PodcastChannelCopyWithImpl(this._self, this._then);

  final PodcastChannel _self;
  final $Res Function(PodcastChannel) _then;

/// Create a copy of PodcastChannel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? youtubeChannelId = null,Object? description = freezed,Object? thumbnailUrl = freezed,Object? tags = null,Object? isFollowing = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,youtubeChannelId: null == youtubeChannelId ? _self.youtubeChannelId : youtubeChannelId // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastChannel].
extension PodcastChannelPatterns on PodcastChannel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastChannel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastChannel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastChannel value)  $default,){
final _that = this;
switch (_that) {
case _PodcastChannel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastChannel value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastChannel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String youtubeChannelId,  String? description,  String? thumbnailUrl,  List<String> tags,  bool isFollowing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastChannel() when $default != null:
return $default(_that.id,_that.name,_that.youtubeChannelId,_that.description,_that.thumbnailUrl,_that.tags,_that.isFollowing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String youtubeChannelId,  String? description,  String? thumbnailUrl,  List<String> tags,  bool isFollowing)  $default,) {final _that = this;
switch (_that) {
case _PodcastChannel():
return $default(_that.id,_that.name,_that.youtubeChannelId,_that.description,_that.thumbnailUrl,_that.tags,_that.isFollowing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String youtubeChannelId,  String? description,  String? thumbnailUrl,  List<String> tags,  bool isFollowing)?  $default,) {final _that = this;
switch (_that) {
case _PodcastChannel() when $default != null:
return $default(_that.id,_that.name,_that.youtubeChannelId,_that.description,_that.thumbnailUrl,_that.tags,_that.isFollowing);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PodcastChannel implements PodcastChannel {
  const _PodcastChannel({required this.id, required this.name, required this.youtubeChannelId, this.description, this.thumbnailUrl, final  List<String> tags = const [], this.isFollowing = false}): _tags = tags;
  factory _PodcastChannel.fromJson(Map<String, dynamic> json) => _$PodcastChannelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String youtubeChannelId;
@override final  String? description;
@override final  String? thumbnailUrl;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  bool isFollowing;

/// Create a copy of PodcastChannel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastChannelCopyWith<_PodcastChannel> get copyWith => __$PodcastChannelCopyWithImpl<_PodcastChannel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PodcastChannelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastChannel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.youtubeChannelId, youtubeChannelId) || other.youtubeChannelId == youtubeChannelId)&&(identical(other.description, description) || other.description == description)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,youtubeChannelId,description,thumbnailUrl,const DeepCollectionEquality().hash(_tags),isFollowing);

@override
String toString() {
  return 'PodcastChannel(id: $id, name: $name, youtubeChannelId: $youtubeChannelId, description: $description, thumbnailUrl: $thumbnailUrl, tags: $tags, isFollowing: $isFollowing)';
}


}

/// @nodoc
abstract mixin class _$PodcastChannelCopyWith<$Res> implements $PodcastChannelCopyWith<$Res> {
  factory _$PodcastChannelCopyWith(_PodcastChannel value, $Res Function(_PodcastChannel) _then) = __$PodcastChannelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String youtubeChannelId, String? description, String? thumbnailUrl, List<String> tags, bool isFollowing
});




}
/// @nodoc
class __$PodcastChannelCopyWithImpl<$Res>
    implements _$PodcastChannelCopyWith<$Res> {
  __$PodcastChannelCopyWithImpl(this._self, this._then);

  final _PodcastChannel _self;
  final $Res Function(_PodcastChannel) _then;

/// Create a copy of PodcastChannel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? youtubeChannelId = null,Object? description = freezed,Object? thumbnailUrl = freezed,Object? tags = null,Object? isFollowing = null,}) {
  return _then(_PodcastChannel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,youtubeChannelId: null == youtubeChannelId ? _self.youtubeChannelId : youtubeChannelId // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
