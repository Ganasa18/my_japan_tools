// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manga_chapter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MangaChapter {

 String get id; String get mangaId; String get chapterNumber; String? get title; int get pageCount; String? get scanlationGroup; DateTime? get publishAt; bool get isDownloaded; String? get localPath; String get ocrStatus;// 'pending', 'processing', 'done', 'failed'
 int get translatedPages;
/// Create a copy of MangaChapter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaChapterCopyWith<MangaChapter> get copyWith => _$MangaChapterCopyWithImpl<MangaChapter>(this as MangaChapter, _$identity);

  /// Serializes this MangaChapter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaChapter&&(identical(other.id, id) || other.id == id)&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.chapterNumber, chapterNumber) || other.chapterNumber == chapterNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.pageCount, pageCount) || other.pageCount == pageCount)&&(identical(other.scanlationGroup, scanlationGroup) || other.scanlationGroup == scanlationGroup)&&(identical(other.publishAt, publishAt) || other.publishAt == publishAt)&&(identical(other.isDownloaded, isDownloaded) || other.isDownloaded == isDownloaded)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.ocrStatus, ocrStatus) || other.ocrStatus == ocrStatus)&&(identical(other.translatedPages, translatedPages) || other.translatedPages == translatedPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,mangaId,chapterNumber,title,pageCount,scanlationGroup,publishAt,isDownloaded,localPath,ocrStatus,translatedPages);

@override
String toString() {
  return 'MangaChapter(id: $id, mangaId: $mangaId, chapterNumber: $chapterNumber, title: $title, pageCount: $pageCount, scanlationGroup: $scanlationGroup, publishAt: $publishAt, isDownloaded: $isDownloaded, localPath: $localPath, ocrStatus: $ocrStatus, translatedPages: $translatedPages)';
}


}

/// @nodoc
abstract mixin class $MangaChapterCopyWith<$Res>  {
  factory $MangaChapterCopyWith(MangaChapter value, $Res Function(MangaChapter) _then) = _$MangaChapterCopyWithImpl;
@useResult
$Res call({
 String id, String mangaId, String chapterNumber, String? title, int pageCount, String? scanlationGroup, DateTime? publishAt, bool isDownloaded, String? localPath, String ocrStatus, int translatedPages
});




}
/// @nodoc
class _$MangaChapterCopyWithImpl<$Res>
    implements $MangaChapterCopyWith<$Res> {
  _$MangaChapterCopyWithImpl(this._self, this._then);

  final MangaChapter _self;
  final $Res Function(MangaChapter) _then;

/// Create a copy of MangaChapter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? mangaId = null,Object? chapterNumber = null,Object? title = freezed,Object? pageCount = null,Object? scanlationGroup = freezed,Object? publishAt = freezed,Object? isDownloaded = null,Object? localPath = freezed,Object? ocrStatus = null,Object? translatedPages = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,chapterNumber: null == chapterNumber ? _self.chapterNumber : chapterNumber // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,pageCount: null == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int,scanlationGroup: freezed == scanlationGroup ? _self.scanlationGroup : scanlationGroup // ignore: cast_nullable_to_non_nullable
as String?,publishAt: freezed == publishAt ? _self.publishAt : publishAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isDownloaded: null == isDownloaded ? _self.isDownloaded : isDownloaded // ignore: cast_nullable_to_non_nullable
as bool,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,ocrStatus: null == ocrStatus ? _self.ocrStatus : ocrStatus // ignore: cast_nullable_to_non_nullable
as String,translatedPages: null == translatedPages ? _self.translatedPages : translatedPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MangaChapter].
extension MangaChapterPatterns on MangaChapter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MangaChapter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MangaChapter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MangaChapter value)  $default,){
final _that = this;
switch (_that) {
case _MangaChapter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MangaChapter value)?  $default,){
final _that = this;
switch (_that) {
case _MangaChapter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String mangaId,  String chapterNumber,  String? title,  int pageCount,  String? scanlationGroup,  DateTime? publishAt,  bool isDownloaded,  String? localPath,  String ocrStatus,  int translatedPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MangaChapter() when $default != null:
return $default(_that.id,_that.mangaId,_that.chapterNumber,_that.title,_that.pageCount,_that.scanlationGroup,_that.publishAt,_that.isDownloaded,_that.localPath,_that.ocrStatus,_that.translatedPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String mangaId,  String chapterNumber,  String? title,  int pageCount,  String? scanlationGroup,  DateTime? publishAt,  bool isDownloaded,  String? localPath,  String ocrStatus,  int translatedPages)  $default,) {final _that = this;
switch (_that) {
case _MangaChapter():
return $default(_that.id,_that.mangaId,_that.chapterNumber,_that.title,_that.pageCount,_that.scanlationGroup,_that.publishAt,_that.isDownloaded,_that.localPath,_that.ocrStatus,_that.translatedPages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String mangaId,  String chapterNumber,  String? title,  int pageCount,  String? scanlationGroup,  DateTime? publishAt,  bool isDownloaded,  String? localPath,  String ocrStatus,  int translatedPages)?  $default,) {final _that = this;
switch (_that) {
case _MangaChapter() when $default != null:
return $default(_that.id,_that.mangaId,_that.chapterNumber,_that.title,_that.pageCount,_that.scanlationGroup,_that.publishAt,_that.isDownloaded,_that.localPath,_that.ocrStatus,_that.translatedPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MangaChapter implements MangaChapter {
  const _MangaChapter({required this.id, required this.mangaId, required this.chapterNumber, this.title, this.pageCount = 0, this.scanlationGroup, this.publishAt, this.isDownloaded = false, this.localPath, this.ocrStatus = 'pending', this.translatedPages = 0});
  factory _MangaChapter.fromJson(Map<String, dynamic> json) => _$MangaChapterFromJson(json);

@override final  String id;
@override final  String mangaId;
@override final  String chapterNumber;
@override final  String? title;
@override@JsonKey() final  int pageCount;
@override final  String? scanlationGroup;
@override final  DateTime? publishAt;
@override@JsonKey() final  bool isDownloaded;
@override final  String? localPath;
@override@JsonKey() final  String ocrStatus;
// 'pending', 'processing', 'done', 'failed'
@override@JsonKey() final  int translatedPages;

/// Create a copy of MangaChapter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaChapterCopyWith<_MangaChapter> get copyWith => __$MangaChapterCopyWithImpl<_MangaChapter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaChapterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaChapter&&(identical(other.id, id) || other.id == id)&&(identical(other.mangaId, mangaId) || other.mangaId == mangaId)&&(identical(other.chapterNumber, chapterNumber) || other.chapterNumber == chapterNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.pageCount, pageCount) || other.pageCount == pageCount)&&(identical(other.scanlationGroup, scanlationGroup) || other.scanlationGroup == scanlationGroup)&&(identical(other.publishAt, publishAt) || other.publishAt == publishAt)&&(identical(other.isDownloaded, isDownloaded) || other.isDownloaded == isDownloaded)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.ocrStatus, ocrStatus) || other.ocrStatus == ocrStatus)&&(identical(other.translatedPages, translatedPages) || other.translatedPages == translatedPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,mangaId,chapterNumber,title,pageCount,scanlationGroup,publishAt,isDownloaded,localPath,ocrStatus,translatedPages);

@override
String toString() {
  return 'MangaChapter(id: $id, mangaId: $mangaId, chapterNumber: $chapterNumber, title: $title, pageCount: $pageCount, scanlationGroup: $scanlationGroup, publishAt: $publishAt, isDownloaded: $isDownloaded, localPath: $localPath, ocrStatus: $ocrStatus, translatedPages: $translatedPages)';
}


}

/// @nodoc
abstract mixin class _$MangaChapterCopyWith<$Res> implements $MangaChapterCopyWith<$Res> {
  factory _$MangaChapterCopyWith(_MangaChapter value, $Res Function(_MangaChapter) _then) = __$MangaChapterCopyWithImpl;
@override @useResult
$Res call({
 String id, String mangaId, String chapterNumber, String? title, int pageCount, String? scanlationGroup, DateTime? publishAt, bool isDownloaded, String? localPath, String ocrStatus, int translatedPages
});




}
/// @nodoc
class __$MangaChapterCopyWithImpl<$Res>
    implements _$MangaChapterCopyWith<$Res> {
  __$MangaChapterCopyWithImpl(this._self, this._then);

  final _MangaChapter _self;
  final $Res Function(_MangaChapter) _then;

/// Create a copy of MangaChapter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? mangaId = null,Object? chapterNumber = null,Object? title = freezed,Object? pageCount = null,Object? scanlationGroup = freezed,Object? publishAt = freezed,Object? isDownloaded = null,Object? localPath = freezed,Object? ocrStatus = null,Object? translatedPages = null,}) {
  return _then(_MangaChapter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,mangaId: null == mangaId ? _self.mangaId : mangaId // ignore: cast_nullable_to_non_nullable
as String,chapterNumber: null == chapterNumber ? _self.chapterNumber : chapterNumber // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,pageCount: null == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int,scanlationGroup: freezed == scanlationGroup ? _self.scanlationGroup : scanlationGroup // ignore: cast_nullable_to_non_nullable
as String?,publishAt: freezed == publishAt ? _self.publishAt : publishAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isDownloaded: null == isDownloaded ? _self.isDownloaded : isDownloaded // ignore: cast_nullable_to_non_nullable
as bool,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,ocrStatus: null == ocrStatus ? _self.ocrStatus : ocrStatus // ignore: cast_nullable_to_non_nullable
as String,translatedPages: null == translatedPages ? _self.translatedPages : translatedPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
