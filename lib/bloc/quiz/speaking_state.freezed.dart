// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'speaking_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpeakingState {

 String get targetWord; String get targetKana; String get targetRomaji;
/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeakingStateCopyWith<SpeakingState> get copyWith => _$SpeakingStateCopyWithImpl<SpeakingState>(this as SpeakingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeakingState&&(identical(other.targetWord, targetWord) || other.targetWord == targetWord)&&(identical(other.targetKana, targetKana) || other.targetKana == targetKana)&&(identical(other.targetRomaji, targetRomaji) || other.targetRomaji == targetRomaji));
}


@override
int get hashCode => Object.hash(runtimeType,targetWord,targetKana,targetRomaji);

@override
String toString() {
  return 'SpeakingState(targetWord: $targetWord, targetKana: $targetKana, targetRomaji: $targetRomaji)';
}


}

/// @nodoc
abstract mixin class $SpeakingStateCopyWith<$Res>  {
  factory $SpeakingStateCopyWith(SpeakingState value, $Res Function(SpeakingState) _then) = _$SpeakingStateCopyWithImpl;
@useResult
$Res call({
 String targetWord, String targetKana, String targetRomaji
});




}
/// @nodoc
class _$SpeakingStateCopyWithImpl<$Res>
    implements $SpeakingStateCopyWith<$Res> {
  _$SpeakingStateCopyWithImpl(this._self, this._then);

  final SpeakingState _self;
  final $Res Function(SpeakingState) _then;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetWord = null,Object? targetKana = null,Object? targetRomaji = null,}) {
  return _then(_self.copyWith(
targetWord: null == targetWord ? _self.targetWord : targetWord // ignore: cast_nullable_to_non_nullable
as String,targetKana: null == targetKana ? _self.targetKana : targetKana // ignore: cast_nullable_to_non_nullable
as String,targetRomaji: null == targetRomaji ? _self.targetRomaji : targetRomaji // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeakingState].
extension SpeakingStatePatterns on SpeakingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Listening value)?  listening,TResult Function( Success value)?  success,TResult Function( Failed value)?  failed,TResult Function( Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Listening() when listening != null:
return listening(_that);case Success() when success != null:
return success(_that);case Failed() when failed != null:
return failed(_that);case Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Listening value)  listening,required TResult Function( Success value)  success,required TResult Function( Failed value)  failed,required TResult Function( Error value)  error,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Listening():
return listening(_that);case Success():
return success(_that);case Failed():
return failed(_that);case Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Listening value)?  listening,TResult? Function( Success value)?  success,TResult? Function( Failed value)?  failed,TResult? Function( Error value)?  error,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Listening() when listening != null:
return listening(_that);case Success() when success != null:
return success(_that);case Failed() when failed != null:
return failed(_that);case Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String targetWord,  String targetKana,  String targetRomaji)?  initial,TResult Function( String targetWord,  String targetKana,  String targetRomaji,  String currentRecognizedText)?  listening,TResult Function( String targetWord,  String targetKana,  String targetRomaji,  String recognizedText)?  success,TResult Function( String targetWord,  String targetKana,  String targetRomaji,  String recognizedText)?  failed,TResult Function( String targetWord,  String targetKana,  String targetRomaji,  String errorMessage)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.targetWord,_that.targetKana,_that.targetRomaji);case Listening() when listening != null:
return listening(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.currentRecognizedText);case Success() when success != null:
return success(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.recognizedText);case Failed() when failed != null:
return failed(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.recognizedText);case Error() when error != null:
return error(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String targetWord,  String targetKana,  String targetRomaji)  initial,required TResult Function( String targetWord,  String targetKana,  String targetRomaji,  String currentRecognizedText)  listening,required TResult Function( String targetWord,  String targetKana,  String targetRomaji,  String recognizedText)  success,required TResult Function( String targetWord,  String targetKana,  String targetRomaji,  String recognizedText)  failed,required TResult Function( String targetWord,  String targetKana,  String targetRomaji,  String errorMessage)  error,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.targetWord,_that.targetKana,_that.targetRomaji);case Listening():
return listening(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.currentRecognizedText);case Success():
return success(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.recognizedText);case Failed():
return failed(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.recognizedText);case Error():
return error(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String targetWord,  String targetKana,  String targetRomaji)?  initial,TResult? Function( String targetWord,  String targetKana,  String targetRomaji,  String currentRecognizedText)?  listening,TResult? Function( String targetWord,  String targetKana,  String targetRomaji,  String recognizedText)?  success,TResult? Function( String targetWord,  String targetKana,  String targetRomaji,  String recognizedText)?  failed,TResult? Function( String targetWord,  String targetKana,  String targetRomaji,  String errorMessage)?  error,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.targetWord,_that.targetKana,_that.targetRomaji);case Listening() when listening != null:
return listening(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.currentRecognizedText);case Success() when success != null:
return success(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.recognizedText);case Failed() when failed != null:
return failed(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.recognizedText);case Error() when error != null:
return error(_that.targetWord,_that.targetKana,_that.targetRomaji,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class Initial extends SpeakingState {
  const Initial({required this.targetWord, required this.targetKana, required this.targetRomaji}): super._();
  

@override final  String targetWord;
@override final  String targetKana;
@override final  String targetRomaji;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial&&(identical(other.targetWord, targetWord) || other.targetWord == targetWord)&&(identical(other.targetKana, targetKana) || other.targetKana == targetKana)&&(identical(other.targetRomaji, targetRomaji) || other.targetRomaji == targetRomaji));
}


@override
int get hashCode => Object.hash(runtimeType,targetWord,targetKana,targetRomaji);

@override
String toString() {
  return 'SpeakingState.initial(targetWord: $targetWord, targetKana: $targetKana, targetRomaji: $targetRomaji)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $SpeakingStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 String targetWord, String targetKana, String targetRomaji
});




}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetWord = null,Object? targetKana = null,Object? targetRomaji = null,}) {
  return _then(Initial(
targetWord: null == targetWord ? _self.targetWord : targetWord // ignore: cast_nullable_to_non_nullable
as String,targetKana: null == targetKana ? _self.targetKana : targetKana // ignore: cast_nullable_to_non_nullable
as String,targetRomaji: null == targetRomaji ? _self.targetRomaji : targetRomaji // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Listening extends SpeakingState {
  const Listening({required this.targetWord, required this.targetKana, required this.targetRomaji, required this.currentRecognizedText}): super._();
  

@override final  String targetWord;
@override final  String targetKana;
@override final  String targetRomaji;
 final  String currentRecognizedText;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningCopyWith<Listening> get copyWith => _$ListeningCopyWithImpl<Listening>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Listening&&(identical(other.targetWord, targetWord) || other.targetWord == targetWord)&&(identical(other.targetKana, targetKana) || other.targetKana == targetKana)&&(identical(other.targetRomaji, targetRomaji) || other.targetRomaji == targetRomaji)&&(identical(other.currentRecognizedText, currentRecognizedText) || other.currentRecognizedText == currentRecognizedText));
}


@override
int get hashCode => Object.hash(runtimeType,targetWord,targetKana,targetRomaji,currentRecognizedText);

@override
String toString() {
  return 'SpeakingState.listening(targetWord: $targetWord, targetKana: $targetKana, targetRomaji: $targetRomaji, currentRecognizedText: $currentRecognizedText)';
}


}

/// @nodoc
abstract mixin class $ListeningCopyWith<$Res> implements $SpeakingStateCopyWith<$Res> {
  factory $ListeningCopyWith(Listening value, $Res Function(Listening) _then) = _$ListeningCopyWithImpl;
@override @useResult
$Res call({
 String targetWord, String targetKana, String targetRomaji, String currentRecognizedText
});




}
/// @nodoc
class _$ListeningCopyWithImpl<$Res>
    implements $ListeningCopyWith<$Res> {
  _$ListeningCopyWithImpl(this._self, this._then);

  final Listening _self;
  final $Res Function(Listening) _then;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetWord = null,Object? targetKana = null,Object? targetRomaji = null,Object? currentRecognizedText = null,}) {
  return _then(Listening(
targetWord: null == targetWord ? _self.targetWord : targetWord // ignore: cast_nullable_to_non_nullable
as String,targetKana: null == targetKana ? _self.targetKana : targetKana // ignore: cast_nullable_to_non_nullable
as String,targetRomaji: null == targetRomaji ? _self.targetRomaji : targetRomaji // ignore: cast_nullable_to_non_nullable
as String,currentRecognizedText: null == currentRecognizedText ? _self.currentRecognizedText : currentRecognizedText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Success extends SpeakingState {
  const Success({required this.targetWord, required this.targetKana, required this.targetRomaji, required this.recognizedText}): super._();
  

@override final  String targetWord;
@override final  String targetKana;
@override final  String targetRomaji;
 final  String recognizedText;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCopyWith<Success> get copyWith => _$SuccessCopyWithImpl<Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Success&&(identical(other.targetWord, targetWord) || other.targetWord == targetWord)&&(identical(other.targetKana, targetKana) || other.targetKana == targetKana)&&(identical(other.targetRomaji, targetRomaji) || other.targetRomaji == targetRomaji)&&(identical(other.recognizedText, recognizedText) || other.recognizedText == recognizedText));
}


@override
int get hashCode => Object.hash(runtimeType,targetWord,targetKana,targetRomaji,recognizedText);

@override
String toString() {
  return 'SpeakingState.success(targetWord: $targetWord, targetKana: $targetKana, targetRomaji: $targetRomaji, recognizedText: $recognizedText)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<$Res> implements $SpeakingStateCopyWith<$Res> {
  factory $SuccessCopyWith(Success value, $Res Function(Success) _then) = _$SuccessCopyWithImpl;
@override @useResult
$Res call({
 String targetWord, String targetKana, String targetRomaji, String recognizedText
});




}
/// @nodoc
class _$SuccessCopyWithImpl<$Res>
    implements $SuccessCopyWith<$Res> {
  _$SuccessCopyWithImpl(this._self, this._then);

  final Success _self;
  final $Res Function(Success) _then;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetWord = null,Object? targetKana = null,Object? targetRomaji = null,Object? recognizedText = null,}) {
  return _then(Success(
targetWord: null == targetWord ? _self.targetWord : targetWord // ignore: cast_nullable_to_non_nullable
as String,targetKana: null == targetKana ? _self.targetKana : targetKana // ignore: cast_nullable_to_non_nullable
as String,targetRomaji: null == targetRomaji ? _self.targetRomaji : targetRomaji // ignore: cast_nullable_to_non_nullable
as String,recognizedText: null == recognizedText ? _self.recognizedText : recognizedText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Failed extends SpeakingState {
  const Failed({required this.targetWord, required this.targetKana, required this.targetRomaji, required this.recognizedText}): super._();
  

@override final  String targetWord;
@override final  String targetKana;
@override final  String targetRomaji;
 final  String recognizedText;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FailedCopyWith<Failed> get copyWith => _$FailedCopyWithImpl<Failed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Failed&&(identical(other.targetWord, targetWord) || other.targetWord == targetWord)&&(identical(other.targetKana, targetKana) || other.targetKana == targetKana)&&(identical(other.targetRomaji, targetRomaji) || other.targetRomaji == targetRomaji)&&(identical(other.recognizedText, recognizedText) || other.recognizedText == recognizedText));
}


@override
int get hashCode => Object.hash(runtimeType,targetWord,targetKana,targetRomaji,recognizedText);

@override
String toString() {
  return 'SpeakingState.failed(targetWord: $targetWord, targetKana: $targetKana, targetRomaji: $targetRomaji, recognizedText: $recognizedText)';
}


}

/// @nodoc
abstract mixin class $FailedCopyWith<$Res> implements $SpeakingStateCopyWith<$Res> {
  factory $FailedCopyWith(Failed value, $Res Function(Failed) _then) = _$FailedCopyWithImpl;
@override @useResult
$Res call({
 String targetWord, String targetKana, String targetRomaji, String recognizedText
});




}
/// @nodoc
class _$FailedCopyWithImpl<$Res>
    implements $FailedCopyWith<$Res> {
  _$FailedCopyWithImpl(this._self, this._then);

  final Failed _self;
  final $Res Function(Failed) _then;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetWord = null,Object? targetKana = null,Object? targetRomaji = null,Object? recognizedText = null,}) {
  return _then(Failed(
targetWord: null == targetWord ? _self.targetWord : targetWord // ignore: cast_nullable_to_non_nullable
as String,targetKana: null == targetKana ? _self.targetKana : targetKana // ignore: cast_nullable_to_non_nullable
as String,targetRomaji: null == targetRomaji ? _self.targetRomaji : targetRomaji // ignore: cast_nullable_to_non_nullable
as String,recognizedText: null == recognizedText ? _self.recognizedText : recognizedText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Error extends SpeakingState {
  const Error({required this.targetWord, required this.targetKana, required this.targetRomaji, required this.errorMessage}): super._();
  

@override final  String targetWord;
@override final  String targetKana;
@override final  String targetRomaji;
 final  String errorMessage;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<Error> get copyWith => _$ErrorCopyWithImpl<Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error&&(identical(other.targetWord, targetWord) || other.targetWord == targetWord)&&(identical(other.targetKana, targetKana) || other.targetKana == targetKana)&&(identical(other.targetRomaji, targetRomaji) || other.targetRomaji == targetRomaji)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,targetWord,targetKana,targetRomaji,errorMessage);

@override
String toString() {
  return 'SpeakingState.error(targetWord: $targetWord, targetKana: $targetKana, targetRomaji: $targetRomaji, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res> implements $SpeakingStateCopyWith<$Res> {
  factory $ErrorCopyWith(Error value, $Res Function(Error) _then) = _$ErrorCopyWithImpl;
@override @useResult
$Res call({
 String targetWord, String targetKana, String targetRomaji, String errorMessage
});




}
/// @nodoc
class _$ErrorCopyWithImpl<$Res>
    implements $ErrorCopyWith<$Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error _self;
  final $Res Function(Error) _then;

/// Create a copy of SpeakingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetWord = null,Object? targetKana = null,Object? targetRomaji = null,Object? errorMessage = null,}) {
  return _then(Error(
targetWord: null == targetWord ? _self.targetWord : targetWord // ignore: cast_nullable_to_non_nullable
as String,targetKana: null == targetKana ? _self.targetKana : targetKana // ignore: cast_nullable_to_non_nullable
as String,targetRomaji: null == targetRomaji ? _self.targetRomaji : targetRomaji // ignore: cast_nullable_to_non_nullable
as String,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
