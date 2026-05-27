// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manga_browse_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MangaBrowseState {

 bool get isLoading; List<MangaSeries> get results; MangaSeries? get selectedSeries; List<MangaChapter> get chapters; int get chapterPage; bool get hasMore;// mangaId → readable chapter count; -1 = still fetching
 Map<String, int> get chapterCounts; bool get showReadableOnly; String? get errorMessage;
/// Create a copy of MangaBrowseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaBrowseStateCopyWith<MangaBrowseState> get copyWith => _$MangaBrowseStateCopyWithImpl<MangaBrowseState>(this as MangaBrowseState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaBrowseState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.results, results)&&(identical(other.selectedSeries, selectedSeries) || other.selectedSeries == selectedSeries)&&const DeepCollectionEquality().equals(other.chapters, chapters)&&(identical(other.chapterPage, chapterPage) || other.chapterPage == chapterPage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&const DeepCollectionEquality().equals(other.chapterCounts, chapterCounts)&&(identical(other.showReadableOnly, showReadableOnly) || other.showReadableOnly == showReadableOnly)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(results),selectedSeries,const DeepCollectionEquality().hash(chapters),chapterPage,hasMore,const DeepCollectionEquality().hash(chapterCounts),showReadableOnly,errorMessage);

@override
String toString() {
  return 'MangaBrowseState(isLoading: $isLoading, results: $results, selectedSeries: $selectedSeries, chapters: $chapters, chapterPage: $chapterPage, hasMore: $hasMore, chapterCounts: $chapterCounts, showReadableOnly: $showReadableOnly, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $MangaBrowseStateCopyWith<$Res>  {
  factory $MangaBrowseStateCopyWith(MangaBrowseState value, $Res Function(MangaBrowseState) _then) = _$MangaBrowseStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<MangaSeries> results, MangaSeries? selectedSeries, List<MangaChapter> chapters, int chapterPage, bool hasMore, Map<String, int> chapterCounts, bool showReadableOnly, String? errorMessage
});


$MangaSeriesCopyWith<$Res>? get selectedSeries;

}
/// @nodoc
class _$MangaBrowseStateCopyWithImpl<$Res>
    implements $MangaBrowseStateCopyWith<$Res> {
  _$MangaBrowseStateCopyWithImpl(this._self, this._then);

  final MangaBrowseState _self;
  final $Res Function(MangaBrowseState) _then;

/// Create a copy of MangaBrowseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? results = null,Object? selectedSeries = freezed,Object? chapters = null,Object? chapterPage = null,Object? hasMore = null,Object? chapterCounts = null,Object? showReadableOnly = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<MangaSeries>,selectedSeries: freezed == selectedSeries ? _self.selectedSeries : selectedSeries // ignore: cast_nullable_to_non_nullable
as MangaSeries?,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<MangaChapter>,chapterPage: null == chapterPage ? _self.chapterPage : chapterPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,chapterCounts: null == chapterCounts ? _self.chapterCounts : chapterCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,showReadableOnly: null == showReadableOnly ? _self.showReadableOnly : showReadableOnly // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of MangaBrowseState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaSeriesCopyWith<$Res>? get selectedSeries {
    if (_self.selectedSeries == null) {
    return null;
  }

  return $MangaSeriesCopyWith<$Res>(_self.selectedSeries!, (value) {
    return _then(_self.copyWith(selectedSeries: value));
  });
}
}


/// Adds pattern-matching-related methods to [MangaBrowseState].
extension MangaBrowseStatePatterns on MangaBrowseState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MangaBrowseState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MangaBrowseState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MangaBrowseState value)  $default,){
final _that = this;
switch (_that) {
case _MangaBrowseState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MangaBrowseState value)?  $default,){
final _that = this;
switch (_that) {
case _MangaBrowseState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<MangaSeries> results,  MangaSeries? selectedSeries,  List<MangaChapter> chapters,  int chapterPage,  bool hasMore,  Map<String, int> chapterCounts,  bool showReadableOnly,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MangaBrowseState() when $default != null:
return $default(_that.isLoading,_that.results,_that.selectedSeries,_that.chapters,_that.chapterPage,_that.hasMore,_that.chapterCounts,_that.showReadableOnly,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<MangaSeries> results,  MangaSeries? selectedSeries,  List<MangaChapter> chapters,  int chapterPage,  bool hasMore,  Map<String, int> chapterCounts,  bool showReadableOnly,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _MangaBrowseState():
return $default(_that.isLoading,_that.results,_that.selectedSeries,_that.chapters,_that.chapterPage,_that.hasMore,_that.chapterCounts,_that.showReadableOnly,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<MangaSeries> results,  MangaSeries? selectedSeries,  List<MangaChapter> chapters,  int chapterPage,  bool hasMore,  Map<String, int> chapterCounts,  bool showReadableOnly,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _MangaBrowseState() when $default != null:
return $default(_that.isLoading,_that.results,_that.selectedSeries,_that.chapters,_that.chapterPage,_that.hasMore,_that.chapterCounts,_that.showReadableOnly,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _MangaBrowseState implements MangaBrowseState {
  const _MangaBrowseState({this.isLoading = false, final  List<MangaSeries> results = const [], this.selectedSeries, final  List<MangaChapter> chapters = const [], this.chapterPage = 0, this.hasMore = true, final  Map<String, int> chapterCounts = const {}, this.showReadableOnly = false, this.errorMessage}): _results = results,_chapters = chapters,_chapterCounts = chapterCounts;
  

@override@JsonKey() final  bool isLoading;
 final  List<MangaSeries> _results;
@override@JsonKey() List<MangaSeries> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override final  MangaSeries? selectedSeries;
 final  List<MangaChapter> _chapters;
@override@JsonKey() List<MangaChapter> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

@override@JsonKey() final  int chapterPage;
@override@JsonKey() final  bool hasMore;
// mangaId → readable chapter count; -1 = still fetching
 final  Map<String, int> _chapterCounts;
// mangaId → readable chapter count; -1 = still fetching
@override@JsonKey() Map<String, int> get chapterCounts {
  if (_chapterCounts is EqualUnmodifiableMapView) return _chapterCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chapterCounts);
}

@override@JsonKey() final  bool showReadableOnly;
@override final  String? errorMessage;

/// Create a copy of MangaBrowseState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaBrowseStateCopyWith<_MangaBrowseState> get copyWith => __$MangaBrowseStateCopyWithImpl<_MangaBrowseState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaBrowseState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._results, _results)&&(identical(other.selectedSeries, selectedSeries) || other.selectedSeries == selectedSeries)&&const DeepCollectionEquality().equals(other._chapters, _chapters)&&(identical(other.chapterPage, chapterPage) || other.chapterPage == chapterPage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&const DeepCollectionEquality().equals(other._chapterCounts, _chapterCounts)&&(identical(other.showReadableOnly, showReadableOnly) || other.showReadableOnly == showReadableOnly)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_results),selectedSeries,const DeepCollectionEquality().hash(_chapters),chapterPage,hasMore,const DeepCollectionEquality().hash(_chapterCounts),showReadableOnly,errorMessage);

@override
String toString() {
  return 'MangaBrowseState(isLoading: $isLoading, results: $results, selectedSeries: $selectedSeries, chapters: $chapters, chapterPage: $chapterPage, hasMore: $hasMore, chapterCounts: $chapterCounts, showReadableOnly: $showReadableOnly, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$MangaBrowseStateCopyWith<$Res> implements $MangaBrowseStateCopyWith<$Res> {
  factory _$MangaBrowseStateCopyWith(_MangaBrowseState value, $Res Function(_MangaBrowseState) _then) = __$MangaBrowseStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<MangaSeries> results, MangaSeries? selectedSeries, List<MangaChapter> chapters, int chapterPage, bool hasMore, Map<String, int> chapterCounts, bool showReadableOnly, String? errorMessage
});


@override $MangaSeriesCopyWith<$Res>? get selectedSeries;

}
/// @nodoc
class __$MangaBrowseStateCopyWithImpl<$Res>
    implements _$MangaBrowseStateCopyWith<$Res> {
  __$MangaBrowseStateCopyWithImpl(this._self, this._then);

  final _MangaBrowseState _self;
  final $Res Function(_MangaBrowseState) _then;

/// Create a copy of MangaBrowseState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? results = null,Object? selectedSeries = freezed,Object? chapters = null,Object? chapterPage = null,Object? hasMore = null,Object? chapterCounts = null,Object? showReadableOnly = null,Object? errorMessage = freezed,}) {
  return _then(_MangaBrowseState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<MangaSeries>,selectedSeries: freezed == selectedSeries ? _self.selectedSeries : selectedSeries // ignore: cast_nullable_to_non_nullable
as MangaSeries?,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<MangaChapter>,chapterPage: null == chapterPage ? _self.chapterPage : chapterPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,chapterCounts: null == chapterCounts ? _self._chapterCounts : chapterCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,showReadableOnly: null == showReadableOnly ? _self.showReadableOnly : showReadableOnly // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of MangaBrowseState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaSeriesCopyWith<$Res>? get selectedSeries {
    if (_self.selectedSeries == null) {
    return null;
  }

  return $MangaSeriesCopyWith<$Res>(_self.selectedSeries!, (value) {
    return _then(_self.copyWith(selectedSeries: value));
  });
}
}

// dart format on
