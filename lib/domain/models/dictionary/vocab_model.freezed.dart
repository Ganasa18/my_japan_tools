// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocab_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VocabEntry {

 String? get kanji; String get kana; String get romaji;@JsonKey(name: 'meaning_id') String get meaningId;@JsonKey(name: 'onyomi') String? get onYomi;@JsonKey(name: 'kunyomi') String? get kunYomi;@JsonKey(name: 'jlpt_level') String? get jlptLevel; String get category;@JsonKey(name: 'example_sentence_jp') String? get exampleSentenceJp;@JsonKey(name: 'example_sentence_id') String? get exampleSentenceId;
/// Create a copy of VocabEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VocabEntryCopyWith<VocabEntry> get copyWith => _$VocabEntryCopyWithImpl<VocabEntry>(this as VocabEntry, _$identity);

  /// Serializes this VocabEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VocabEntry&&(identical(other.kanji, kanji) || other.kanji == kanji)&&(identical(other.kana, kana) || other.kana == kana)&&(identical(other.romaji, romaji) || other.romaji == romaji)&&(identical(other.meaningId, meaningId) || other.meaningId == meaningId)&&(identical(other.onYomi, onYomi) || other.onYomi == onYomi)&&(identical(other.kunYomi, kunYomi) || other.kunYomi == kunYomi)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel)&&(identical(other.category, category) || other.category == category)&&(identical(other.exampleSentenceJp, exampleSentenceJp) || other.exampleSentenceJp == exampleSentenceJp)&&(identical(other.exampleSentenceId, exampleSentenceId) || other.exampleSentenceId == exampleSentenceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kanji,kana,romaji,meaningId,onYomi,kunYomi,jlptLevel,category,exampleSentenceJp,exampleSentenceId);

@override
String toString() {
  return 'VocabEntry(kanji: $kanji, kana: $kana, romaji: $romaji, meaningId: $meaningId, onYomi: $onYomi, kunYomi: $kunYomi, jlptLevel: $jlptLevel, category: $category, exampleSentenceJp: $exampleSentenceJp, exampleSentenceId: $exampleSentenceId)';
}


}

/// @nodoc
abstract mixin class $VocabEntryCopyWith<$Res>  {
  factory $VocabEntryCopyWith(VocabEntry value, $Res Function(VocabEntry) _then) = _$VocabEntryCopyWithImpl;
@useResult
$Res call({
 String? kanji, String kana, String romaji,@JsonKey(name: 'meaning_id') String meaningId,@JsonKey(name: 'onyomi') String? onYomi,@JsonKey(name: 'kunyomi') String? kunYomi,@JsonKey(name: 'jlpt_level') String? jlptLevel, String category,@JsonKey(name: 'example_sentence_jp') String? exampleSentenceJp,@JsonKey(name: 'example_sentence_id') String? exampleSentenceId
});




}
/// @nodoc
class _$VocabEntryCopyWithImpl<$Res>
    implements $VocabEntryCopyWith<$Res> {
  _$VocabEntryCopyWithImpl(this._self, this._then);

  final VocabEntry _self;
  final $Res Function(VocabEntry) _then;

/// Create a copy of VocabEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kanji = freezed,Object? kana = null,Object? romaji = null,Object? meaningId = null,Object? onYomi = freezed,Object? kunYomi = freezed,Object? jlptLevel = freezed,Object? category = null,Object? exampleSentenceJp = freezed,Object? exampleSentenceId = freezed,}) {
  return _then(_self.copyWith(
kanji: freezed == kanji ? _self.kanji : kanji // ignore: cast_nullable_to_non_nullable
as String?,kana: null == kana ? _self.kana : kana // ignore: cast_nullable_to_non_nullable
as String,romaji: null == romaji ? _self.romaji : romaji // ignore: cast_nullable_to_non_nullable
as String,meaningId: null == meaningId ? _self.meaningId : meaningId // ignore: cast_nullable_to_non_nullable
as String,onYomi: freezed == onYomi ? _self.onYomi : onYomi // ignore: cast_nullable_to_non_nullable
as String?,kunYomi: freezed == kunYomi ? _self.kunYomi : kunYomi // ignore: cast_nullable_to_non_nullable
as String?,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,exampleSentenceJp: freezed == exampleSentenceJp ? _self.exampleSentenceJp : exampleSentenceJp // ignore: cast_nullable_to_non_nullable
as String?,exampleSentenceId: freezed == exampleSentenceId ? _self.exampleSentenceId : exampleSentenceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VocabEntry].
extension VocabEntryPatterns on VocabEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VocabEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VocabEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VocabEntry value)  $default,){
final _that = this;
switch (_that) {
case _VocabEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VocabEntry value)?  $default,){
final _that = this;
switch (_that) {
case _VocabEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? kanji,  String kana,  String romaji, @JsonKey(name: 'meaning_id')  String meaningId, @JsonKey(name: 'onyomi')  String? onYomi, @JsonKey(name: 'kunyomi')  String? kunYomi, @JsonKey(name: 'jlpt_level')  String? jlptLevel,  String category, @JsonKey(name: 'example_sentence_jp')  String? exampleSentenceJp, @JsonKey(name: 'example_sentence_id')  String? exampleSentenceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VocabEntry() when $default != null:
return $default(_that.kanji,_that.kana,_that.romaji,_that.meaningId,_that.onYomi,_that.kunYomi,_that.jlptLevel,_that.category,_that.exampleSentenceJp,_that.exampleSentenceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? kanji,  String kana,  String romaji, @JsonKey(name: 'meaning_id')  String meaningId, @JsonKey(name: 'onyomi')  String? onYomi, @JsonKey(name: 'kunyomi')  String? kunYomi, @JsonKey(name: 'jlpt_level')  String? jlptLevel,  String category, @JsonKey(name: 'example_sentence_jp')  String? exampleSentenceJp, @JsonKey(name: 'example_sentence_id')  String? exampleSentenceId)  $default,) {final _that = this;
switch (_that) {
case _VocabEntry():
return $default(_that.kanji,_that.kana,_that.romaji,_that.meaningId,_that.onYomi,_that.kunYomi,_that.jlptLevel,_that.category,_that.exampleSentenceJp,_that.exampleSentenceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? kanji,  String kana,  String romaji, @JsonKey(name: 'meaning_id')  String meaningId, @JsonKey(name: 'onyomi')  String? onYomi, @JsonKey(name: 'kunyomi')  String? kunYomi, @JsonKey(name: 'jlpt_level')  String? jlptLevel,  String category, @JsonKey(name: 'example_sentence_jp')  String? exampleSentenceJp, @JsonKey(name: 'example_sentence_id')  String? exampleSentenceId)?  $default,) {final _that = this;
switch (_that) {
case _VocabEntry() when $default != null:
return $default(_that.kanji,_that.kana,_that.romaji,_that.meaningId,_that.onYomi,_that.kunYomi,_that.jlptLevel,_that.category,_that.exampleSentenceJp,_that.exampleSentenceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VocabEntry implements VocabEntry {
  const _VocabEntry({this.kanji, required this.kana, required this.romaji, @JsonKey(name: 'meaning_id') required this.meaningId, @JsonKey(name: 'onyomi') this.onYomi, @JsonKey(name: 'kunyomi') this.kunYomi, @JsonKey(name: 'jlpt_level') this.jlptLevel, required this.category, @JsonKey(name: 'example_sentence_jp') this.exampleSentenceJp, @JsonKey(name: 'example_sentence_id') this.exampleSentenceId});
  factory _VocabEntry.fromJson(Map<String, dynamic> json) => _$VocabEntryFromJson(json);

@override final  String? kanji;
@override final  String kana;
@override final  String romaji;
@override@JsonKey(name: 'meaning_id') final  String meaningId;
@override@JsonKey(name: 'onyomi') final  String? onYomi;
@override@JsonKey(name: 'kunyomi') final  String? kunYomi;
@override@JsonKey(name: 'jlpt_level') final  String? jlptLevel;
@override final  String category;
@override@JsonKey(name: 'example_sentence_jp') final  String? exampleSentenceJp;
@override@JsonKey(name: 'example_sentence_id') final  String? exampleSentenceId;

/// Create a copy of VocabEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VocabEntryCopyWith<_VocabEntry> get copyWith => __$VocabEntryCopyWithImpl<_VocabEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VocabEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VocabEntry&&(identical(other.kanji, kanji) || other.kanji == kanji)&&(identical(other.kana, kana) || other.kana == kana)&&(identical(other.romaji, romaji) || other.romaji == romaji)&&(identical(other.meaningId, meaningId) || other.meaningId == meaningId)&&(identical(other.onYomi, onYomi) || other.onYomi == onYomi)&&(identical(other.kunYomi, kunYomi) || other.kunYomi == kunYomi)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel)&&(identical(other.category, category) || other.category == category)&&(identical(other.exampleSentenceJp, exampleSentenceJp) || other.exampleSentenceJp == exampleSentenceJp)&&(identical(other.exampleSentenceId, exampleSentenceId) || other.exampleSentenceId == exampleSentenceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kanji,kana,romaji,meaningId,onYomi,kunYomi,jlptLevel,category,exampleSentenceJp,exampleSentenceId);

@override
String toString() {
  return 'VocabEntry(kanji: $kanji, kana: $kana, romaji: $romaji, meaningId: $meaningId, onYomi: $onYomi, kunYomi: $kunYomi, jlptLevel: $jlptLevel, category: $category, exampleSentenceJp: $exampleSentenceJp, exampleSentenceId: $exampleSentenceId)';
}


}

/// @nodoc
abstract mixin class _$VocabEntryCopyWith<$Res> implements $VocabEntryCopyWith<$Res> {
  factory _$VocabEntryCopyWith(_VocabEntry value, $Res Function(_VocabEntry) _then) = __$VocabEntryCopyWithImpl;
@override @useResult
$Res call({
 String? kanji, String kana, String romaji,@JsonKey(name: 'meaning_id') String meaningId,@JsonKey(name: 'onyomi') String? onYomi,@JsonKey(name: 'kunyomi') String? kunYomi,@JsonKey(name: 'jlpt_level') String? jlptLevel, String category,@JsonKey(name: 'example_sentence_jp') String? exampleSentenceJp,@JsonKey(name: 'example_sentence_id') String? exampleSentenceId
});




}
/// @nodoc
class __$VocabEntryCopyWithImpl<$Res>
    implements _$VocabEntryCopyWith<$Res> {
  __$VocabEntryCopyWithImpl(this._self, this._then);

  final _VocabEntry _self;
  final $Res Function(_VocabEntry) _then;

/// Create a copy of VocabEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kanji = freezed,Object? kana = null,Object? romaji = null,Object? meaningId = null,Object? onYomi = freezed,Object? kunYomi = freezed,Object? jlptLevel = freezed,Object? category = null,Object? exampleSentenceJp = freezed,Object? exampleSentenceId = freezed,}) {
  return _then(_VocabEntry(
kanji: freezed == kanji ? _self.kanji : kanji // ignore: cast_nullable_to_non_nullable
as String?,kana: null == kana ? _self.kana : kana // ignore: cast_nullable_to_non_nullable
as String,romaji: null == romaji ? _self.romaji : romaji // ignore: cast_nullable_to_non_nullable
as String,meaningId: null == meaningId ? _self.meaningId : meaningId // ignore: cast_nullable_to_non_nullable
as String,onYomi: freezed == onYomi ? _self.onYomi : onYomi // ignore: cast_nullable_to_non_nullable
as String?,kunYomi: freezed == kunYomi ? _self.kunYomi : kunYomi // ignore: cast_nullable_to_non_nullable
as String?,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,exampleSentenceJp: freezed == exampleSentenceJp ? _self.exampleSentenceJp : exampleSentenceJp // ignore: cast_nullable_to_non_nullable
as String?,exampleSentenceId: freezed == exampleSentenceId ? _self.exampleSentenceId : exampleSentenceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
