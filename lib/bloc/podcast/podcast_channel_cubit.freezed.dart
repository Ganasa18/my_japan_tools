// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'podcast_channel_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PodcastChannelState {

 bool get isLoading; List<PodcastEpisode> get episodes; bool get isOnline; String? get errorMessage;
/// Create a copy of PodcastChannelState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastChannelStateCopyWith<PodcastChannelState> get copyWith => _$PodcastChannelStateCopyWithImpl<PodcastChannelState>(this as PodcastChannelState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastChannelState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.episodes, episodes)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(episodes),isOnline,errorMessage);

@override
String toString() {
  return 'PodcastChannelState(isLoading: $isLoading, episodes: $episodes, isOnline: $isOnline, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PodcastChannelStateCopyWith<$Res>  {
  factory $PodcastChannelStateCopyWith(PodcastChannelState value, $Res Function(PodcastChannelState) _then) = _$PodcastChannelStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<PodcastEpisode> episodes, bool isOnline, String? errorMessage
});




}
/// @nodoc
class _$PodcastChannelStateCopyWithImpl<$Res>
    implements $PodcastChannelStateCopyWith<$Res> {
  _$PodcastChannelStateCopyWithImpl(this._self, this._then);

  final PodcastChannelState _self;
  final $Res Function(PodcastChannelState) _then;

/// Create a copy of PodcastChannelState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? episodes = null,Object? isOnline = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,episodes: null == episodes ? _self.episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisode>,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastChannelState].
extension PodcastChannelStatePatterns on PodcastChannelState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastChannelState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastChannelState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastChannelState value)  $default,){
final _that = this;
switch (_that) {
case _PodcastChannelState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastChannelState value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastChannelState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<PodcastEpisode> episodes,  bool isOnline,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastChannelState() when $default != null:
return $default(_that.isLoading,_that.episodes,_that.isOnline,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<PodcastEpisode> episodes,  bool isOnline,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PodcastChannelState():
return $default(_that.isLoading,_that.episodes,_that.isOnline,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<PodcastEpisode> episodes,  bool isOnline,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PodcastChannelState() when $default != null:
return $default(_that.isLoading,_that.episodes,_that.isOnline,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PodcastChannelState implements PodcastChannelState {
  const _PodcastChannelState({this.isLoading = false, final  List<PodcastEpisode> episodes = const [], this.isOnline = true, this.errorMessage}): _episodes = episodes;
  

@override@JsonKey() final  bool isLoading;
 final  List<PodcastEpisode> _episodes;
@override@JsonKey() List<PodcastEpisode> get episodes {
  if (_episodes is EqualUnmodifiableListView) return _episodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_episodes);
}

@override@JsonKey() final  bool isOnline;
@override final  String? errorMessage;

/// Create a copy of PodcastChannelState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastChannelStateCopyWith<_PodcastChannelState> get copyWith => __$PodcastChannelStateCopyWithImpl<_PodcastChannelState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastChannelState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._episodes, _episodes)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_episodes),isOnline,errorMessage);

@override
String toString() {
  return 'PodcastChannelState(isLoading: $isLoading, episodes: $episodes, isOnline: $isOnline, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PodcastChannelStateCopyWith<$Res> implements $PodcastChannelStateCopyWith<$Res> {
  factory _$PodcastChannelStateCopyWith(_PodcastChannelState value, $Res Function(_PodcastChannelState) _then) = __$PodcastChannelStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<PodcastEpisode> episodes, bool isOnline, String? errorMessage
});




}
/// @nodoc
class __$PodcastChannelStateCopyWithImpl<$Res>
    implements _$PodcastChannelStateCopyWith<$Res> {
  __$PodcastChannelStateCopyWithImpl(this._self, this._then);

  final _PodcastChannelState _self;
  final $Res Function(_PodcastChannelState) _then;

/// Create a copy of PodcastChannelState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? episodes = null,Object? isOnline = null,Object? errorMessage = freezed,}) {
  return _then(_PodcastChannelState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,episodes: null == episodes ? _self._episodes : episodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisode>,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
