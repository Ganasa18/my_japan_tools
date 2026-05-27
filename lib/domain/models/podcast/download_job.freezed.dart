// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'download_job.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DownloadJob {

 String get episodeId; String get episodeTitle; DownloadStatus get status; double get progress; bool get transcribeDone; bool get furiganaDone; String? get errorMessage;
/// Create a copy of DownloadJob
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadJobCopyWith<DownloadJob> get copyWith => _$DownloadJobCopyWithImpl<DownloadJob>(this as DownloadJob, _$identity);

  /// Serializes this DownloadJob to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadJob&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.episodeTitle, episodeTitle) || other.episodeTitle == episodeTitle)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.transcribeDone, transcribeDone) || other.transcribeDone == transcribeDone)&&(identical(other.furiganaDone, furiganaDone) || other.furiganaDone == furiganaDone)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,episodeId,episodeTitle,status,progress,transcribeDone,furiganaDone,errorMessage);

@override
String toString() {
  return 'DownloadJob(episodeId: $episodeId, episodeTitle: $episodeTitle, status: $status, progress: $progress, transcribeDone: $transcribeDone, furiganaDone: $furiganaDone, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $DownloadJobCopyWith<$Res>  {
  factory $DownloadJobCopyWith(DownloadJob value, $Res Function(DownloadJob) _then) = _$DownloadJobCopyWithImpl;
@useResult
$Res call({
 String episodeId, String episodeTitle, DownloadStatus status, double progress, bool transcribeDone, bool furiganaDone, String? errorMessage
});




}
/// @nodoc
class _$DownloadJobCopyWithImpl<$Res>
    implements $DownloadJobCopyWith<$Res> {
  _$DownloadJobCopyWithImpl(this._self, this._then);

  final DownloadJob _self;
  final $Res Function(DownloadJob) _then;

/// Create a copy of DownloadJob
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodeId = null,Object? episodeTitle = null,Object? status = null,Object? progress = null,Object? transcribeDone = null,Object? furiganaDone = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,episodeTitle: null == episodeTitle ? _self.episodeTitle : episodeTitle // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DownloadStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,transcribeDone: null == transcribeDone ? _self.transcribeDone : transcribeDone // ignore: cast_nullable_to_non_nullable
as bool,furiganaDone: null == furiganaDone ? _self.furiganaDone : furiganaDone // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DownloadJob].
extension DownloadJobPatterns on DownloadJob {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadJob value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadJob() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadJob value)  $default,){
final _that = this;
switch (_that) {
case _DownloadJob():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadJob value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadJob() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String episodeId,  String episodeTitle,  DownloadStatus status,  double progress,  bool transcribeDone,  bool furiganaDone,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadJob() when $default != null:
return $default(_that.episodeId,_that.episodeTitle,_that.status,_that.progress,_that.transcribeDone,_that.furiganaDone,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String episodeId,  String episodeTitle,  DownloadStatus status,  double progress,  bool transcribeDone,  bool furiganaDone,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _DownloadJob():
return $default(_that.episodeId,_that.episodeTitle,_that.status,_that.progress,_that.transcribeDone,_that.furiganaDone,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String episodeId,  String episodeTitle,  DownloadStatus status,  double progress,  bool transcribeDone,  bool furiganaDone,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _DownloadJob() when $default != null:
return $default(_that.episodeId,_that.episodeTitle,_that.status,_that.progress,_that.transcribeDone,_that.furiganaDone,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadJob implements DownloadJob {
  const _DownloadJob({required this.episodeId, required this.episodeTitle, this.status = DownloadStatus.queued, this.progress = 0.0, this.transcribeDone = false, this.furiganaDone = false, this.errorMessage});
  factory _DownloadJob.fromJson(Map<String, dynamic> json) => _$DownloadJobFromJson(json);

@override final  String episodeId;
@override final  String episodeTitle;
@override@JsonKey() final  DownloadStatus status;
@override@JsonKey() final  double progress;
@override@JsonKey() final  bool transcribeDone;
@override@JsonKey() final  bool furiganaDone;
@override final  String? errorMessage;

/// Create a copy of DownloadJob
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadJobCopyWith<_DownloadJob> get copyWith => __$DownloadJobCopyWithImpl<_DownloadJob>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadJobToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadJob&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.episodeTitle, episodeTitle) || other.episodeTitle == episodeTitle)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.transcribeDone, transcribeDone) || other.transcribeDone == transcribeDone)&&(identical(other.furiganaDone, furiganaDone) || other.furiganaDone == furiganaDone)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,episodeId,episodeTitle,status,progress,transcribeDone,furiganaDone,errorMessage);

@override
String toString() {
  return 'DownloadJob(episodeId: $episodeId, episodeTitle: $episodeTitle, status: $status, progress: $progress, transcribeDone: $transcribeDone, furiganaDone: $furiganaDone, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$DownloadJobCopyWith<$Res> implements $DownloadJobCopyWith<$Res> {
  factory _$DownloadJobCopyWith(_DownloadJob value, $Res Function(_DownloadJob) _then) = __$DownloadJobCopyWithImpl;
@override @useResult
$Res call({
 String episodeId, String episodeTitle, DownloadStatus status, double progress, bool transcribeDone, bool furiganaDone, String? errorMessage
});




}
/// @nodoc
class __$DownloadJobCopyWithImpl<$Res>
    implements _$DownloadJobCopyWith<$Res> {
  __$DownloadJobCopyWithImpl(this._self, this._then);

  final _DownloadJob _self;
  final $Res Function(_DownloadJob) _then;

/// Create a copy of DownloadJob
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodeId = null,Object? episodeTitle = null,Object? status = null,Object? progress = null,Object? transcribeDone = null,Object? furiganaDone = null,Object? errorMessage = freezed,}) {
  return _then(_DownloadJob(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,episodeTitle: null == episodeTitle ? _self.episodeTitle : episodeTitle // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DownloadStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,transcribeDone: null == transcribeDone ? _self.transcribeDone : transcribeDone // ignore: cast_nullable_to_non_nullable
as bool,furiganaDone: null == furiganaDone ? _self.furiganaDone : furiganaDone // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
