// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'podcast_offline_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PodcastOfflineState {

 List<PodcastEpisode> get downloadedEpisodes; List<DownloadJob> get activeJobs; int get totalSizeBytes; int get storageLimitBytes;// 500 MB mock limit
 bool get isLoading; String? get errorMessage;
/// Create a copy of PodcastOfflineState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PodcastOfflineStateCopyWith<PodcastOfflineState> get copyWith => _$PodcastOfflineStateCopyWithImpl<PodcastOfflineState>(this as PodcastOfflineState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PodcastOfflineState&&const DeepCollectionEquality().equals(other.downloadedEpisodes, downloadedEpisodes)&&const DeepCollectionEquality().equals(other.activeJobs, activeJobs)&&(identical(other.totalSizeBytes, totalSizeBytes) || other.totalSizeBytes == totalSizeBytes)&&(identical(other.storageLimitBytes, storageLimitBytes) || other.storageLimitBytes == storageLimitBytes)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(downloadedEpisodes),const DeepCollectionEquality().hash(activeJobs),totalSizeBytes,storageLimitBytes,isLoading,errorMessage);

@override
String toString() {
  return 'PodcastOfflineState(downloadedEpisodes: $downloadedEpisodes, activeJobs: $activeJobs, totalSizeBytes: $totalSizeBytes, storageLimitBytes: $storageLimitBytes, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PodcastOfflineStateCopyWith<$Res>  {
  factory $PodcastOfflineStateCopyWith(PodcastOfflineState value, $Res Function(PodcastOfflineState) _then) = _$PodcastOfflineStateCopyWithImpl;
@useResult
$Res call({
 List<PodcastEpisode> downloadedEpisodes, List<DownloadJob> activeJobs, int totalSizeBytes, int storageLimitBytes, bool isLoading, String? errorMessage
});




}
/// @nodoc
class _$PodcastOfflineStateCopyWithImpl<$Res>
    implements $PodcastOfflineStateCopyWith<$Res> {
  _$PodcastOfflineStateCopyWithImpl(this._self, this._then);

  final PodcastOfflineState _self;
  final $Res Function(PodcastOfflineState) _then;

/// Create a copy of PodcastOfflineState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? downloadedEpisodes = null,Object? activeJobs = null,Object? totalSizeBytes = null,Object? storageLimitBytes = null,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
downloadedEpisodes: null == downloadedEpisodes ? _self.downloadedEpisodes : downloadedEpisodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisode>,activeJobs: null == activeJobs ? _self.activeJobs : activeJobs // ignore: cast_nullable_to_non_nullable
as List<DownloadJob>,totalSizeBytes: null == totalSizeBytes ? _self.totalSizeBytes : totalSizeBytes // ignore: cast_nullable_to_non_nullable
as int,storageLimitBytes: null == storageLimitBytes ? _self.storageLimitBytes : storageLimitBytes // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PodcastOfflineState].
extension PodcastOfflineStatePatterns on PodcastOfflineState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PodcastOfflineState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PodcastOfflineState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PodcastOfflineState value)  $default,){
final _that = this;
switch (_that) {
case _PodcastOfflineState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PodcastOfflineState value)?  $default,){
final _that = this;
switch (_that) {
case _PodcastOfflineState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PodcastEpisode> downloadedEpisodes,  List<DownloadJob> activeJobs,  int totalSizeBytes,  int storageLimitBytes,  bool isLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PodcastOfflineState() when $default != null:
return $default(_that.downloadedEpisodes,_that.activeJobs,_that.totalSizeBytes,_that.storageLimitBytes,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PodcastEpisode> downloadedEpisodes,  List<DownloadJob> activeJobs,  int totalSizeBytes,  int storageLimitBytes,  bool isLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PodcastOfflineState():
return $default(_that.downloadedEpisodes,_that.activeJobs,_that.totalSizeBytes,_that.storageLimitBytes,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PodcastEpisode> downloadedEpisodes,  List<DownloadJob> activeJobs,  int totalSizeBytes,  int storageLimitBytes,  bool isLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PodcastOfflineState() when $default != null:
return $default(_that.downloadedEpisodes,_that.activeJobs,_that.totalSizeBytes,_that.storageLimitBytes,_that.isLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PodcastOfflineState implements PodcastOfflineState {
  const _PodcastOfflineState({final  List<PodcastEpisode> downloadedEpisodes = const [], final  List<DownloadJob> activeJobs = const [], this.totalSizeBytes = 0, this.storageLimitBytes = 500 * 1024 * 1024, this.isLoading = false, this.errorMessage}): _downloadedEpisodes = downloadedEpisodes,_activeJobs = activeJobs;
  

 final  List<PodcastEpisode> _downloadedEpisodes;
@override@JsonKey() List<PodcastEpisode> get downloadedEpisodes {
  if (_downloadedEpisodes is EqualUnmodifiableListView) return _downloadedEpisodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_downloadedEpisodes);
}

 final  List<DownloadJob> _activeJobs;
@override@JsonKey() List<DownloadJob> get activeJobs {
  if (_activeJobs is EqualUnmodifiableListView) return _activeJobs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activeJobs);
}

@override@JsonKey() final  int totalSizeBytes;
@override@JsonKey() final  int storageLimitBytes;
// 500 MB mock limit
@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;

/// Create a copy of PodcastOfflineState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PodcastOfflineStateCopyWith<_PodcastOfflineState> get copyWith => __$PodcastOfflineStateCopyWithImpl<_PodcastOfflineState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PodcastOfflineState&&const DeepCollectionEquality().equals(other._downloadedEpisodes, _downloadedEpisodes)&&const DeepCollectionEquality().equals(other._activeJobs, _activeJobs)&&(identical(other.totalSizeBytes, totalSizeBytes) || other.totalSizeBytes == totalSizeBytes)&&(identical(other.storageLimitBytes, storageLimitBytes) || other.storageLimitBytes == storageLimitBytes)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_downloadedEpisodes),const DeepCollectionEquality().hash(_activeJobs),totalSizeBytes,storageLimitBytes,isLoading,errorMessage);

@override
String toString() {
  return 'PodcastOfflineState(downloadedEpisodes: $downloadedEpisodes, activeJobs: $activeJobs, totalSizeBytes: $totalSizeBytes, storageLimitBytes: $storageLimitBytes, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PodcastOfflineStateCopyWith<$Res> implements $PodcastOfflineStateCopyWith<$Res> {
  factory _$PodcastOfflineStateCopyWith(_PodcastOfflineState value, $Res Function(_PodcastOfflineState) _then) = __$PodcastOfflineStateCopyWithImpl;
@override @useResult
$Res call({
 List<PodcastEpisode> downloadedEpisodes, List<DownloadJob> activeJobs, int totalSizeBytes, int storageLimitBytes, bool isLoading, String? errorMessage
});




}
/// @nodoc
class __$PodcastOfflineStateCopyWithImpl<$Res>
    implements _$PodcastOfflineStateCopyWith<$Res> {
  __$PodcastOfflineStateCopyWithImpl(this._self, this._then);

  final _PodcastOfflineState _self;
  final $Res Function(_PodcastOfflineState) _then;

/// Create a copy of PodcastOfflineState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? downloadedEpisodes = null,Object? activeJobs = null,Object? totalSizeBytes = null,Object? storageLimitBytes = null,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_PodcastOfflineState(
downloadedEpisodes: null == downloadedEpisodes ? _self._downloadedEpisodes : downloadedEpisodes // ignore: cast_nullable_to_non_nullable
as List<PodcastEpisode>,activeJobs: null == activeJobs ? _self._activeJobs : activeJobs // ignore: cast_nullable_to_non_nullable
as List<DownloadJob>,totalSizeBytes: null == totalSizeBytes ? _self.totalSizeBytes : totalSizeBytes // ignore: cast_nullable_to_non_nullable
as int,storageLimitBytes: null == storageLimitBytes ? _self.storageLimitBytes : storageLimitBytes // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
