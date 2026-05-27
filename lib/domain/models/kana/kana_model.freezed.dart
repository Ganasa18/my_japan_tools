// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kana_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KanaModel {

 String get kana; String get romaji; String get group; String? get audioUrl;
/// Create a copy of KanaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KanaModelCopyWith<KanaModel> get copyWith => _$KanaModelCopyWithImpl<KanaModel>(this as KanaModel, _$identity);

  /// Serializes this KanaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KanaModel&&(identical(other.kana, kana) || other.kana == kana)&&(identical(other.romaji, romaji) || other.romaji == romaji)&&(identical(other.group, group) || other.group == group)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kana,romaji,group,audioUrl);

@override
String toString() {
  return 'KanaModel(kana: $kana, romaji: $romaji, group: $group, audioUrl: $audioUrl)';
}


}

/// @nodoc
abstract mixin class $KanaModelCopyWith<$Res>  {
  factory $KanaModelCopyWith(KanaModel value, $Res Function(KanaModel) _then) = _$KanaModelCopyWithImpl;
@useResult
$Res call({
 String kana, String romaji, String group, String? audioUrl
});




}
/// @nodoc
class _$KanaModelCopyWithImpl<$Res>
    implements $KanaModelCopyWith<$Res> {
  _$KanaModelCopyWithImpl(this._self, this._then);

  final KanaModel _self;
  final $Res Function(KanaModel) _then;

/// Create a copy of KanaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kana = null,Object? romaji = null,Object? group = null,Object? audioUrl = freezed,}) {
  return _then(_self.copyWith(
kana: null == kana ? _self.kana : kana // ignore: cast_nullable_to_non_nullable
as String,romaji: null == romaji ? _self.romaji : romaji // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [KanaModel].
extension KanaModelPatterns on KanaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KanaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KanaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KanaModel value)  $default,){
final _that = this;
switch (_that) {
case _KanaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KanaModel value)?  $default,){
final _that = this;
switch (_that) {
case _KanaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kana,  String romaji,  String group,  String? audioUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KanaModel() when $default != null:
return $default(_that.kana,_that.romaji,_that.group,_that.audioUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kana,  String romaji,  String group,  String? audioUrl)  $default,) {final _that = this;
switch (_that) {
case _KanaModel():
return $default(_that.kana,_that.romaji,_that.group,_that.audioUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kana,  String romaji,  String group,  String? audioUrl)?  $default,) {final _that = this;
switch (_that) {
case _KanaModel() when $default != null:
return $default(_that.kana,_that.romaji,_that.group,_that.audioUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KanaModel implements KanaModel {
  const _KanaModel({required this.kana, required this.romaji, required this.group, this.audioUrl});
  factory _KanaModel.fromJson(Map<String, dynamic> json) => _$KanaModelFromJson(json);

@override final  String kana;
@override final  String romaji;
@override final  String group;
@override final  String? audioUrl;

/// Create a copy of KanaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KanaModelCopyWith<_KanaModel> get copyWith => __$KanaModelCopyWithImpl<_KanaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KanaModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KanaModel&&(identical(other.kana, kana) || other.kana == kana)&&(identical(other.romaji, romaji) || other.romaji == romaji)&&(identical(other.group, group) || other.group == group)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kana,romaji,group,audioUrl);

@override
String toString() {
  return 'KanaModel(kana: $kana, romaji: $romaji, group: $group, audioUrl: $audioUrl)';
}


}

/// @nodoc
abstract mixin class _$KanaModelCopyWith<$Res> implements $KanaModelCopyWith<$Res> {
  factory _$KanaModelCopyWith(_KanaModel value, $Res Function(_KanaModel) _then) = __$KanaModelCopyWithImpl;
@override @useResult
$Res call({
 String kana, String romaji, String group, String? audioUrl
});




}
/// @nodoc
class __$KanaModelCopyWithImpl<$Res>
    implements _$KanaModelCopyWith<$Res> {
  __$KanaModelCopyWithImpl(this._self, this._then);

  final _KanaModel _self;
  final $Res Function(_KanaModel) _then;

/// Create a copy of KanaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kana = null,Object? romaji = null,Object? group = null,Object? audioUrl = freezed,}) {
  return _then(_KanaModel(
kana: null == kana ? _self.kana : kana // ignore: cast_nullable_to_non_nullable
as String,romaji: null == romaji ? _self.romaji : romaji // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
