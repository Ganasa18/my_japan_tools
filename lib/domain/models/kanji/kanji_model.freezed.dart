// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanji_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KanjiModel {

 String get kanji; String get reading; String get meaning; String get level; int get strokeCount; List<String>? get exampleWords; String? get svgPath;
/// Create a copy of KanjiModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KanjiModelCopyWith<KanjiModel> get copyWith => _$KanjiModelCopyWithImpl<KanjiModel>(this as KanjiModel, _$identity);

  /// Serializes this KanjiModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KanjiModel&&(identical(other.kanji, kanji) || other.kanji == kanji)&&(identical(other.reading, reading) || other.reading == reading)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.level, level) || other.level == level)&&(identical(other.strokeCount, strokeCount) || other.strokeCount == strokeCount)&&const DeepCollectionEquality().equals(other.exampleWords, exampleWords)&&(identical(other.svgPath, svgPath) || other.svgPath == svgPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kanji,reading,meaning,level,strokeCount,const DeepCollectionEquality().hash(exampleWords),svgPath);

@override
String toString() {
  return 'KanjiModel(kanji: $kanji, reading: $reading, meaning: $meaning, level: $level, strokeCount: $strokeCount, exampleWords: $exampleWords, svgPath: $svgPath)';
}


}

/// @nodoc
abstract mixin class $KanjiModelCopyWith<$Res>  {
  factory $KanjiModelCopyWith(KanjiModel value, $Res Function(KanjiModel) _then) = _$KanjiModelCopyWithImpl;
@useResult
$Res call({
 String kanji, String reading, String meaning, String level, int strokeCount, List<String>? exampleWords, String? svgPath
});




}
/// @nodoc
class _$KanjiModelCopyWithImpl<$Res>
    implements $KanjiModelCopyWith<$Res> {
  _$KanjiModelCopyWithImpl(this._self, this._then);

  final KanjiModel _self;
  final $Res Function(KanjiModel) _then;

/// Create a copy of KanjiModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kanji = null,Object? reading = null,Object? meaning = null,Object? level = null,Object? strokeCount = null,Object? exampleWords = freezed,Object? svgPath = freezed,}) {
  return _then(_self.copyWith(
kanji: null == kanji ? _self.kanji : kanji // ignore: cast_nullable_to_non_nullable
as String,reading: null == reading ? _self.reading : reading // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,strokeCount: null == strokeCount ? _self.strokeCount : strokeCount // ignore: cast_nullable_to_non_nullable
as int,exampleWords: freezed == exampleWords ? _self.exampleWords : exampleWords // ignore: cast_nullable_to_non_nullable
as List<String>?,svgPath: freezed == svgPath ? _self.svgPath : svgPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [KanjiModel].
extension KanjiModelPatterns on KanjiModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KanjiModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KanjiModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KanjiModel value)  $default,){
final _that = this;
switch (_that) {
case _KanjiModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KanjiModel value)?  $default,){
final _that = this;
switch (_that) {
case _KanjiModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kanji,  String reading,  String meaning,  String level,  int strokeCount,  List<String>? exampleWords,  String? svgPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KanjiModel() when $default != null:
return $default(_that.kanji,_that.reading,_that.meaning,_that.level,_that.strokeCount,_that.exampleWords,_that.svgPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kanji,  String reading,  String meaning,  String level,  int strokeCount,  List<String>? exampleWords,  String? svgPath)  $default,) {final _that = this;
switch (_that) {
case _KanjiModel():
return $default(_that.kanji,_that.reading,_that.meaning,_that.level,_that.strokeCount,_that.exampleWords,_that.svgPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kanji,  String reading,  String meaning,  String level,  int strokeCount,  List<String>? exampleWords,  String? svgPath)?  $default,) {final _that = this;
switch (_that) {
case _KanjiModel() when $default != null:
return $default(_that.kanji,_that.reading,_that.meaning,_that.level,_that.strokeCount,_that.exampleWords,_that.svgPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KanjiModel implements KanjiModel {
  const _KanjiModel({required this.kanji, required this.reading, required this.meaning, required this.level, required this.strokeCount, final  List<String>? exampleWords, this.svgPath}): _exampleWords = exampleWords;
  factory _KanjiModel.fromJson(Map<String, dynamic> json) => _$KanjiModelFromJson(json);

@override final  String kanji;
@override final  String reading;
@override final  String meaning;
@override final  String level;
@override final  int strokeCount;
 final  List<String>? _exampleWords;
@override List<String>? get exampleWords {
  final value = _exampleWords;
  if (value == null) return null;
  if (_exampleWords is EqualUnmodifiableListView) return _exampleWords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? svgPath;

/// Create a copy of KanjiModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KanjiModelCopyWith<_KanjiModel> get copyWith => __$KanjiModelCopyWithImpl<_KanjiModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KanjiModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KanjiModel&&(identical(other.kanji, kanji) || other.kanji == kanji)&&(identical(other.reading, reading) || other.reading == reading)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.level, level) || other.level == level)&&(identical(other.strokeCount, strokeCount) || other.strokeCount == strokeCount)&&const DeepCollectionEquality().equals(other._exampleWords, _exampleWords)&&(identical(other.svgPath, svgPath) || other.svgPath == svgPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kanji,reading,meaning,level,strokeCount,const DeepCollectionEquality().hash(_exampleWords),svgPath);

@override
String toString() {
  return 'KanjiModel(kanji: $kanji, reading: $reading, meaning: $meaning, level: $level, strokeCount: $strokeCount, exampleWords: $exampleWords, svgPath: $svgPath)';
}


}

/// @nodoc
abstract mixin class _$KanjiModelCopyWith<$Res> implements $KanjiModelCopyWith<$Res> {
  factory _$KanjiModelCopyWith(_KanjiModel value, $Res Function(_KanjiModel) _then) = __$KanjiModelCopyWithImpl;
@override @useResult
$Res call({
 String kanji, String reading, String meaning, String level, int strokeCount, List<String>? exampleWords, String? svgPath
});




}
/// @nodoc
class __$KanjiModelCopyWithImpl<$Res>
    implements _$KanjiModelCopyWith<$Res> {
  __$KanjiModelCopyWithImpl(this._self, this._then);

  final _KanjiModel _self;
  final $Res Function(_KanjiModel) _then;

/// Create a copy of KanjiModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kanji = null,Object? reading = null,Object? meaning = null,Object? level = null,Object? strokeCount = null,Object? exampleWords = freezed,Object? svgPath = freezed,}) {
  return _then(_KanjiModel(
kanji: null == kanji ? _self.kanji : kanji // ignore: cast_nullable_to_non_nullable
as String,reading: null == reading ? _self.reading : reading // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,strokeCount: null == strokeCount ? _self.strokeCount : strokeCount // ignore: cast_nullable_to_non_nullable
as int,exampleWords: freezed == exampleWords ? _self._exampleWords : exampleWords // ignore: cast_nullable_to_non_nullable
as List<String>?,svgPath: freezed == svgPath ? _self.svgPath : svgPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
