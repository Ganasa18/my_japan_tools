// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'podcast_library_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PodcastLibraryState {

 bool get isLoading; List<PodcastChannel> get discoverChannels; List<PodcastChannel> get followingChannels; List<PodcastEpisode> get offlineEpisodes; List<PodcastEpisode> get recentEpisodes; bool get isOnline; String? get errorMessage;
/// Create a copy of PodcastLibraryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastLibraryStateCopyWith<PodcastLibraryState> get copyWith => _$PodcastLibraryStateCopyWithImpl<PodcastLibraryState>(this as PodcastLibraryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastLibraryState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.discoverChannels, discoverChannels)&&const DeepCollectionEquality().equals(other.followingChannels, followingChannels)&&const DeepCollectionEquality().equals(other.offlineEpisodes, offlineEpisodes)&&const DeepCollectionEquality().equals(other.recentEpisodes, recentEpisodes)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(discoverChannels),const DeepCollectionEquality().hash(followingChannels),const DeepCollectionEquality().hash(offlineEpisodes),const DeepCollectionEquality().hash(recentEpisodes),isOnline,errorMessage);

@override
String toString() {
  return 'PodcastLibraryState(isLoading: $isLoading, discoverChannels: $discoverChannels, followingChannels: $followingChannels, offlineEpisodes: $offlineEpisodes, recentEpisodes: $recentEpisodes, isOnline: $isOnline, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PodcastLibraryStateCopyWith<$Res>  {
  factory $PodcastLibraryStateCopyWith(PodcastLibraryState value, $Res Function(PodcastLibraryState) _then) = _$PodcastLibraryStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<PodcastChannel> discoverChannels, List<PodcastChannel> followingChannels, List<PodcastEpisode> offlineEpisodes, List<PodcastEpisode> recentEpisodes, bool isOnline, String? errorMessage
});




}
/// @nodoc
class _$PodcastLibraryStateCopyWithImpl<$Res>
    implements $PodcastLibraryStateCopyWith<$Res> {
  _$PodcastLibraryStateCopyWithImpl(this._self, this._then);

  final PodcastLibraryState _self;
  final $Res Function(PodcastLibraryState) _then;

/// Create a copy of PodcastLibraryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? discoverChannels = null,Object? followingChannels = null,Object? offlineEpisodes = null,Object? recentEpisodes = null,Object? isOnline = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,discoverChannels: null == discoverChannels ? _self.discoverChannels : discoverChannels // ignore: cast_nullable_to_non_nullable
as List<PodcastChannel>,followingChannels: null == followingChannels ? _self.followingChannels : followingChannels // ignore: cast_nullable_to_non_nullable
as List<PodcastChannel>,offlineEpisodes: null == offlineEpisodes ? _self.offlineEpisodes : offlineEpisodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisode>,recentEpisodes: null == recentEpisodes ? _self.recentEpisodes : recentEpisodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisode>,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastLibraryState].
extension PodcastLibraryStatePatterns on PodcastLibraryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastLibraryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastLibraryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastLibraryState value)  $default,){
final _that = this;
switch (_that) {
case _PodcastLibraryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastLibraryState value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastLibraryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<PodcastChannel> discoverChannels,  List<PodcastChannel> followingChannels,  List<PodcastEpisode> offlineEpisodes,  List<PodcastEpisode> recentEpisodes,  bool isOnline,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastLibraryState() when $default != null:
return $default(_that.isLoading,_that.discoverChannels,_that.followingChannels,_that.offlineEpisodes,_that.recentEpisodes,_that.isOnline,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<PodcastChannel> discoverChannels,  List<PodcastChannel> followingChannels,  List<PodcastEpisode> offlineEpisodes,  List<PodcastEpisode> recentEpisodes,  bool isOnline,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PodcastLibraryState():
return $default(_that.isLoading,_that.discoverChannels,_that.followingChannels,_that.offlineEpisodes,_that.recentEpisodes,_that.isOnline,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<PodcastChannel> discoverChannels,  List<PodcastChannel> followingChannels,  List<PodcastEpisode> offlineEpisodes,  List<PodcastEpisode> recentEpisodes,  bool isOnline,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PodcastLibraryState() when $default != null:
return $default(_that.isLoading,_that.discoverChannels,_that.followingChannels,_that.offlineEpisodes,_that.recentEpisodes,_that.isOnline,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PodcastLibraryState implements PodcastLibraryState {
  const _PodcastLibraryState({this.isLoading = false, final  List<PodcastChannel> discoverChannels = const [], final  List<PodcastChannel> followingChannels = const [], final  List<PodcastEpisode> offlineEpisodes = const [], final  List<PodcastEpisode> recentEpisodes = const [], this.isOnline = true, this.errorMessage}): _discoverChannels = discoverChannels,_followingChannels = followingChannels,_offlineEpisodes = offlineEpisodes,_recentEpisodes = recentEpisodes;
  

@override@JsonKey() final  bool isLoading;
 final  List<PodcastChannel> _discoverChannels;
@override@JsonKey() List<PodcastChannel> get discoverChannels {
  if (_discoverChannels is EqualUnmodifiableListView) return _discoverChannels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_discoverChannels);
}

 final  List<PodcastChannel> _followingChannels;
@override@JsonKey() List<PodcastChannel> get followingChannels {
  if (_followingChannels is EqualUnmodifiableListView) return _followingChannels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_followingChannels);
}

 final  List<PodcastEpisode> _offlineEpisodes;
@override@JsonKey() List<PodcastEpisode> get offlineEpisodes {
  if (_offlineEpisodes is EqualUnmodifiableListView) return _offlineEpisodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offlineEpisodes);
}

 final  List<PodcastEpisode> _recentEpisodes;
@override@JsonKey() List<PodcastEpisode> get recentEpisodes {
  if (_recentEpisodes is EqualUnmodifiableListView) return _recentEpisodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentEpisodes);
}

@override@JsonKey() final  bool isOnline;
@override final  String? errorMessage;

/// Create a copy of PodcastLibraryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastLibraryStateCopyWith<_PodcastLibraryState> get copyWith => __$PodcastLibraryStateCopyWithImpl<_PodcastLibraryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastLibraryState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._discoverChannels, _discoverChannels)&&const DeepCollectionEquality().equals(other._followingChannels, _followingChannels)&&const DeepCollectionEquality().equals(other._offlineEpisodes, _offlineEpisodes)&&const DeepCollectionEquality().equals(other._recentEpisodes, _recentEpisodes)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_discoverChannels),const DeepCollectionEquality().hash(_followingChannels),const DeepCollectionEquality().hash(_offlineEpisodes),const DeepCollectionEquality().hash(_recentEpisodes),isOnline,errorMessage);

@override
String toString() {
  return 'PodcastLibraryState(isLoading: $isLoading, discoverChannels: $discoverChannels, followingChannels: $followingChannels, offlineEpisodes: $offlineEpisodes, recentEpisodes: $recentEpisodes, isOnline: $isOnline, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PodcastLibraryStateCopyWith<$Res> implements $PodcastLibraryStateCopyWith<$Res> {
  factory _$PodcastLibraryStateCopyWith(_PodcastLibraryState value, $Res Function(_PodcastLibraryState) _then) = __$PodcastLibraryStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<PodcastChannel> discoverChannels, List<PodcastChannel> followingChannels, List<PodcastEpisode> offlineEpisodes, List<PodcastEpisode> recentEpisodes, bool isOnline, String? errorMessage
});




}
/// @nodoc
class __$PodcastLibraryStateCopyWithImpl<$Res>
    implements _$PodcastLibraryStateCopyWith<$Res> {
  __$PodcastLibraryStateCopyWithImpl(this._self, this._then);

  final _PodcastLibraryState _self;
  final $Res Function(_PodcastLibraryState) _then;

/// Create a copy of PodcastLibraryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? discoverChannels = null,Object? followingChannels = null,Object? offlineEpisodes = null,Object? recentEpisodes = null,Object? isOnline = null,Object? errorMessage = freezed,}) {
  return _then(_PodcastLibraryState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,discoverChannels: null == discoverChannels ? _self._discoverChannels : discoverChannels // ignore: cast_nullable_to_non_nullable
as List<PodcastChannel>,followingChannels: null == followingChannels ? _self._followingChannels : followingChannels // ignore: cast_nullable_to_non_nullable
as List<PodcastChannel>,offlineEpisodes: null == offlineEpisodes ? _self._offlineEpisodes : offlineEpisodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisode>,recentEpisodes: null == recentEpisodes ? _self._recentEpisodes : recentEpisodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisode>,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
