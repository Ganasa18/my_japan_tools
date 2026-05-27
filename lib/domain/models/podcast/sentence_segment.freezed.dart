// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sentence_segment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SentenceSegment {

 String get episodeId; int get index; String get text; double get startTime; double get endTime; String? get translation; List<WordTimestamp> get words;
/// Create a copy of SentenceSegment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SentenceSegmentCopyWith<SentenceSegment> get copyWith => _$SentenceSegmentCopyWithImpl<SentenceSegment>(this as SentenceSegment, _$identity);

  /// Serializes this SentenceSegment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SentenceSegment&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.index, index) || other.index == index)&&(identical(other.text, text) || other.text == text)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.translation, translation) || other.translation == translation)&&const DeepCollectionEquality().equals(other.words, words));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,episodeId,index,text,startTime,endTime,translation,const DeepCollectionEquality().hash(words));

@override
String toString() {
  return 'SentenceSegment(episodeId: $episodeId, index: $index, text: $text, startTime: $startTime, endTime: $endTime, translation: $translation, words: $words)';
}


}

/// @nodoc
abstract mixin class $SentenceSegmentCopyWith<$Res>  {
  factory $SentenceSegmentCopyWith(SentenceSegment value, $Res Function(SentenceSegment) _then) = _$SentenceSegmentCopyWithImpl;
@useResult
$Res call({
 String episodeId, int index, String text, double startTime, double endTime, String? translation, List<WordTimestamp> words
});




}
/// @nodoc
class _$SentenceSegmentCopyWithImpl<$Res>
    implements $SentenceSegmentCopyWith<$Res> {
  _$SentenceSegmentCopyWithImpl(this._self, this._then);

  final SentenceSegment _self;
  final $Res Function(SentenceSegment) _then;

/// Create a copy of SentenceSegment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? episodeId = null,Object? index = null,Object? text = null,Object? startTime = null,Object? endTime = null,Object? translation = freezed,Object? words = null,}) {
  return _then(_self.copyWith(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as double,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as double,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as List<WordTimestamp>,
  ));
}

}


/// Adds pattern-matching-related methods to [SentenceSegment].
extension SentenceSegmentPatterns on SentenceSegment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SentenceSegment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SentenceSegment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SentenceSegment value)  $default,){
final _that = this;
switch (_that) {
case _SentenceSegment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SentenceSegment value)?  $default,){
final _that = this;
switch (_that) {
case _SentenceSegment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String episodeId,  int index,  String text,  double startTime,  double endTime,  String? translation,  List<WordTimestamp> words)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SentenceSegment() when $default != null:
return $default(_that.episodeId,_that.index,_that.text,_that.startTime,_that.endTime,_that.translation,_that.words);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String episodeId,  int index,  String text,  double startTime,  double endTime,  String? translation,  List<WordTimestamp> words)  $default,) {final _that = this;
switch (_that) {
case _SentenceSegment():
return $default(_that.episodeId,_that.index,_that.text,_that.startTime,_that.endTime,_that.translation,_that.words);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String episodeId,  int index,  String text,  double startTime,  double endTime,  String? translation,  List<WordTimestamp> words)?  $default,) {final _that = this;
switch (_that) {
case _SentenceSegment() when $default != null:
return $default(_that.episodeId,_that.index,_that.text,_that.startTime,_that.endTime,_that.translation,_that.words);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SentenceSegment implements SentenceSegment {
  const _SentenceSegment({required this.episodeId, required this.index, required this.text, required this.startTime, required this.endTime, this.translation, final  List<WordTimestamp> words = const []}): _words = words;
  factory _SentenceSegment.fromJson(Map<String, dynamic> json) => _$SentenceSegmentFromJson(json);

@override final  String episodeId;
@override final  int index;
@override final  String text;
@override final  double startTime;
@override final  double endTime;
@override final  String? translation;
 final  List<WordTimestamp> _words;
@override@JsonKey() List<WordTimestamp> get words {
  if (_words is EqualUnmodifiableListView) return _words;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_words);
}


/// Create a copy of SentenceSegment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SentenceSegmentCopyWith<_SentenceSegment> get copyWith => __$SentenceSegmentCopyWithImpl<_SentenceSegment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SentenceSegmentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SentenceSegment&&(identical(other.episodeId, episodeId) || other.episodeId == episodeId)&&(identical(other.index, index) || other.index == index)&&(identical(other.text, text) || other.text == text)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.translation, translation) || other.translation == translation)&&const DeepCollectionEquality().equals(other._words, _words));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,episodeId,index,text,startTime,endTime,translation,const DeepCollectionEquality().hash(_words));

@override
String toString() {
  return 'SentenceSegment(episodeId: $episodeId, index: $index, text: $text, startTime: $startTime, endTime: $endTime, translation: $translation, words: $words)';
}


}

/// @nodoc
abstract mixin class _$SentenceSegmentCopyWith<$Res> implements $SentenceSegmentCopyWith<$Res> {
  factory _$SentenceSegmentCopyWith(_SentenceSegment value, $Res Function(_SentenceSegment) _then) = __$SentenceSegmentCopyWithImpl;
@override @useResult
$Res call({
 String episodeId, int index, String text, double startTime, double endTime, String? translation, List<WordTimestamp> words
});




}
/// @nodoc
class __$SentenceSegmentCopyWithImpl<$Res>
    implements _$SentenceSegmentCopyWith<$Res> {
  __$SentenceSegmentCopyWithImpl(this._self, this._then);

  final _SentenceSegment _self;
  final $Res Function(_SentenceSegment) _then;

/// Create a copy of SentenceSegment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? episodeId = null,Object? index = null,Object? text = null,Object? startTime = null,Object? endTime = null,Object? translation = freezed,Object? words = null,}) {
  return _then(_SentenceSegment(
episodeId: null == episodeId ? _self.episodeId : episodeId // ignore: cast_nullable_to_non_nullable
as String,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as double,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as double,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,words: null == words ? _self._words : words // ignore: cast_nullable_to_non_nullable
as List<WordTimestamp>,
  ));
}


}

// dart format on
