// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuizPair {

 String get jp; String get id;
/// Create a copy of QuizPair
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizPairCopyWith<QuizPair> get copyWith => _$QuizPairCopyWithImpl<QuizPair>(this as QuizPair, _$identity);

  /// Serializes this QuizPair to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizPair&&(identical(other.jp, jp) || other.jp == jp)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jp,id);

@override
String toString() {
  return 'QuizPair(jp: $jp, id: $id)';
}


}

/// @nodoc
abstract mixin class $QuizPairCopyWith<$Res>  {
  factory $QuizPairCopyWith(QuizPair value, $Res Function(QuizPair) _then) = _$QuizPairCopyWithImpl;
@useResult
$Res call({
 String jp, String id
});




}
/// @nodoc
class _$QuizPairCopyWithImpl<$Res>
    implements $QuizPairCopyWith<$Res> {
  _$QuizPairCopyWithImpl(this._self, this._then);

  final QuizPair _self;
  final $Res Function(QuizPair) _then;

/// Create a copy of QuizPair
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jp = null,Object? id = null,}) {
  return _then(_self.copyWith(
jp: null == jp ? _self.jp : jp // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizPair].
extension QuizPairPatterns on QuizPair {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizPair value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizPair() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizPair value)  $default,){
final _that = this;
switch (_that) {
case _QuizPair():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizPair value)?  $default,){
final _that = this;
switch (_that) {
case _QuizPair() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String jp,  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizPair() when $default != null:
return $default(_that.jp,_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String jp,  String id)  $default,) {final _that = this;
switch (_that) {
case _QuizPair():
return $default(_that.jp,_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String jp,  String id)?  $default,) {final _that = this;
switch (_that) {
case _QuizPair() when $default != null:
return $default(_that.jp,_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuizPair implements QuizPair {
  const _QuizPair({required this.jp, required this.id});
  factory _QuizPair.fromJson(Map<String, dynamic> json) => _$QuizPairFromJson(json);

@override final  String jp;
@override final  String id;

/// Create a copy of QuizPair
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizPairCopyWith<_QuizPair> get copyWith => __$QuizPairCopyWithImpl<_QuizPair>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuizPairToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizPair&&(identical(other.jp, jp) || other.jp == jp)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jp,id);

@override
String toString() {
  return 'QuizPair(jp: $jp, id: $id)';
}


}

/// @nodoc
abstract mixin class _$QuizPairCopyWith<$Res> implements $QuizPairCopyWith<$Res> {
  factory _$QuizPairCopyWith(_QuizPair value, $Res Function(_QuizPair) _then) = __$QuizPairCopyWithImpl;
@override @useResult
$Res call({
 String jp, String id
});




}
/// @nodoc
class __$QuizPairCopyWithImpl<$Res>
    implements _$QuizPairCopyWith<$Res> {
  __$QuizPairCopyWithImpl(this._self, this._then);

  final _QuizPair _self;
  final $Res Function(_QuizPair) _then;

/// Create a copy of QuizPair
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jp = null,Object? id = null,}) {
  return _then(_QuizPair(
jp: null == jp ? _self.jp : jp // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$QuizModel {

 String get id;// type: multiple_choice | translation | word_order | kana_to_romaji |
//        fill_blank | listening | matching | drawing
 String get type; String get prompt; String? get hint; List<String>? get options; String? get audioPrompt; List<QuizPair>? get pairs;@JsonKey(name: 'targetKanji') String? get targetKanji;@JsonKey(name: 'correctAnswer') String get correctAnswer; String get explanation; String? get passage; String? get detailExplanation;
/// Create a copy of QuizModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizModelCopyWith<QuizModel> get copyWith => _$QuizModelCopyWithImpl<QuizModel>(this as QuizModel, _$identity);

  /// Serializes this QuizModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.hint, hint) || other.hint == hint)&&const DeepCollectionEquality().equals(other.options, options)&&(identical(other.audioPrompt, audioPrompt) || other.audioPrompt == audioPrompt)&&const DeepCollectionEquality().equals(other.pairs, pairs)&&(identical(other.targetKanji, targetKanji) || other.targetKanji == targetKanji)&&(identical(other.correctAnswer, correctAnswer) || other.correctAnswer == correctAnswer)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.passage, passage) || other.passage == passage)&&(identical(other.detailExplanation, detailExplanation) || other.detailExplanation == detailExplanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,prompt,hint,const DeepCollectionEquality().hash(options),audioPrompt,const DeepCollectionEquality().hash(pairs),targetKanji,correctAnswer,explanation,passage,detailExplanation);

@override
String toString() {
  return 'QuizModel(id: $id, type: $type, prompt: $prompt, hint: $hint, options: $options, audioPrompt: $audioPrompt, pairs: $pairs, targetKanji: $targetKanji, correctAnswer: $correctAnswer, explanation: $explanation, passage: $passage, detailExplanation: $detailExplanation)';
}


}

/// @nodoc
abstract mixin class $QuizModelCopyWith<$Res>  {
  factory $QuizModelCopyWith(QuizModel value, $Res Function(QuizModel) _then) = _$QuizModelCopyWithImpl;
@useResult
$Res call({
 String id, String type, String prompt, String? hint, List<String>? options, String? audioPrompt, List<QuizPair>? pairs,@JsonKey(name: 'targetKanji') String? targetKanji,@JsonKey(name: 'correctAnswer') String correctAnswer, String explanation, String? passage, String? detailExplanation
});




}
/// @nodoc
class _$QuizModelCopyWithImpl<$Res>
    implements $QuizModelCopyWith<$Res> {
  _$QuizModelCopyWithImpl(this._self, this._then);

  final QuizModel _self;
  final $Res Function(QuizModel) _then;

/// Create a copy of QuizModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? prompt = null,Object? hint = freezed,Object? options = freezed,Object? audioPrompt = freezed,Object? pairs = freezed,Object? targetKanji = freezed,Object? correctAnswer = null,Object? explanation = null,Object? passage = freezed,Object? detailExplanation = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<String>?,audioPrompt: freezed == audioPrompt ? _self.audioPrompt : audioPrompt // ignore: cast_nullable_to_non_nullable
as String?,pairs: freezed == pairs ? _self.pairs : pairs // ignore: cast_nullable_to_non_nullable
as List<QuizPair>?,targetKanji: freezed == targetKanji ? _self.targetKanji : targetKanji // ignore: cast_nullable_to_non_nullable
as String?,correctAnswer: null == correctAnswer ? _self.correctAnswer : correctAnswer // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,passage: freezed == passage ? _self.passage : passage // ignore: cast_nullable_to_non_nullable
as String?,detailExplanation: freezed == detailExplanation ? _self.detailExplanation : detailExplanation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizModel].
extension QuizModelPatterns on QuizModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizModel value)  $default,){
final _that = this;
switch (_that) {
case _QuizModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizModel value)?  $default,){
final _that = this;
switch (_that) {
case _QuizModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String prompt,  String? hint,  List<String>? options,  String? audioPrompt,  List<QuizPair>? pairs, @JsonKey(name: 'targetKanji')  String? targetKanji, @JsonKey(name: 'correctAnswer')  String correctAnswer,  String explanation,  String? passage,  String? detailExplanation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizModel() when $default != null:
return $default(_that.id,_that.type,_that.prompt,_that.hint,_that.options,_that.audioPrompt,_that.pairs,_that.targetKanji,_that.correctAnswer,_that.explanation,_that.passage,_that.detailExplanation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String prompt,  String? hint,  List<String>? options,  String? audioPrompt,  List<QuizPair>? pairs, @JsonKey(name: 'targetKanji')  String? targetKanji, @JsonKey(name: 'correctAnswer')  String correctAnswer,  String explanation,  String? passage,  String? detailExplanation)  $default,) {final _that = this;
switch (_that) {
case _QuizModel():
return $default(_that.id,_that.type,_that.prompt,_that.hint,_that.options,_that.audioPrompt,_that.pairs,_that.targetKanji,_that.correctAnswer,_that.explanation,_that.passage,_that.detailExplanation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String prompt,  String? hint,  List<String>? options,  String? audioPrompt,  List<QuizPair>? pairs, @JsonKey(name: 'targetKanji')  String? targetKanji, @JsonKey(name: 'correctAnswer')  String correctAnswer,  String explanation,  String? passage,  String? detailExplanation)?  $default,) {final _that = this;
switch (_that) {
case _QuizModel() when $default != null:
return $default(_that.id,_that.type,_that.prompt,_that.hint,_that.options,_that.audioPrompt,_that.pairs,_that.targetKanji,_that.correctAnswer,_that.explanation,_that.passage,_that.detailExplanation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuizModel implements QuizModel {
  const _QuizModel({required this.id, required this.type, required this.prompt, this.hint, final  List<String>? options, this.audioPrompt, final  List<QuizPair>? pairs, @JsonKey(name: 'targetKanji') this.targetKanji, @JsonKey(name: 'correctAnswer') required this.correctAnswer, required this.explanation, this.passage, this.detailExplanation}): _options = options,_pairs = pairs;
  factory _QuizModel.fromJson(Map<String, dynamic> json) => _$QuizModelFromJson(json);

@override final  String id;
// type: multiple_choice | translation | word_order | kana_to_romaji |
//        fill_blank | listening | matching | drawing
@override final  String type;
@override final  String prompt;
@override final  String? hint;
 final  List<String>? _options;
@override List<String>? get options {
  final value = _options;
  if (value == null) return null;
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? audioPrompt;
 final  List<QuizPair>? _pairs;
@override List<QuizPair>? get pairs {
  final value = _pairs;
  if (value == null) return null;
  if (_pairs is EqualUnmodifiableListView) return _pairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'targetKanji') final  String? targetKanji;
@override@JsonKey(name: 'correctAnswer') final  String correctAnswer;
@override final  String explanation;
@override final  String? passage;
@override final  String? detailExplanation;

/// Create a copy of QuizModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizModelCopyWith<_QuizModel> get copyWith => __$QuizModelCopyWithImpl<_QuizModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuizModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.hint, hint) || other.hint == hint)&&const DeepCollectionEquality().equals(other._options, _options)&&(identical(other.audioPrompt, audioPrompt) || other.audioPrompt == audioPrompt)&&const DeepCollectionEquality().equals(other._pairs, _pairs)&&(identical(other.targetKanji, targetKanji) || other.targetKanji == targetKanji)&&(identical(other.correctAnswer, correctAnswer) || other.correctAnswer == correctAnswer)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.passage, passage) || other.passage == passage)&&(identical(other.detailExplanation, detailExplanation) || other.detailExplanation == detailExplanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,prompt,hint,const DeepCollectionEquality().hash(_options),audioPrompt,const DeepCollectionEquality().hash(_pairs),targetKanji,correctAnswer,explanation,passage,detailExplanation);

@override
String toString() {
  return 'QuizModel(id: $id, type: $type, prompt: $prompt, hint: $hint, options: $options, audioPrompt: $audioPrompt, pairs: $pairs, targetKanji: $targetKanji, correctAnswer: $correctAnswer, explanation: $explanation, passage: $passage, detailExplanation: $detailExplanation)';
}


}

/// @nodoc
abstract mixin class _$QuizModelCopyWith<$Res> implements $QuizModelCopyWith<$Res> {
  factory _$QuizModelCopyWith(_QuizModel value, $Res Function(_QuizModel) _then) = __$QuizModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String prompt, String? hint, List<String>? options, String? audioPrompt, List<QuizPair>? pairs,@JsonKey(name: 'targetKanji') String? targetKanji,@JsonKey(name: 'correctAnswer') String correctAnswer, String explanation, String? passage, String? detailExplanation
});




}
/// @nodoc
class __$QuizModelCopyWithImpl<$Res>
    implements _$QuizModelCopyWith<$Res> {
  __$QuizModelCopyWithImpl(this._self, this._then);

  final _QuizModel _self;
  final $Res Function(_QuizModel) _then;

/// Create a copy of QuizModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? prompt = null,Object? hint = freezed,Object? options = freezed,Object? audioPrompt = freezed,Object? pairs = freezed,Object? targetKanji = freezed,Object? correctAnswer = null,Object? explanation = null,Object? passage = freezed,Object? detailExplanation = freezed,}) {
  return _then(_QuizModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,options: freezed == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>?,audioPrompt: freezed == audioPrompt ? _self.audioPrompt : audioPrompt // ignore: cast_nullable_to_non_nullable
as String?,pairs: freezed == pairs ? _self._pairs : pairs // ignore: cast_nullable_to_non_nullable
as List<QuizPair>?,targetKanji: freezed == targetKanji ? _self.targetKanji : targetKanji // ignore: cast_nullable_to_non_nullable
as String?,correctAnswer: null == correctAnswer ? _self.correctAnswer : correctAnswer // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,passage: freezed == passage ? _self.passage : passage // ignore: cast_nullable_to_non_nullable
as String?,detailExplanation: freezed == detailExplanation ? _self.detailExplanation : detailExplanation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$QuizSession {

 String get id; List<QuizModel> get questions; int get currentIndex; Map<int, String> get userAnswers; DateTime get startTime; DateTime? get endTime; bool get isFinished;
/// Create a copy of QuizSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizSessionCopyWith<QuizSession> get copyWith => _$QuizSessionCopyWithImpl<QuizSession>(this as QuizSession, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizSession&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.questions, questions)&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex)&&const DeepCollectionEquality().equals(other.userAnswers, userAnswers)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.isFinished, isFinished) || other.isFinished == isFinished));
}


@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(questions),currentIndex,const DeepCollectionEquality().hash(userAnswers),startTime,endTime,isFinished);

@override
String toString() {
  return 'QuizSession(id: $id, questions: $questions, currentIndex: $currentIndex, userAnswers: $userAnswers, startTime: $startTime, endTime: $endTime, isFinished: $isFinished)';
}


}

/// @nodoc
abstract mixin class $QuizSessionCopyWith<$Res>  {
  factory $QuizSessionCopyWith(QuizSession value, $Res Function(QuizSession) _then) = _$QuizSessionCopyWithImpl;
@useResult
$Res call({
 String id, List<QuizModel> questions, int currentIndex, Map<int, String> userAnswers, DateTime startTime, DateTime? endTime, bool isFinished
});




}
/// @nodoc
class _$QuizSessionCopyWithImpl<$Res>
    implements $QuizSessionCopyWith<$Res> {
  _$QuizSessionCopyWithImpl(this._self, this._then);

  final QuizSession _self;
  final $Res Function(QuizSession) _then;

/// Create a copy of QuizSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? questions = null,Object? currentIndex = null,Object? userAnswers = null,Object? startTime = null,Object? endTime = freezed,Object? isFinished = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuizModel>,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,userAnswers: null == userAnswers ? _self.userAnswers : userAnswers // ignore: cast_nullable_to_non_nullable
as Map<int, String>,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizSession].
extension QuizSessionPatterns on QuizSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizSession value)  $default,){
final _that = this;
switch (_that) {
case _QuizSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizSession value)?  $default,){
final _that = this;
switch (_that) {
case _QuizSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<QuizModel> questions,  int currentIndex,  Map<int, String> userAnswers,  DateTime startTime,  DateTime? endTime,  bool isFinished)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizSession() when $default != null:
return $default(_that.id,_that.questions,_that.currentIndex,_that.userAnswers,_that.startTime,_that.endTime,_that.isFinished);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<QuizModel> questions,  int currentIndex,  Map<int, String> userAnswers,  DateTime startTime,  DateTime? endTime,  bool isFinished)  $default,) {final _that = this;
switch (_that) {
case _QuizSession():
return $default(_that.id,_that.questions,_that.currentIndex,_that.userAnswers,_that.startTime,_that.endTime,_that.isFinished);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<QuizModel> questions,  int currentIndex,  Map<int, String> userAnswers,  DateTime startTime,  DateTime? endTime,  bool isFinished)?  $default,) {final _that = this;
switch (_that) {
case _QuizSession() when $default != null:
return $default(_that.id,_that.questions,_that.currentIndex,_that.userAnswers,_that.startTime,_that.endTime,_that.isFinished);case _:
  return null;

}
}

}

/// @nodoc


class _QuizSession implements QuizSession {
  const _QuizSession({required this.id, required final  List<QuizModel> questions, required this.currentIndex, required final  Map<int, String> userAnswers, required this.startTime, this.endTime, this.isFinished = false}): _questions = questions,_userAnswers = userAnswers;
  

@override final  String id;
 final  List<QuizModel> _questions;
@override List<QuizModel> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}

@override final  int currentIndex;
 final  Map<int, String> _userAnswers;
@override Map<int, String> get userAnswers {
  if (_userAnswers is EqualUnmodifiableMapView) return _userAnswers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_userAnswers);
}

@override final  DateTime startTime;
@override final  DateTime? endTime;
@override@JsonKey() final  bool isFinished;

/// Create a copy of QuizSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizSessionCopyWith<_QuizSession> get copyWith => __$QuizSessionCopyWithImpl<_QuizSession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizSession&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._questions, _questions)&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex)&&const DeepCollectionEquality().equals(other._userAnswers, _userAnswers)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.isFinished, isFinished) || other.isFinished == isFinished));
}


@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_questions),currentIndex,const DeepCollectionEquality().hash(_userAnswers),startTime,endTime,isFinished);

@override
String toString() {
  return 'QuizSession(id: $id, questions: $questions, currentIndex: $currentIndex, userAnswers: $userAnswers, startTime: $startTime, endTime: $endTime, isFinished: $isFinished)';
}


}

/// @nodoc
abstract mixin class _$QuizSessionCopyWith<$Res> implements $QuizSessionCopyWith<$Res> {
  factory _$QuizSessionCopyWith(_QuizSession value, $Res Function(_QuizSession) _then) = __$QuizSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, List<QuizModel> questions, int currentIndex, Map<int, String> userAnswers, DateTime startTime, DateTime? endTime, bool isFinished
});




}
/// @nodoc
class __$QuizSessionCopyWithImpl<$Res>
    implements _$QuizSessionCopyWith<$Res> {
  __$QuizSessionCopyWithImpl(this._self, this._then);

  final _QuizSession _self;
  final $Res Function(_QuizSession) _then;

/// Create a copy of QuizSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? questions = null,Object? currentIndex = null,Object? userAnswers = null,Object? startTime = null,Object? endTime = freezed,Object? isFinished = null,}) {
  return _then(_QuizSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<QuizModel>,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,userAnswers: null == userAnswers ? _self._userAnswers : userAnswers // ignore: cast_nullable_to_non_nullable
as Map<int, String>,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
