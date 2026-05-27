// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'radical_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Radical {

 String get character; String get name;@JsonKey(name: 'name_id') String? get nameId;@JsonKey(name: 'radical_number') int get radicalNumber;@JsonKey(name: 'stroke_count') int get strokeCount; String? get position;
/// Create a copy of Radical
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RadicalCopyWith<Radical> get copyWith => _$RadicalCopyWithImpl<Radical>(this as Radical, _$identity);

  /// Serializes this Radical to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Radical&&(identical(other.character, character) || other.character == character)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameId, nameId) || other.nameId == nameId)&&(identical(other.radicalNumber, radicalNumber) || other.radicalNumber == radicalNumber)&&(identical(other.strokeCount, strokeCount) || other.strokeCount == strokeCount)&&(identical(other.position, position) || other.position == position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,character,name,nameId,radicalNumber,strokeCount,position);

@override
String toString() {
  return 'Radical(character: $character, name: $name, nameId: $nameId, radicalNumber: $radicalNumber, strokeCount: $strokeCount, position: $position)';
}


}

/// @nodoc
abstract mixin class $RadicalCopyWith<$Res>  {
  factory $RadicalCopyWith(Radical value, $Res Function(Radical) _then) = _$RadicalCopyWithImpl;
@useResult
$Res call({
 String character, String name,@JsonKey(name: 'name_id') String? nameId,@JsonKey(name: 'radical_number') int radicalNumber,@JsonKey(name: 'stroke_count') int strokeCount, String? position
});




}
/// @nodoc
class _$RadicalCopyWithImpl<$Res>
    implements $RadicalCopyWith<$Res> {
  _$RadicalCopyWithImpl(this._self, this._then);

  final Radical _self;
  final $Res Function(Radical) _then;

/// Create a copy of Radical
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? character = null,Object? name = null,Object? nameId = freezed,Object? radicalNumber = null,Object? strokeCount = null,Object? position = freezed,}) {
  return _then(_self.copyWith(
character: null == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nameId: freezed == nameId ? _self.nameId : nameId // ignore: cast_nullable_to_non_nullable
as String?,radicalNumber: null == radicalNumber ? _self.radicalNumber : radicalNumber // ignore: cast_nullable_to_non_nullable
as int,strokeCount: null == strokeCount ? _self.strokeCount : strokeCount // ignore: cast_nullable_to_non_nullable
as int,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Radical].
extension RadicalPatterns on Radical {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Radical value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Radical() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Radical value)  $default,){
final _that = this;
switch (_that) {
case _Radical():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Radical value)?  $default,){
final _that = this;
switch (_that) {
case _Radical() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String character,  String name, @JsonKey(name: 'name_id')  String? nameId, @JsonKey(name: 'radical_number')  int radicalNumber, @JsonKey(name: 'stroke_count')  int strokeCount,  String? position)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Radical() when $default != null:
return $default(_that.character,_that.name,_that.nameId,_that.radicalNumber,_that.strokeCount,_that.position);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String character,  String name, @JsonKey(name: 'name_id')  String? nameId, @JsonKey(name: 'radical_number')  int radicalNumber, @JsonKey(name: 'stroke_count')  int strokeCount,  String? position)  $default,) {final _that = this;
switch (_that) {
case _Radical():
return $default(_that.character,_that.name,_that.nameId,_that.radicalNumber,_that.strokeCount,_that.position);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String character,  String name, @JsonKey(name: 'name_id')  String? nameId, @JsonKey(name: 'radical_number')  int radicalNumber, @JsonKey(name: 'stroke_count')  int strokeCount,  String? position)?  $default,) {final _that = this;
switch (_that) {
case _Radical() when $default != null:
return $default(_that.character,_that.name,_that.nameId,_that.radicalNumber,_that.strokeCount,_that.position);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Radical implements Radical {
  const _Radical({required this.character, required this.name, @JsonKey(name: 'name_id') this.nameId, @JsonKey(name: 'radical_number') required this.radicalNumber, @JsonKey(name: 'stroke_count') required this.strokeCount, this.position});
  factory _Radical.fromJson(Map<String, dynamic> json) => _$RadicalFromJson(json);

@override final  String character;
@override final  String name;
@override@JsonKey(name: 'name_id') final  String? nameId;
@override@JsonKey(name: 'radical_number') final  int radicalNumber;
@override@JsonKey(name: 'stroke_count') final  int strokeCount;
@override final  String? position;

/// Create a copy of Radical
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RadicalCopyWith<_Radical> get copyWith => __$RadicalCopyWithImpl<_Radical>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RadicalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Radical&&(identical(other.character, character) || other.character == character)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameId, nameId) || other.nameId == nameId)&&(identical(other.radicalNumber, radicalNumber) || other.radicalNumber == radicalNumber)&&(identical(other.strokeCount, strokeCount) || other.strokeCount == strokeCount)&&(identical(other.position, position) || other.position == position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,character,name,nameId,radicalNumber,strokeCount,position);

@override
String toString() {
  return 'Radical(character: $character, name: $name, nameId: $nameId, radicalNumber: $radicalNumber, strokeCount: $strokeCount, position: $position)';
}


}

/// @nodoc
abstract mixin class _$RadicalCopyWith<$Res> implements $RadicalCopyWith<$Res> {
  factory _$RadicalCopyWith(_Radical value, $Res Function(_Radical) _then) = __$RadicalCopyWithImpl;
@override @useResult
$Res call({
 String character, String name,@JsonKey(name: 'name_id') String? nameId,@JsonKey(name: 'radical_number') int radicalNumber,@JsonKey(name: 'stroke_count') int strokeCount, String? position
});




}
/// @nodoc
class __$RadicalCopyWithImpl<$Res>
    implements _$RadicalCopyWith<$Res> {
  __$RadicalCopyWithImpl(this._self, this._then);

  final _Radical _self;
  final $Res Function(_Radical) _then;

/// Create a copy of Radical
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? character = null,Object? name = null,Object? nameId = freezed,Object? radicalNumber = null,Object? strokeCount = null,Object? position = freezed,}) {
  return _then(_Radical(
character: null == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nameId: freezed == nameId ? _self.nameId : nameId // ignore: cast_nullable_to_non_nullable
as String?,radicalNumber: null == radicalNumber ? _self.radicalNumber : radicalNumber // ignore: cast_nullable_to_non_nullable
as int,strokeCount: null == strokeCount ? _self.strokeCount : strokeCount // ignore: cast_nullable_to_non_nullable
as int,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
