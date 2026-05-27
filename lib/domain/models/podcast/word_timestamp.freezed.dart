// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'word_timestamp.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WordTimestamp {

 String get word; double get startTime; double get endTime; String? get reading; String? get meaning; String? get jlptLevel;
/// Create a copy of WordTimestamp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordTimestampCopyWith<WordTimestamp> get copyWith => _$WordTimestampCopyWithImpl<WordTimestamp>(this as WordTimestamp, _$identity);

  /// Serializes this WordTimestamp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WordTimestamp&&(identical(other.word, word) || other.word == word)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.reading, reading) || other.reading == reading)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,word,startTime,endTime,reading,meaning,jlptLevel);

@override
String toString() {
  return 'WordTimestamp(word: $word, startTime: $startTime, endTime: $endTime, reading: $reading, meaning: $meaning, jlptLevel: $jlptLevel)';
}


}

/// @nodoc
abstract mixin class $WordTimestampCopyWith<$Res>  {
  factory $WordTimestampCopyWith(WordTimestamp value, $Res Function(WordTimestamp) _then) = _$WordTimestampCopyWithImpl;
@useResult
$Res call({
 String word, double startTime, double endTime, String? reading, String? meaning, String? jlptLevel
});




}
/// @nodoc
class _$WordTimestampCopyWithImpl<$Res>
    implements $WordTimestampCopyWith<$Res> {
  _$WordTimestampCopyWithImpl(this._self, this._then);

  final WordTimestamp _self;
  final $Res Function(WordTimestamp) _then;

/// Create a copy of WordTimestamp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? word = null,Object? startTime = null,Object? endTime = null,Object? reading = freezed,Object? meaning = freezed,Object? jlptLevel = freezed,}) {
  return _then(_self.copyWith(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as double,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as double,reading: freezed == reading ? _self.reading : reading // ignore: cast_nullable_to_non_nullable
as String?,meaning: freezed == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String?,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WordTimestamp].
extension WordTimestampPatterns on WordTimestamp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WordTimestamp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordTimestamp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WordTimestamp value)  $default,){
final _that = this;
switch (_that) {
case _WordTimestamp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WordTimestamp value)?  $default,){
final _that = this;
switch (_that) {
case _WordTimestamp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String word,  double startTime,  double endTime,  String? reading,  String? meaning,  String? jlptLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordTimestamp() when $default != null:
return $default(_that.word,_that.startTime,_that.endTime,_that.reading,_that.meaning,_that.jlptLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String word,  double startTime,  double endTime,  String? reading,  String? meaning,  String? jlptLevel)  $default,) {final _that = this;
switch (_that) {
case _WordTimestamp():
return $default(_that.word,_that.startTime,_that.endTime,_that.reading,_that.meaning,_that.jlptLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String word,  double startTime,  double endTime,  String? reading,  String? meaning,  String? jlptLevel)?  $default,) {final _that = this;
switch (_that) {
case _WordTimestamp() when $default != null:
return $default(_that.word,_that.startTime,_that.endTime,_that.reading,_that.meaning,_that.jlptLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WordTimestamp implements WordTimestamp {
  const _WordTimestamp({required this.word, required this.startTime, required this.endTime, this.reading, this.meaning, this.jlptLevel});
  factory _WordTimestamp.fromJson(Map<String, dynamic> json) => _$WordTimestampFromJson(json);

@override final  String word;
@override final  double startTime;
@override final  double endTime;
@override final  String? reading;
@override final  String? meaning;
@override final  String? jlptLevel;

/// Create a copy of WordTimestamp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordTimestampCopyWith<_WordTimestamp> get copyWith => __$WordTimestampCopyWithImpl<_WordTimestamp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WordTimestampToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordTimestamp&&(identical(other.word, word) || other.word == word)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.reading, reading) || other.reading == reading)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,word,startTime,endTime,reading,meaning,jlptLevel);

@override
String toString() {
  return 'WordTimestamp(word: $word, startTime: $startTime, endTime: $endTime, reading: $reading, meaning: $meaning, jlptLevel: $jlptLevel)';
}


}

/// @nodoc
abstract mixin class _$WordTimestampCopyWith<$Res> implements $WordTimestampCopyWith<$Res> {
  factory _$WordTimestampCopyWith(_WordTimestamp value, $Res Function(_WordTimestamp) _then) = __$WordTimestampCopyWithImpl;
@override @useResult
$Res call({
 String word, double startTime, double endTime, String? reading, String? meaning, String? jlptLevel
});




}
/// @nodoc
class __$WordTimestampCopyWithImpl<$Res>
    implements _$WordTimestampCopyWith<$Res> {
  __$WordTimestampCopyWithImpl(this._self, this._then);

  final _WordTimestamp _self;
  final $Res Function(_WordTimestamp) _then;

/// Create a copy of WordTimestamp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? word = null,Object? startTime = null,Object? endTime = null,Object? reading = freezed,Object? meaning = freezed,Object? jlptLevel = freezed,}) {
  return _then(_WordTimestamp(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as double,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as double,reading: freezed == reading ? _self.reading : reading // ignore: cast_nullable_to_non_nullable
as String?,meaning: freezed == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String?,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
