// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanji_component_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KanjiComponent {

 String get character; String get role; String? get meaning; String? get position;@JsonKey(name: 'reading_hint') String? get readingHint;
/// Create a copy of KanjiComponent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KanjiComponentCopyWith<KanjiComponent> get copyWith => _$KanjiComponentCopyWithImpl<KanjiComponent>(this as KanjiComponent, _$identity);

  /// Serializes this KanjiComponent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KanjiComponent&&(identical(other.character, character) || other.character == character)&&(identical(other.role, role) || other.role == role)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.position, position) || other.position == position)&&(identical(other.readingHint, readingHint) || other.readingHint == readingHint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,character,role,meaning,position,readingHint);

@override
String toString() {
  return 'KanjiComponent(character: $character, role: $role, meaning: $meaning, position: $position, readingHint: $readingHint)';
}


}

/// @nodoc
abstract mixin class $KanjiComponentCopyWith<$Res>  {
  factory $KanjiComponentCopyWith(KanjiComponent value, $Res Function(KanjiComponent) _then) = _$KanjiComponentCopyWithImpl;
@useResult
$Res call({
 String character, String role, String? meaning, String? position,@JsonKey(name: 'reading_hint') String? readingHint
});




}
/// @nodoc
class _$KanjiComponentCopyWithImpl<$Res>
    implements $KanjiComponentCopyWith<$Res> {
  _$KanjiComponentCopyWithImpl(this._self, this._then);

  final KanjiComponent _self;
  final $Res Function(KanjiComponent) _then;

/// Create a copy of KanjiComponent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? character = null,Object? role = null,Object? meaning = freezed,Object? position = freezed,Object? readingHint = freezed,}) {
  return _then(_self.copyWith(
character: null == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,meaning: freezed == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,readingHint: freezed == readingHint ? _self.readingHint : readingHint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [KanjiComponent].
extension KanjiComponentPatterns on KanjiComponent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KanjiComponent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KanjiComponent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KanjiComponent value)  $default,){
final _that = this;
switch (_that) {
case _KanjiComponent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KanjiComponent value)?  $default,){
final _that = this;
switch (_that) {
case _KanjiComponent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String character,  String role,  String? meaning,  String? position, @JsonKey(name: 'reading_hint')  String? readingHint)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KanjiComponent() when $default != null:
return $default(_that.character,_that.role,_that.meaning,_that.position,_that.readingHint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String character,  String role,  String? meaning,  String? position, @JsonKey(name: 'reading_hint')  String? readingHint)  $default,) {final _that = this;
switch (_that) {
case _KanjiComponent():
return $default(_that.character,_that.role,_that.meaning,_that.position,_that.readingHint);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String character,  String role,  String? meaning,  String? position, @JsonKey(name: 'reading_hint')  String? readingHint)?  $default,) {final _that = this;
switch (_that) {
case _KanjiComponent() when $default != null:
return $default(_that.character,_that.role,_that.meaning,_that.position,_that.readingHint);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KanjiComponent implements KanjiComponent {
  const _KanjiComponent({required this.character, required this.role, this.meaning, this.position, @JsonKey(name: 'reading_hint') this.readingHint});
  factory _KanjiComponent.fromJson(Map<String, dynamic> json) => _$KanjiComponentFromJson(json);

@override final  String character;
@override final  String role;
@override final  String? meaning;
@override final  String? position;
@override@JsonKey(name: 'reading_hint') final  String? readingHint;

/// Create a copy of KanjiComponent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KanjiComponentCopyWith<_KanjiComponent> get copyWith => __$KanjiComponentCopyWithImpl<_KanjiComponent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KanjiComponentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KanjiComponent&&(identical(other.character, character) || other.character == character)&&(identical(other.role, role) || other.role == role)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.position, position) || other.position == position)&&(identical(other.readingHint, readingHint) || other.readingHint == readingHint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,character,role,meaning,position,readingHint);

@override
String toString() {
  return 'KanjiComponent(character: $character, role: $role, meaning: $meaning, position: $position, readingHint: $readingHint)';
}


}

/// @nodoc
abstract mixin class _$KanjiComponentCopyWith<$Res> implements $KanjiComponentCopyWith<$Res> {
  factory _$KanjiComponentCopyWith(_KanjiComponent value, $Res Function(_KanjiComponent) _then) = __$KanjiComponentCopyWithImpl;
@override @useResult
$Res call({
 String character, String role, String? meaning, String? position,@JsonKey(name: 'reading_hint') String? readingHint
});




}
/// @nodoc
class __$KanjiComponentCopyWithImpl<$Res>
    implements _$KanjiComponentCopyWith<$Res> {
  __$KanjiComponentCopyWithImpl(this._self, this._then);

  final _KanjiComponent _self;
  final $Res Function(_KanjiComponent) _then;

/// Create a copy of KanjiComponent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? character = null,Object? role = null,Object? meaning = freezed,Object? position = freezed,Object? readingHint = freezed,}) {
  return _then(_KanjiComponent(
character: null == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,meaning: freezed == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,readingHint: freezed == readingHint ? _self.readingHint : readingHint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
