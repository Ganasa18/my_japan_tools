// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_generator_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuizGeneratorState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizGeneratorState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizGeneratorState()';
}


}

/// @nodoc
class $QuizGeneratorStateCopyWith<$Res>  {
$QuizGeneratorStateCopyWith(QuizGeneratorState _, $Res Function(QuizGeneratorState) __);
}


/// Adds pattern-matching-related methods to [QuizGeneratorState].
extension QuizGeneratorStatePatterns on QuizGeneratorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QuizGeneratorIdle value)?  idle,TResult Function( QuizGeneratorGenerating value)?  generating,TResult Function( QuizGeneratorSuccess value)?  success,TResult Function( QuizGeneratorFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QuizGeneratorIdle() when idle != null:
return idle(_that);case QuizGeneratorGenerating() when generating != null:
return generating(_that);case QuizGeneratorSuccess() when success != null:
return success(_that);case QuizGeneratorFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QuizGeneratorIdle value)  idle,required TResult Function( QuizGeneratorGenerating value)  generating,required TResult Function( QuizGeneratorSuccess value)  success,required TResult Function( QuizGeneratorFailure value)  failure,}){
final _that = this;
switch (_that) {
case QuizGeneratorIdle():
return idle(_that);case QuizGeneratorGenerating():
return generating(_that);case QuizGeneratorSuccess():
return success(_that);case QuizGeneratorFailure():
return failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QuizGeneratorIdle value)?  idle,TResult? Function( QuizGeneratorGenerating value)?  generating,TResult? Function( QuizGeneratorSuccess value)?  success,TResult? Function( QuizGeneratorFailure value)?  failure,}){
final _that = this;
switch (_that) {
case QuizGeneratorIdle() when idle != null:
return idle(_that);case QuizGeneratorGenerating() when generating != null:
return generating(_that);case QuizGeneratorSuccess() when success != null:
return success(_that);case QuizGeneratorFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  generating,TResult Function( List<QuizModel> questions,  String level)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QuizGeneratorIdle() when idle != null:
return idle();case QuizGeneratorGenerating() when generating != null:
return generating();case QuizGeneratorSuccess() when success != null:
return success(_that.questions,_that.level);case QuizGeneratorFailure() when failure != null:
return failure(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  generating,required TResult Function( List<QuizModel> questions,  String level)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case QuizGeneratorIdle():
return idle();case QuizGeneratorGenerating():
return generating();case QuizGeneratorSuccess():
return success(_that.questions,_that.level);case QuizGeneratorFailure():
return failure(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  generating,TResult? Function( List<QuizModel> questions,  String level)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case QuizGeneratorIdle() when idle != null:
return idle();case QuizGeneratorGenerating() when generating != null:
return generating();case QuizGeneratorSuccess() when success != null:
return success(_that.questions,_that.level);case QuizGeneratorFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class QuizGeneratorIdle implements QuizGeneratorState {
  const QuizGeneratorIdle();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizGeneratorIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizGeneratorState.idle()';
}


}




/// @nodoc


class QuizGeneratorGenerating implements QuizGeneratorState {
  const QuizGeneratorGenerating();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizGeneratorGenerating);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizGeneratorState.generating()';
}


}




/// @nodoc


class QuizGeneratorSuccess implements QuizGeneratorState {
  const QuizGeneratorSuccess({required final  List<QuizModel> questions, required this.level}): _questions = questions;
  

 final  List<QuizModel> _questions;
 List<QuizModel> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}

 final  String level;

/// Create a copy of QuizGeneratorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizGeneratorSuccessCopyWith<QuizGeneratorSuccess> get copyWith => _$QuizGeneratorSuccessCopyWithImpl<QuizGeneratorSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizGeneratorSuccess&&const DeepCollectionEquality().equals(other._questions, _questions)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_questions),level);

@override
String toString() {
  return 'QuizGeneratorState.success(questions: $questions, level: $level)';
}


}

/// @nodoc
abstract mixin class $QuizGeneratorSuccessCopyWith<$Res> implements $QuizGeneratorStateCopyWith<$Res> {
  factory $QuizGeneratorSuccessCopyWith(QuizGeneratorSuccess value, $Res Function(QuizGeneratorSuccess) _then) = _$QuizGeneratorSuccessCopyWithImpl;
@useResult
$Res call({
 List<QuizModel> questions, String level
});




}
/// @nodoc
class _$QuizGeneratorSuccessCopyWithImpl<$Res>
    implements $QuizGeneratorSuccessCopyWith<$Res> {
  _$QuizGeneratorSuccessCopyWithImpl(this._self, this._then);

  final QuizGeneratorSuccess _self;
  final $Res Function(QuizGeneratorSuccess) _then;

/// Create a copy of QuizGeneratorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? questions = null,Object? level = null,}) {
  return _then(QuizGeneratorSuccess(
questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuizModel>,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class QuizGeneratorFailure implements QuizGeneratorState {
  const QuizGeneratorFailure({required this.message});
  

 final  String message;

/// Create a copy of QuizGeneratorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizGeneratorFailureCopyWith<QuizGeneratorFailure> get copyWith => _$QuizGeneratorFailureCopyWithImpl<QuizGeneratorFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizGeneratorFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'QuizGeneratorState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $QuizGeneratorFailureCopyWith<$Res> implements $QuizGeneratorStateCopyWith<$Res> {
  factory $QuizGeneratorFailureCopyWith(QuizGeneratorFailure value, $Res Function(QuizGeneratorFailure) _then) = _$QuizGeneratorFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$QuizGeneratorFailureCopyWithImpl<$Res>
    implements $QuizGeneratorFailureCopyWith<$Res> {
  _$QuizGeneratorFailureCopyWithImpl(this._self, this._then);

  final QuizGeneratorFailure _self;
  final $Res Function(QuizGeneratorFailure) _then;

/// Create a copy of QuizGeneratorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(QuizGeneratorFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
