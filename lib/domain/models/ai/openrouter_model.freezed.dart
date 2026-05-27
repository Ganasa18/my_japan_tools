// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'openrouter_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenRouterModel {

 String get id;// "anthropic/claude-3-haiku"
 String? get name;@JsonKey(name: 'canonical_slug') String? get canonicalSlug;
/// Create a copy of OpenRouterModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenRouterModelCopyWith<OpenRouterModel> get copyWith => _$OpenRouterModelCopyWithImpl<OpenRouterModel>(this as OpenRouterModel, _$identity);

  /// Serializes this OpenRouterModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenRouterModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.canonicalSlug, canonicalSlug) || other.canonicalSlug == canonicalSlug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,canonicalSlug);

@override
String toString() {
  return 'OpenRouterModel(id: $id, name: $name, canonicalSlug: $canonicalSlug)';
}


}

/// @nodoc
abstract mixin class $OpenRouterModelCopyWith<$Res>  {
  factory $OpenRouterModelCopyWith(OpenRouterModel value, $Res Function(OpenRouterModel) _then) = _$OpenRouterModelCopyWithImpl;
@useResult
$Res call({
 String id, String? name,@JsonKey(name: 'canonical_slug') String? canonicalSlug
});




}
/// @nodoc
class _$OpenRouterModelCopyWithImpl<$Res>
    implements $OpenRouterModelCopyWith<$Res> {
  _$OpenRouterModelCopyWithImpl(this._self, this._then);

  final OpenRouterModel _self;
  final $Res Function(OpenRouterModel) _then;

/// Create a copy of OpenRouterModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? canonicalSlug = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,canonicalSlug: freezed == canonicalSlug ? _self.canonicalSlug : canonicalSlug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenRouterModel].
extension OpenRouterModelPatterns on OpenRouterModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenRouterModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenRouterModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenRouterModel value)  $default,){
final _that = this;
switch (_that) {
case _OpenRouterModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenRouterModel value)?  $default,){
final _that = this;
switch (_that) {
case _OpenRouterModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? name, @JsonKey(name: 'canonical_slug')  String? canonicalSlug)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenRouterModel() when $default != null:
return $default(_that.id,_that.name,_that.canonicalSlug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? name, @JsonKey(name: 'canonical_slug')  String? canonicalSlug)  $default,) {final _that = this;
switch (_that) {
case _OpenRouterModel():
return $default(_that.id,_that.name,_that.canonicalSlug);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? name, @JsonKey(name: 'canonical_slug')  String? canonicalSlug)?  $default,) {final _that = this;
switch (_that) {
case _OpenRouterModel() when $default != null:
return $default(_that.id,_that.name,_that.canonicalSlug);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenRouterModel implements OpenRouterModel {
  const _OpenRouterModel({required this.id, this.name, @JsonKey(name: 'canonical_slug') this.canonicalSlug});
  factory _OpenRouterModel.fromJson(Map<String, dynamic> json) => _$OpenRouterModelFromJson(json);

@override final  String id;
// "anthropic/claude-3-haiku"
@override final  String? name;
@override@JsonKey(name: 'canonical_slug') final  String? canonicalSlug;

/// Create a copy of OpenRouterModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenRouterModelCopyWith<_OpenRouterModel> get copyWith => __$OpenRouterModelCopyWithImpl<_OpenRouterModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenRouterModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenRouterModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.canonicalSlug, canonicalSlug) || other.canonicalSlug == canonicalSlug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,canonicalSlug);

@override
String toString() {
  return 'OpenRouterModel(id: $id, name: $name, canonicalSlug: $canonicalSlug)';
}


}

/// @nodoc
abstract mixin class _$OpenRouterModelCopyWith<$Res> implements $OpenRouterModelCopyWith<$Res> {
  factory _$OpenRouterModelCopyWith(_OpenRouterModel value, $Res Function(_OpenRouterModel) _then) = __$OpenRouterModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String? name,@JsonKey(name: 'canonical_slug') String? canonicalSlug
});




}
/// @nodoc
class __$OpenRouterModelCopyWithImpl<$Res>
    implements _$OpenRouterModelCopyWith<$Res> {
  __$OpenRouterModelCopyWithImpl(this._self, this._then);

  final _OpenRouterModel _self;
  final $Res Function(_OpenRouterModel) _then;

/// Create a copy of OpenRouterModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? canonicalSlug = freezed,}) {
  return _then(_OpenRouterModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,canonicalSlug: freezed == canonicalSlug ? _self.canonicalSlug : canonicalSlug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
