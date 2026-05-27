// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manga_reader_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MangaReaderState {

 bool get isLoading; MangaChapter? get currentChapter; List<String> get pageUrls; int get currentPageIndex; Map<int, List<MangaBubble>> get pageBubbles; bool get isOcrProcessing; bool get isTranslating; String? get errorMessage;
/// Create a copy of MangaReaderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaReaderStateCopyWith<MangaReaderState> get copyWith => _$MangaReaderStateCopyWithImpl<MangaReaderState>(this as MangaReaderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaReaderState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.currentChapter, currentChapter) || other.currentChapter == currentChapter)&&const DeepCollectionEquality().equals(other.pageUrls, pageUrls)&&(identical(other.currentPageIndex, currentPageIndex) || other.currentPageIndex == currentPageIndex)&&const DeepCollectionEquality().equals(other.pageBubbles, pageBubbles)&&(identical(other.isOcrProcessing, isOcrProcessing) || other.isOcrProcessing == isOcrProcessing)&&(identical(other.isTranslating, isTranslating) || other.isTranslating == isTranslating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,currentChapter,const DeepCollectionEquality().hash(pageUrls),currentPageIndex,const DeepCollectionEquality().hash(pageBubbles),isOcrProcessing,isTranslating,errorMessage);

@override
String toString() {
  return 'MangaReaderState(isLoading: $isLoading, currentChapter: $currentChapter, pageUrls: $pageUrls, currentPageIndex: $currentPageIndex, pageBubbles: $pageBubbles, isOcrProcessing: $isOcrProcessing, isTranslating: $isTranslating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $MangaReaderStateCopyWith<$Res>  {
  factory $MangaReaderStateCopyWith(MangaReaderState value, $Res Function(MangaReaderState) _then) = _$MangaReaderStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, MangaChapter? currentChapter, List<String> pageUrls, int currentPageIndex, Map<int, List<MangaBubble>> pageBubbles, bool isOcrProcessing, bool isTranslating, String? errorMessage
});


$MangaChapterCopyWith<$Res>? get currentChapter;

}
/// @nodoc
class _$MangaReaderStateCopyWithImpl<$Res>
    implements $MangaReaderStateCopyWith<$Res> {
  _$MangaReaderStateCopyWithImpl(this._self, this._then);

  final MangaReaderState _self;
  final $Res Function(MangaReaderState) _then;

/// Create a copy of MangaReaderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? currentChapter = freezed,Object? pageUrls = null,Object? currentPageIndex = null,Object? pageBubbles = null,Object? isOcrProcessing = null,Object? isTranslating = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,currentChapter: freezed == currentChapter ? _self.currentChapter : currentChapter // ignore: cast_nullable_to_non_nullable
as MangaChapter?,pageUrls: null == pageUrls ? _self.pageUrls : pageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,currentPageIndex: null == currentPageIndex ? _self.currentPageIndex : currentPageIndex // ignore: cast_nullable_to_non_nullable
as int,pageBubbles: null == pageBubbles ? _self.pageBubbles : pageBubbles // ignore: cast_nullable_to_non_nullable
as Map<int, List<MangaBubble>>,isOcrProcessing: null == isOcrProcessing ? _self.isOcrProcessing : isOcrProcessing // ignore: cast_nullable_to_non_nullable
as bool,isTranslating: null == isTranslating ? _self.isTranslating : isTranslating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of MangaReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaChapterCopyWith<$Res>? get currentChapter {
    if (_self.currentChapter == null) {
    return null;
  }

  return $MangaChapterCopyWith<$Res>(_self.currentChapter!, (value) {
    return _then(_self.copyWith(currentChapter: value));
  });
}
}


/// Adds pattern-matching-related methods to [MangaReaderState].
extension MangaReaderStatePatterns on MangaReaderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MangaReaderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MangaReaderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MangaReaderState value)  $default,){
final _that = this;
switch (_that) {
case _MangaReaderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MangaReaderState value)?  $default,){
final _that = this;
switch (_that) {
case _MangaReaderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  MangaChapter? currentChapter,  List<String> pageUrls,  int currentPageIndex,  Map<int, List<MangaBubble>> pageBubbles,  bool isOcrProcessing,  bool isTranslating,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MangaReaderState() when $default != null:
return $default(_that.isLoading,_that.currentChapter,_that.pageUrls,_that.currentPageIndex,_that.pageBubbles,_that.isOcrProcessing,_that.isTranslating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  MangaChapter? currentChapter,  List<String> pageUrls,  int currentPageIndex,  Map<int, List<MangaBubble>> pageBubbles,  bool isOcrProcessing,  bool isTranslating,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _MangaReaderState():
return $default(_that.isLoading,_that.currentChapter,_that.pageUrls,_that.currentPageIndex,_that.pageBubbles,_that.isOcrProcessing,_that.isTranslating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  MangaChapter? currentChapter,  List<String> pageUrls,  int currentPageIndex,  Map<int, List<MangaBubble>> pageBubbles,  bool isOcrProcessing,  bool isTranslating,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _MangaReaderState() when $default != null:
return $default(_that.isLoading,_that.currentChapter,_that.pageUrls,_that.currentPageIndex,_that.pageBubbles,_that.isOcrProcessing,_that.isTranslating,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _MangaReaderState implements MangaReaderState {
  const _MangaReaderState({this.isLoading = false, this.currentChapter, final  List<String> pageUrls = const [], this.currentPageIndex = 0, final  Map<int, List<MangaBubble>> pageBubbles = const {}, this.isOcrProcessing = false, this.isTranslating = false, this.errorMessage}): _pageUrls = pageUrls,_pageBubbles = pageBubbles;
  

@override@JsonKey() final  bool isLoading;
@override final  MangaChapter? currentChapter;
 final  List<String> _pageUrls;
@override@JsonKey() List<String> get pageUrls {
  if (_pageUrls is EqualUnmodifiableListView) return _pageUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pageUrls);
}

@override@JsonKey() final  int currentPageIndex;
 final  Map<int, List<MangaBubble>> _pageBubbles;
@override@JsonKey() Map<int, List<MangaBubble>> get pageBubbles {
  if (_pageBubbles is EqualUnmodifiableMapView) return _pageBubbles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pageBubbles);
}

@override@JsonKey() final  bool isOcrProcessing;
@override@JsonKey() final  bool isTranslating;
@override final  String? errorMessage;

/// Create a copy of MangaReaderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaReaderStateCopyWith<_MangaReaderState> get copyWith => __$MangaReaderStateCopyWithImpl<_MangaReaderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaReaderState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.currentChapter, currentChapter) || other.currentChapter == currentChapter)&&const DeepCollectionEquality().equals(other._pageUrls, _pageUrls)&&(identical(other.currentPageIndex, currentPageIndex) || other.currentPageIndex == currentPageIndex)&&const DeepCollectionEquality().equals(other._pageBubbles, _pageBubbles)&&(identical(other.isOcrProcessing, isOcrProcessing) || other.isOcrProcessing == isOcrProcessing)&&(identical(other.isTranslating, isTranslating) || other.isTranslating == isTranslating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,currentChapter,const DeepCollectionEquality().hash(_pageUrls),currentPageIndex,const DeepCollectionEquality().hash(_pageBubbles),isOcrProcessing,isTranslating,errorMessage);

@override
String toString() {
  return 'MangaReaderState(isLoading: $isLoading, currentChapter: $currentChapter, pageUrls: $pageUrls, currentPageIndex: $currentPageIndex, pageBubbles: $pageBubbles, isOcrProcessing: $isOcrProcessing, isTranslating: $isTranslating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$MangaReaderStateCopyWith<$Res> implements $MangaReaderStateCopyWith<$Res> {
  factory _$MangaReaderStateCopyWith(_MangaReaderState value, $Res Function(_MangaReaderState) _then) = __$MangaReaderStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, MangaChapter? currentChapter, List<String> pageUrls, int currentPageIndex, Map<int, List<MangaBubble>> pageBubbles, bool isOcrProcessing, bool isTranslating, String? errorMessage
});


@override $MangaChapterCopyWith<$Res>? get currentChapter;

}
/// @nodoc
class __$MangaReaderStateCopyWithImpl<$Res>
    implements _$MangaReaderStateCopyWith<$Res> {
  __$MangaReaderStateCopyWithImpl(this._self, this._then);

  final _MangaReaderState _self;
  final $Res Function(_MangaReaderState) _then;

/// Create a copy of MangaReaderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? currentChapter = freezed,Object? pageUrls = null,Object? currentPageIndex = null,Object? pageBubbles = null,Object? isOcrProcessing = null,Object? isTranslating = null,Object? errorMessage = freezed,}) {
  return _then(_MangaReaderState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,currentChapter: freezed == currentChapter ? _self.currentChapter : currentChapter // ignore: cast_nullable_to_non_nullable
as MangaChapter?,pageUrls: null == pageUrls ? _self._pageUrls : pageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,currentPageIndex: null == currentPageIndex ? _self.currentPageIndex : currentPageIndex // ignore: cast_nullable_to_non_nullable
as int,pageBubbles: null == pageBubbles ? _self._pageBubbles : pageBubbles // ignore: cast_nullable_to_non_nullable
as Map<int, List<MangaBubble>>,isOcrProcessing: null == isOcrProcessing ? _self.isOcrProcessing : isOcrProcessing // ignore: cast_nullable_to_non_nullable
as bool,isTranslating: null == isTranslating ? _self.isTranslating : isTranslating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of MangaReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MangaChapterCopyWith<$Res>? get currentChapter {
    if (_self.currentChapter == null) {
    return null;
  }

  return $MangaChapterCopyWith<$Res>(_self.currentChapter!, (value) {
    return _then(_self.copyWith(currentChapter: value));
  });
}
}

// dart format on
