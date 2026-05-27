// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manga_series.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MangaSeries {

 String get id; String get title; String? get altTitle; String? get description; String? get coverUrl; List<String> get tags; List<String> get availableLanguages; String get originalLanguage; String? get status; DateTime? get lastUpdated; bool get isFavorite;
/// Create a copy of MangaSeries
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaSeriesCopyWith<MangaSeries> get copyWith => _$MangaSeriesCopyWithImpl<MangaSeries>(this as MangaSeries, _$identity);

  /// Serializes this MangaSeries to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaSeries&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.altTitle, altTitle) || other.altTitle == altTitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.availableLanguages, availableLanguages)&&(identical(other.originalLanguage, originalLanguage) || other.originalLanguage == originalLanguage)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,altTitle,description,coverUrl,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(availableLanguages),originalLanguage,status,lastUpdated,isFavorite);

@override
String toString() {
  return 'MangaSeries(id: $id, title: $title, altTitle: $altTitle, description: $description, coverUrl: $coverUrl, tags: $tags, availableLanguages: $availableLanguages, originalLanguage: $originalLanguage, status: $status, lastUpdated: $lastUpdated, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class $MangaSeriesCopyWith<$Res>  {
  factory $MangaSeriesCopyWith(MangaSeries value, $Res Function(MangaSeries) _then) = _$MangaSeriesCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? altTitle, String? description, String? coverUrl, List<String> tags, List<String> availableLanguages, String originalLanguage, String? status, DateTime? lastUpdated, bool isFavorite
});




}
/// @nodoc
class _$MangaSeriesCopyWithImpl<$Res>
    implements $MangaSeriesCopyWith<$Res> {
  _$MangaSeriesCopyWithImpl(this._self, this._then);

  final MangaSeries _self;
  final $Res Function(MangaSeries) _then;

/// Create a copy of MangaSeries
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? altTitle = freezed,Object? description = freezed,Object? coverUrl = freezed,Object? tags = null,Object? availableLanguages = null,Object? originalLanguage = null,Object? status = freezed,Object? lastUpdated = freezed,Object? isFavorite = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,altTitle: freezed == altTitle ? _self.altTitle : altTitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,availableLanguages: null == availableLanguages ? _self.availableLanguages : availableLanguages // ignore: cast_nullable_to_non_nullable
as List<String>,originalLanguage: null == originalLanguage ? _self.originalLanguage : originalLanguage // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MangaSeries].
extension MangaSeriesPatterns on MangaSeries {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MangaSeries value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MangaSeries() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MangaSeries value)  $default,){
final _that = this;
switch (_that) {
case _MangaSeries():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MangaSeries value)?  $default,){
final _that = this;
switch (_that) {
case _MangaSeries() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? altTitle,  String? description,  String? coverUrl,  List<String> tags,  List<String> availableLanguages,  String originalLanguage,  String? status,  DateTime? lastUpdated,  bool isFavorite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MangaSeries() when $default != null:
return $default(_that.id,_that.title,_that.altTitle,_that.description,_that.coverUrl,_that.tags,_that.availableLanguages,_that.originalLanguage,_that.status,_that.lastUpdated,_that.isFavorite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? altTitle,  String? description,  String? coverUrl,  List<String> tags,  List<String> availableLanguages,  String originalLanguage,  String? status,  DateTime? lastUpdated,  bool isFavorite)  $default,) {final _that = this;
switch (_that) {
case _MangaSeries():
return $default(_that.id,_that.title,_that.altTitle,_that.description,_that.coverUrl,_that.tags,_that.availableLanguages,_that.originalLanguage,_that.status,_that.lastUpdated,_that.isFavorite);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? altTitle,  String? description,  String? coverUrl,  List<String> tags,  List<String> availableLanguages,  String originalLanguage,  String? status,  DateTime? lastUpdated,  bool isFavorite)?  $default,) {final _that = this;
switch (_that) {
case _MangaSeries() when $default != null:
return $default(_that.id,_that.title,_that.altTitle,_that.description,_that.coverUrl,_that.tags,_that.availableLanguages,_that.originalLanguage,_that.status,_that.lastUpdated,_that.isFavorite);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MangaSeries implements MangaSeries {
  const _MangaSeries({required this.id, required this.title, this.altTitle, this.description, this.coverUrl, final  List<String> tags = const [], final  List<String> availableLanguages = const [], this.originalLanguage = 'ja', this.status, this.lastUpdated, this.isFavorite = false}): _tags = tags,_availableLanguages = availableLanguages;
  factory _MangaSeries.fromJson(Map<String, dynamic> json) => _$MangaSeriesFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? altTitle;
@override final  String? description;
@override final  String? coverUrl;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<String> _availableLanguages;
@override@JsonKey() List<String> get availableLanguages {
  if (_availableLanguages is EqualUnmodifiableListView) return _availableLanguages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableLanguages);
}

@override@JsonKey() final  String originalLanguage;
@override final  String? status;
@override final  DateTime? lastUpdated;
@override@JsonKey() final  bool isFavorite;

/// Create a copy of MangaSeries
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaSeriesCopyWith<_MangaSeries> get copyWith => __$MangaSeriesCopyWithImpl<_MangaSeries>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaSeriesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaSeries&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.altTitle, altTitle) || other.altTitle == altTitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._availableLanguages, _availableLanguages)&&(identical(other.originalLanguage, originalLanguage) || other.originalLanguage == originalLanguage)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,altTitle,description,coverUrl,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_availableLanguages),originalLanguage,status,lastUpdated,isFavorite);

@override
String toString() {
  return 'MangaSeries(id: $id, title: $title, altTitle: $altTitle, description: $description, coverUrl: $coverUrl, tags: $tags, availableLanguages: $availableLanguages, originalLanguage: $originalLanguage, status: $status, lastUpdated: $lastUpdated, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class _$MangaSeriesCopyWith<$Res> implements $MangaSeriesCopyWith<$Res> {
  factory _$MangaSeriesCopyWith(_MangaSeries value, $Res Function(_MangaSeries) _then) = __$MangaSeriesCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? altTitle, String? description, String? coverUrl, List<String> tags, List<String> availableLanguages, String originalLanguage, String? status, DateTime? lastUpdated, bool isFavorite
});




}
/// @nodoc
class __$MangaSeriesCopyWithImpl<$Res>
    implements _$MangaSeriesCopyWith<$Res> {
  __$MangaSeriesCopyWithImpl(this._self, this._then);

  final _MangaSeries _self;
  final $Res Function(_MangaSeries) _then;

/// Create a copy of MangaSeries
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? altTitle = freezed,Object? description = freezed,Object? coverUrl = freezed,Object? tags = null,Object? availableLanguages = null,Object? originalLanguage = null,Object? status = freezed,Object? lastUpdated = freezed,Object? isFavorite = null,}) {
  return _then(_MangaSeries(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,altTitle: freezed == altTitle ? _self.altTitle : altTitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,availableLanguages: null == availableLanguages ? _self._availableLanguages : availableLanguages // ignore: cast_nullable_to_non_nullable
as List<String>,originalLanguage: null == originalLanguage ? _self.originalLanguage : originalLanguage // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
