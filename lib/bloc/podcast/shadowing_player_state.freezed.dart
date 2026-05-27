// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shadowing_player_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShadowingPlayerState {

 PodcastEpisode? get episode; List<SentenceSegment> get segments; int get currentSegmentIndex; bool get isPlaying; Duration get position; Duration get duration; bool get isRecording; bool get isLoading; double get analysisProgress; String? get processingLabel; bool get isLooping; ShadowingSession? get lastSession; String? get errorMessage;
/// Create a copy of ShadowingPlayerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShadowingPlayerStateCopyWith<ShadowingPlayerState> get copyWith => _$ShadowingPlayerStateCopyWithImpl<ShadowingPlayerState>(this as ShadowingPlayerState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShadowingPlayerState&&(identical(other.episode, episode) || other.episode == episode)&&const DeepCollectionEquality().equals(other.segments, segments)&&(identical(other.currentSegmentIndex, currentSegmentIndex) || other.currentSegmentIndex == currentSegmentIndex)&&(identical(other.isPlaying, isPlaying) || other.isPlaying == isPlaying)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.isRecording, isRecording) || other.isRecording == isRecording)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.analysisProgress, analysisProgress) || other.analysisProgress == analysisProgress)&&(identical(other.processingLabel, processingLabel) || other.processingLabel == processingLabel)&&(identical(other.isLooping, isLooping) || other.isLooping == isLooping)&&(identical(other.lastSession, lastSession) || other.lastSession == lastSession)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,episode,const DeepCollectionEquality().hash(segments),currentSegmentIndex,isPlaying,position,duration,isRecording,isLoading,analysisProgress,processingLabel,isLooping,lastSession,errorMessage);

@override
String toString() {
  return 'ShadowingPlayerState(episode: $episode, segments: $segments, currentSegmentIndex: $currentSegmentIndex, isPlaying: $isPlaying, position: $position, duration: $duration, isRecording: $isRecording, isLoading: $isLoading, analysisProgress: $analysisProgress, processingLabel: $processingLabel, isLooping: $isLooping, lastSession: $lastSession, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ShadowingPlayerStateCopyWith<$Res>  {
  factory $ShadowingPlayerStateCopyWith(ShadowingPlayerState value, $Res Function(ShadowingPlayerState) _then) = _$ShadowingPlayerStateCopyWithImpl;
@useResult
$Res call({
 PodcastEpisode? episode, List<SentenceSegment> segments, int currentSegmentIndex, bool isPlaying, Duration position, Duration duration, bool isRecording, bool isLoading, double analysisProgress, String? processingLabel, bool isLooping, ShadowingSession? lastSession, String? errorMessage
});


$PodcastEpisodeCopyWith<$Res>? get episode;$ShadowingSessionCopyWith<$Res>? get lastSession;

}
/// @nodoc
class _$ShadowingPlayerStateCopyWithImpl<$Res>
    implements $ShadowingPlayerStateCopyWith<$Res> {
  _$ShadowingPlayerStateCopyWithImpl(this._self, this._then);

  final ShadowingPlayerState _self;
  final $Res Function(ShadowingPlayerState) _then;

/// Create a copy of ShadowingPlayerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episode = freezed,Object? segments = null,Object? currentSegmentIndex = null,Object? isPlaying = null,Object? position = null,Object? duration = null,Object? isRecording = null,Object? isLoading = null,Object? analysisProgress = null,Object? processingLabel = freezed,Object? isLooping = null,Object? lastSession = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as PodcastEpisode?,segments: null == segments ? _self.segments : segments // ignore: cast_nullable_to_non_nullable
as List<SentenceSegment>,currentSegmentIndex: null == currentSegmentIndex ? _self.currentSegmentIndex : currentSegmentIndex // ignore: cast_nullable_to_non_nullable
as int,isPlaying: null == isPlaying ? _self.isPlaying : isPlaying // ignore: cast_nullable_to_non_nullable
as bool,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,isRecording: null == isRecording ? _self.isRecording : isRecording // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,analysisProgress: null == analysisProgress ? _self.analysisProgress : analysisProgress // ignore: cast_nullable_to_non_nullable
as double,processingLabel: freezed == processingLabel ? _self.processingLabel : processingLabel // ignore: cast_nullable_to_non_nullable
as String?,isLooping: null == isLooping ? _self.isLooping : isLooping // ignore: cast_nullable_to_non_nullable
as bool,lastSession: freezed == lastSession ? _self.lastSession : lastSession // ignore: cast_nullable_to_non_nullable
as ShadowingSession?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ShadowingPlayerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PodcastEpisodeCopyWith<$Res>? get episode {
    if (_self.episode == null) {
    return null;
  }

  return $PodcastEpisodeCopyWith<$Res>(_self.episode!, (value) {
    return _then(_self.copyWith(episode: value));
  });
}/// Create a copy of ShadowingPlayerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShadowingSessionCopyWith<$Res>? get lastSession {
    if (_self.lastSession == null) {
    return null;
  }

  return $ShadowingSessionCopyWith<$Res>(_self.lastSession!, (value) {
    return _then(_self.copyWith(lastSession: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShadowingPlayerState].
extension ShadowingPlayerStatePatterns on ShadowingPlayerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShadowingPlayerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShadowingPlayerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShadowingPlayerState value)  $default,){
final _that = this;
switch (_that) {
case _ShadowingPlayerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShadowingPlayerState value)?  $default,){
final _that = this;
switch (_that) {
case _ShadowingPlayerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PodcastEpisode? episode,  List<SentenceSegment> segments,  int currentSegmentIndex,  bool isPlaying,  Duration position,  Duration duration,  bool isRecording,  bool isLoading,  double analysisProgress,  String? processingLabel,  bool isLooping,  ShadowingSession? lastSession,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShadowingPlayerState() when $default != null:
return $default(_that.episode,_that.segments,_that.currentSegmentIndex,_that.isPlaying,_that.position,_that.duration,_that.isRecording,_that.isLoading,_that.analysisProgress,_that.processingLabel,_that.isLooping,_that.lastSession,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PodcastEpisode? episode,  List<SentenceSegment> segments,  int currentSegmentIndex,  bool isPlaying,  Duration position,  Duration duration,  bool isRecording,  bool isLoading,  double analysisProgress,  String? processingLabel,  bool isLooping,  ShadowingSession? lastSession,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ShadowingPlayerState():
return $default(_that.episode,_that.segments,_that.currentSegmentIndex,_that.isPlaying,_that.position,_that.duration,_that.isRecording,_that.isLoading,_that.analysisProgress,_that.processingLabel,_that.isLooping,_that.lastSession,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PodcastEpisode? episode,  List<SentenceSegment> segments,  int currentSegmentIndex,  bool isPlaying,  Duration position,  Duration duration,  bool isRecording,  bool isLoading,  double analysisProgress,  String? processingLabel,  bool isLooping,  ShadowingSession? lastSession,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ShadowingPlayerState() when $default != null:
return $default(_that.episode,_that.segments,_that.currentSegmentIndex,_that.isPlaying,_that.position,_that.duration,_that.isRecording,_that.isLoading,_that.analysisProgress,_that.processingLabel,_that.isLooping,_that.lastSession,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ShadowingPlayerState implements ShadowingPlayerState {
  const _ShadowingPlayerState({this.episode, final  List<SentenceSegment> segments = const [], this.currentSegmentIndex = 0, this.isPlaying = false, this.position = Duration.zero, this.duration = Duration.zero, this.isRecording = false, this.isLoading = false, this.analysisProgress = 0.0, this.processingLabel, this.isLooping = false, this.lastSession, this.errorMessage}): _segments = segments;
  

@override final  PodcastEpisode? episode;
 final  List<SentenceSegment> _segments;
@override@JsonKey() List<SentenceSegment> get segments {
  if (_segments is EqualUnmodifiableListView) return _segments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_segments);
}

@override@JsonKey() final  int currentSegmentIndex;
@override@JsonKey() final  bool isPlaying;
@override@JsonKey() final  Duration position;
@override@JsonKey() final  Duration duration;
@override@JsonKey() final  bool isRecording;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  double analysisProgress;
@override final  String? processingLabel;
@override@JsonKey() final  bool isLooping;
@override final  ShadowingSession? lastSession;
@override final  String? errorMessage;

/// Create a copy of ShadowingPlayerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShadowingPlayerStateCopyWith<_ShadowingPlayerState> get copyWith => __$ShadowingPlayerStateCopyWithImpl<_ShadowingPlayerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShadowingPlayerState&&(identical(other.episode, episode) || other.episode == episode)&&const DeepCollectionEquality().equals(other._segments, _segments)&&(identical(other.currentSegmentIndex, currentSegmentIndex) || other.currentSegmentIndex == currentSegmentIndex)&&(identical(other.isPlaying, isPlaying) || other.isPlaying == isPlaying)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.isRecording, isRecording) || other.isRecording == isRecording)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.analysisProgress, analysisProgress) || other.analysisProgress == analysisProgress)&&(identical(other.processingLabel, processingLabel) || other.processingLabel == processingLabel)&&(identical(other.isLooping, isLooping) || other.isLooping == isLooping)&&(identical(other.lastSession, lastSession) || other.lastSession == lastSession)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,episode,const DeepCollectionEquality().hash(_segments),currentSegmentIndex,isPlaying,position,duration,isRecording,isLoading,analysisProgress,processingLabel,isLooping,lastSession,errorMessage);

@override
String toString() {
  return 'ShadowingPlayerState(episode: $episode, segments: $segments, currentSegmentIndex: $currentSegmentIndex, isPlaying: $isPlaying, position: $position, duration: $duration, isRecording: $isRecording, isLoading: $isLoading, analysisProgress: $analysisProgress, processingLabel: $processingLabel, isLooping: $isLooping, lastSession: $lastSession, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ShadowingPlayerStateCopyWith<$Res> implements $ShadowingPlayerStateCopyWith<$Res> {
  factory _$ShadowingPlayerStateCopyWith(_ShadowingPlayerState value, $Res Function(_ShadowingPlayerState) _then) = __$ShadowingPlayerStateCopyWithImpl;
@override @useResult
$Res call({
 PodcastEpisode? episode, List<SentenceSegment> segments, int currentSegmentIndex, bool isPlaying, Duration position, Duration duration, bool isRecording, bool isLoading, double analysisProgress, String? processingLabel, bool isLooping, ShadowingSession? lastSession, String? errorMessage
});


@override $PodcastEpisodeCopyWith<$Res>? get episode;@override $ShadowingSessionCopyWith<$Res>? get lastSession;

}
/// @nodoc
class __$ShadowingPlayerStateCopyWithImpl<$Res>
    implements _$ShadowingPlayerStateCopyWith<$Res> {
  __$ShadowingPlayerStateCopyWithImpl(this._self, this._then);

  final _ShadowingPlayerState _self;
  final $Res Function(_ShadowingPlayerState) _then;

/// Create a copy of ShadowingPlayerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episode = freezed,Object? segments = null,Object? currentSegmentIndex = null,Object? isPlaying = null,Object? position = null,Object? duration = null,Object? isRecording = null,Object? isLoading = null,Object? analysisProgress = null,Object? processingLabel = freezed,Object? isLooping = null,Object? lastSession = freezed,Object? errorMessage = freezed,}) {
  return _then(_ShadowingPlayerState(
episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as PodcastEpisode?,segments: null == segments ? _self._segments : segments // ignore: cast_nullable_to_non_nullable
as List<SentenceSegment>,currentSegmentIndex: null == currentSegmentIndex ? _self.currentSegmentIndex : currentSegmentIndex // ignore: cast_nullable_to_non_nullable
as int,isPlaying: null == isPlaying ? _self.isPlaying : isPlaying // ignore: cast_nullable_to_non_nullable
as bool,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,isRecording: null == isRecording ? _self.isRecording : isRecording // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,analysisProgress: null == analysisProgress ? _self.analysisProgress : analysisProgress // ignore: cast_nullable_to_non_nullable
as double,processingLabel: freezed == processingLabel ? _self.processingLabel : processingLabel // ignore: cast_nullable_to_non_nullable
as String?,isLooping: null == isLooping ? _self.isLooping : isLooping // ignore: cast_nullable_to_non_nullable
as bool,lastSession: freezed == lastSession ? _self.lastSession : lastSession // ignore: cast_nullable_to_non_nullable
as ShadowingSession?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ShadowingPlayerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PodcastEpisodeCopyWith<$Res>? get episode {
    if (_self.episode == null) {
    return null;
  }

  return $PodcastEpisodeCopyWith<$Res>(_self.episode!, (value) {
    return _then(_self.copyWith(episode: value));
  });
}/// Create a copy of ShadowingPlayerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShadowingSessionCopyWith<$Res>? get lastSession {
    if (_self.lastSession == null) {
    return null;
  }

  return $ShadowingSessionCopyWith<$Res>(_self.lastSession!, (value) {
    return _then(_self.copyWith(lastSession: value));
  });
}
}

// dart format on
