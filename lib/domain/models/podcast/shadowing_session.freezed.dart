// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shadowing_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShadowingSession {

 String get id; String get episodeId; int get sentenceIndex; String get recordingPath; double get score; List<String> get feedbackPills; String? get aiFeedback; String get createdAt;
/// Create a copy of ShadowingSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShadowingSessionCopyWith<ShadowingSession> get copyWith => _$ShadowingSessionCopyWithImpl<ShadowingSession>(this as ShadowingSession, _$identity);

  /// Serializes this ShadowingSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShadowingSession&&(identical(other.id, id) || other.id == id)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.sentenceIndex, sentenceIndex) || other.sentenceIndex == sentenceIndex)&&(identical(other.recordingPath, recordingPath) || other.recordingPath == recordingPath)&&(identical(other.score, score) || other.score == score)&&const DeepCollectionEquality().equals(other.feedbackPills, feedbackPills)&&(identical(other.aiFeedback, aiFeedback) || other.aiFeedback == aiFeedback)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,episodeId,sentenceIndex,recordingPath,score,const DeepCollectionEquality().hash(feedbackPills),aiFeedback,createdAt);

@override
String toString() {
  return 'ShadowingSession(id: $id, episodeId: $episodeId, sentenceIndex: $sentenceIndex, recordingPath: $recordingPath, score: $score, feedbackPills: $feedbackPills, aiFeedback: $aiFeedback, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ShadowingSessionCopyWith<$Res>  {
  factory $ShadowingSessionCopyWith(ShadowingSession value, $Res Function(ShadowingSession) _then) = _$ShadowingSessionCopyWithImpl;
@useResult
$Res call({
 String id, String episodeId, int sentenceIndex, String recordingPath, double score, List<String> feedbackPills, String? aiFeedback, String createdAt
});




}
/// @nodoc
class _$ShadowingSessionCopyWithImpl<$Res>
    implements $ShadowingSessionCopyWith<$Res> {
  _$ShadowingSessionCopyWithImpl(this._self, this._then);

  final ShadowingSession _self;
  final $Res Function(ShadowingSession) _then;

/// Create a copy of ShadowingSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? episodeId = null,Object? sentenceIndex = null,Object? recordingPath = null,Object? score = null,Object? feedbackPills = null,Object? aiFeedback = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,sentenceIndex: null == sentenceIndex ? _self.sentenceIndex : sentenceIndex // ignore: cast_nullable_to_non_nullable
as int,recordingPath: null == recordingPath ? _self.recordingPath : recordingPath // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,feedbackPills: null == feedbackPills ? _self.feedbackPills : feedbackPills // ignore: cast_nullable_to_non_nullable
as List<String>,aiFeedback: freezed == aiFeedback ? _self.aiFeedback : aiFeedback // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ShadowingSession].
extension ShadowingSessionPatterns on ShadowingSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShadowingSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShadowingSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShadowingSession value)  $default,){
final _that = this;
switch (_that) {
case _ShadowingSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShadowingSession value)?  $default,){
final _that = this;
switch (_that) {
case _ShadowingSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String episodeId,  int sentenceIndex,  String recordingPath,  double score,  List<String> feedbackPills,  String? aiFeedback,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShadowingSession() when $default != null:
return $default(_that.id,_that.episodeId,_that.sentenceIndex,_that.recordingPath,_that.score,_that.feedbackPills,_that.aiFeedback,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String episodeId,  int sentenceIndex,  String recordingPath,  double score,  List<String> feedbackPills,  String? aiFeedback,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _ShadowingSession():
return $default(_that.id,_that.episodeId,_that.sentenceIndex,_that.recordingPath,_that.score,_that.feedbackPills,_that.aiFeedback,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String episodeId,  int sentenceIndex,  String recordingPath,  double score,  List<String> feedbackPills,  String? aiFeedback,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ShadowingSession() when $default != null:
return $default(_that.id,_that.episodeId,_that.sentenceIndex,_that.recordingPath,_that.score,_that.feedbackPills,_that.aiFeedback,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShadowingSession implements ShadowingSession {
  const _ShadowingSession({required this.id, required this.episodeId, required this.sentenceIndex, required this.recordingPath, this.score = 0.0, final  List<String> feedbackPills = const [], this.aiFeedback, required this.createdAt}): _feedbackPills = feedbackPills;
  factory _ShadowingSession.fromJson(Map<String, dynamic> json) => _$ShadowingSessionFromJson(json);

@override final  String id;
@override final  String episodeId;
@override final  int sentenceIndex;
@override final  String recordingPath;
@override@JsonKey() final  double score;
 final  List<String> _feedbackPills;
@override@JsonKey() List<String> get feedbackPills {
  if (_feedbackPills is EqualUnmodifiableListView) return _feedbackPills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_feedbackPills);
}

@override final  String? aiFeedback;
@override final  String createdAt;

/// Create a copy of ShadowingSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShadowingSessionCopyWith<_ShadowingSession> get copyWith => __$ShadowingSessionCopyWithImpl<_ShadowingSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShadowingSessionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShadowingSession&&(identical(other.id, id) || other.id == id)&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.sentenceIndex, sentenceIndex) || other.sentenceIndex == sentenceIndex)&&(identical(other.recordingPath, recordingPath) || other.recordingPath == recordingPath)&&(identical(other.score, score) || other.score == score)&&const DeepCollectionEquality().equals(other._feedbackPills, _feedbackPills)&&(identical(other.aiFeedback, aiFeedback) || other.aiFeedback == aiFeedback)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,episodeId,sentenceIndex,recordingPath,score,const DeepCollectionEquality().hash(_feedbackPills),aiFeedback,createdAt);

@override
String toString() {
  return 'ShadowingSession(id: $id, episodeId: $episodeId, sentenceIndex: $sentenceIndex, recordingPath: $recordingPath, score: $score, feedbackPills: $feedbackPills, aiFeedback: $aiFeedback, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ShadowingSessionCopyWith<$Res> implements $ShadowingSessionCopyWith<$Res> {
  factory _$ShadowingSessionCopyWith(_ShadowingSession value, $Res Function(_ShadowingSession) _then) = __$ShadowingSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, String episodeId, int sentenceIndex, String recordingPath, double score, List<String> feedbackPills, String? aiFeedback, String createdAt
});




}
/// @nodoc
class __$ShadowingSessionCopyWithImpl<$Res>
    implements _$ShadowingSessionCopyWith<$Res> {
  __$ShadowingSessionCopyWithImpl(this._self, this._then);

  final _ShadowingSession _self;
  final $Res Function(_ShadowingSession) _then;

/// Create a copy of ShadowingSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? episodeId = null,Object? sentenceIndex = null,Object? recordingPath = null,Object? score = null,Object? feedbackPills = null,Object? aiFeedback = freezed,Object? createdAt = null,}) {
  return _then(_ShadowingSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,sentenceIndex: null == sentenceIndex ? _self.sentenceIndex : sentenceIndex // ignore: cast_nullable_to_non_nullable
as int,recordingPath: null == recordingPath ? _self.recordingPath : recordingPath // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,feedbackPills: null == feedbackPills ? _self._feedbackPills : feedbackPills // ignore: cast_nullable_to_non_nullable
as List<String>,aiFeedback: freezed == aiFeedback ? _self.aiFeedback : aiFeedback // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
