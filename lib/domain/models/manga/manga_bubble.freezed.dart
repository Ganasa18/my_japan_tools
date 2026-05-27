// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manga_bubble.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MangaBubble {

@JsonKey(fromJson: _rectFromJson, toJson: _rectToJson) Rect get boundingBox; String get rawText; String? get romaji; String? get translation; String? get contextNote; List<FuriganaToken>? get furigana; List<WordEntry>? get wordBreakdown; bool get isCached;
/// Create a copy of MangaBubble
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MangaBubbleCopyWith<MangaBubble> get copyWith => _$MangaBubbleCopyWithImpl<MangaBubble>(this as MangaBubble, _$identity);

  /// Serializes this MangaBubble to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MangaBubble&&(identical(other.boundingBox, boundingBox) || other.boundingBox == boundingBox)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&(identical(other.romaji, romaji) || other.romaji == romaji)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.contextNote, contextNote) || other.contextNote == contextNote)&&const DeepCollectionEquality().equals(other.furigana, furigana)&&const DeepCollectionEquality().equals(other.wordBreakdown, wordBreakdown)&&(identical(other.isCached, isCached) || other.isCached == isCached));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,boundingBox,rawText,romaji,translation,contextNote,const DeepCollectionEquality().hash(furigana),const DeepCollectionEquality().hash(wordBreakdown),isCached);

@override
String toString() {
  return 'MangaBubble(boundingBox: $boundingBox, rawText: $rawText, romaji: $romaji, translation: $translation, contextNote: $contextNote, furigana: $furigana, wordBreakdown: $wordBreakdown, isCached: $isCached)';
}


}

/// @nodoc
abstract mixin class $MangaBubbleCopyWith<$Res>  {
  factory $MangaBubbleCopyWith(MangaBubble value, $Res Function(MangaBubble) _then) = _$MangaBubbleCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _rectFromJson, toJson: _rectToJson) Rect boundingBox, String rawText, String? romaji, String? translation, String? contextNote, List<FuriganaToken>? furigana, List<WordEntry>? wordBreakdown, bool isCached
});




}
/// @nodoc
class _$MangaBubbleCopyWithImpl<$Res>
    implements $MangaBubbleCopyWith<$Res> {
  _$MangaBubbleCopyWithImpl(this._self, this._then);

  final MangaBubble _self;
  final $Res Function(MangaBubble) _then;

/// Create a copy of MangaBubble
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? boundingBox = null,Object? rawText = null,Object? romaji = freezed,Object? translation = freezed,Object? contextNote = freezed,Object? furigana = freezed,Object? wordBreakdown = freezed,Object? isCached = null,}) {
  return _then(_self.copyWith(
boundingBox: null == boundingBox ? _self.boundingBox : boundingBox // ignore: cast_nullable_to_non_nullable
as Rect,rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,romaji: freezed == romaji ? _self.romaji : romaji // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,contextNote: freezed == contextNote ? _self.contextNote : contextNote // ignore: cast_nullable_to_non_nullable
as String?,furigana: freezed == furigana ? _self.furigana : furigana // ignore: cast_nullable_to_non_nullable
as List<FuriganaToken>?,wordBreakdown: freezed == wordBreakdown ? _self.wordBreakdown : wordBreakdown // ignore: cast_nullable_to_non_nullable
as List<WordEntry>?,isCached: null == isCached ? _self.isCached : isCached // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MangaBubble].
extension MangaBubblePatterns on MangaBubble {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MangaBubble value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MangaBubble() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MangaBubble value)  $default,){
final _that = this;
switch (_that) {
case _MangaBubble():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MangaBubble value)?  $default,){
final _that = this;
switch (_that) {
case _MangaBubble() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _rectFromJson, toJson: _rectToJson)  Rect boundingBox,  String rawText,  String? romaji,  String? translation,  String? contextNote,  List<FuriganaToken>? furigana,  List<WordEntry>? wordBreakdown,  bool isCached)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MangaBubble() when $default != null:
return $default(_that.boundingBox,_that.rawText,_that.romaji,_that.translation,_that.contextNote,_that.furigana,_that.wordBreakdown,_that.isCached);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _rectFromJson, toJson: _rectToJson)  Rect boundingBox,  String rawText,  String? romaji,  String? translation,  String? contextNote,  List<FuriganaToken>? furigana,  List<WordEntry>? wordBreakdown,  bool isCached)  $default,) {final _that = this;
switch (_that) {
case _MangaBubble():
return $default(_that.boundingBox,_that.rawText,_that.romaji,_that.translation,_that.contextNote,_that.furigana,_that.wordBreakdown,_that.isCached);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _rectFromJson, toJson: _rectToJson)  Rect boundingBox,  String rawText,  String? romaji,  String? translation,  String? contextNote,  List<FuriganaToken>? furigana,  List<WordEntry>? wordBreakdown,  bool isCached)?  $default,) {final _that = this;
switch (_that) {
case _MangaBubble() when $default != null:
return $default(_that.boundingBox,_that.rawText,_that.romaji,_that.translation,_that.contextNote,_that.furigana,_that.wordBreakdown,_that.isCached);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MangaBubble implements MangaBubble {
  const _MangaBubble({@JsonKey(fromJson: _rectFromJson, toJson: _rectToJson) required this.boundingBox, required this.rawText, this.romaji, this.translation, this.contextNote, final  List<FuriganaToken>? furigana, final  List<WordEntry>? wordBreakdown, this.isCached = false}): _furigana = furigana,_wordBreakdown = wordBreakdown;
  factory _MangaBubble.fromJson(Map<String, dynamic> json) => _$MangaBubbleFromJson(json);

@override@JsonKey(fromJson: _rectFromJson, toJson: _rectToJson) final  Rect boundingBox;
@override final  String rawText;
@override final  String? romaji;
@override final  String? translation;
@override final  String? contextNote;
 final  List<FuriganaToken>? _furigana;
@override List<FuriganaToken>? get furigana {
  final value = _furigana;
  if (value == null) return null;
  if (_furigana is EqualUnmodifiableListView) return _furigana;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<WordEntry>? _wordBreakdown;
@override List<WordEntry>? get wordBreakdown {
  final value = _wordBreakdown;
  if (value == null) return null;
  if (_wordBreakdown is EqualUnmodifiableListView) return _wordBreakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  bool isCached;

/// Create a copy of MangaBubble
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MangaBubbleCopyWith<_MangaBubble> get copyWith => __$MangaBubbleCopyWithImpl<_MangaBubble>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MangaBubbleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MangaBubble&&(identical(other.boundingBox, boundingBox) || other.boundingBox == boundingBox)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&(identical(other.romaji, romaji) || other.romaji == romaji)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.contextNote, contextNote) || other.contextNote == contextNote)&&const DeepCollectionEquality().equals(other._furigana, _furigana)&&const DeepCollectionEquality().equals(other._wordBreakdown, _wordBreakdown)&&(identical(other.isCached, isCached) || other.isCached == isCached));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,boundingBox,rawText,romaji,translation,contextNote,const DeepCollectionEquality().hash(_furigana),const DeepCollectionEquality().hash(_wordBreakdown),isCached);

@override
String toString() {
  return 'MangaBubble(boundingBox: $boundingBox, rawText: $rawText, romaji: $romaji, translation: $translation, contextNote: $contextNote, furigana: $furigana, wordBreakdown: $wordBreakdown, isCached: $isCached)';
}


}

/// @nodoc
abstract mixin class _$MangaBubbleCopyWith<$Res> implements $MangaBubbleCopyWith<$Res> {
  factory _$MangaBubbleCopyWith(_MangaBubble value, $Res Function(_MangaBubble) _then) = __$MangaBubbleCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _rectFromJson, toJson: _rectToJson) Rect boundingBox, String rawText, String? romaji, String? translation, String? contextNote, List<FuriganaToken>? furigana, List<WordEntry>? wordBreakdown, bool isCached
});




}
/// @nodoc
class __$MangaBubbleCopyWithImpl<$Res>
    implements _$MangaBubbleCopyWith<$Res> {
  __$MangaBubbleCopyWithImpl(this._self, this._then);

  final _MangaBubble _self;
  final $Res Function(_MangaBubble) _then;

/// Create a copy of MangaBubble
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? boundingBox = null,Object? rawText = null,Object? romaji = freezed,Object? translation = freezed,Object? contextNote = freezed,Object? furigana = freezed,Object? wordBreakdown = freezed,Object? isCached = null,}) {
  return _then(_MangaBubble(
boundingBox: null == boundingBox ? _self.boundingBox : boundingBox // ignore: cast_nullable_to_non_nullable
as Rect,rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,romaji: freezed == romaji ? _self.romaji : romaji // ignore: cast_nullable_to_non_nullable
as String?,translation: freezed == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String?,contextNote: freezed == contextNote ? _self.contextNote : contextNote // ignore: cast_nullable_to_non_nullable
as String?,furigana: freezed == furigana ? _self._furigana : furigana // ignore: cast_nullable_to_non_nullable
as List<FuriganaToken>?,wordBreakdown: freezed == wordBreakdown ? _self._wordBreakdown : wordBreakdown // ignore: cast_nullable_to_non_nullable
as List<WordEntry>?,isCached: null == isCached ? _self.isCached : isCached // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$FuriganaToken {

 String get surface; String get reading; String? get jlptLevel; String? get meaning; String? get grammarRole;
/// Create a copy of FuriganaToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FuriganaTokenCopyWith<FuriganaToken> get copyWith => _$FuriganaTokenCopyWithImpl<FuriganaToken>(this as FuriganaToken, _$identity);

  /// Serializes this FuriganaToken to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FuriganaToken&&(identical(other.surface, surface) || other.surface == surface)&&(identical(other.reading, reading) || other.reading == reading)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.grammarRole, grammarRole) || other.grammarRole == grammarRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,surface,reading,jlptLevel,meaning,grammarRole);

@override
String toString() {
  return 'FuriganaToken(surface: $surface, reading: $reading, jlptLevel: $jlptLevel, meaning: $meaning, grammarRole: $grammarRole)';
}


}

/// @nodoc
abstract mixin class $FuriganaTokenCopyWith<$Res>  {
  factory $FuriganaTokenCopyWith(FuriganaToken value, $Res Function(FuriganaToken) _then) = _$FuriganaTokenCopyWithImpl;
@useResult
$Res call({
 String surface, String reading, String? jlptLevel, String? meaning, String? grammarRole
});




}
/// @nodoc
class _$FuriganaTokenCopyWithImpl<$Res>
    implements $FuriganaTokenCopyWith<$Res> {
  _$FuriganaTokenCopyWithImpl(this._self, this._then);

  final FuriganaToken _self;
  final $Res Function(FuriganaToken) _then;

/// Create a copy of FuriganaToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? surface = null,Object? reading = null,Object? jlptLevel = freezed,Object? meaning = freezed,Object? grammarRole = freezed,}) {
  return _then(_self.copyWith(
surface: null == surface ? _self.surface : surface // ignore: cast_nullable_to_non_nullable
as String,reading: null == reading ? _self.reading : reading // ignore: cast_nullable_to_non_nullable
as String,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,meaning: freezed == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String?,grammarRole: freezed == grammarRole ? _self.grammarRole : grammarRole // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FuriganaToken].
extension FuriganaTokenPatterns on FuriganaToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FuriganaToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FuriganaToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FuriganaToken value)  $default,){
final _that = this;
switch (_that) {
case _FuriganaToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FuriganaToken value)?  $default,){
final _that = this;
switch (_that) {
case _FuriganaToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String surface,  String reading,  String? jlptLevel,  String? meaning,  String? grammarRole)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FuriganaToken() when $default != null:
return $default(_that.surface,_that.reading,_that.jlptLevel,_that.meaning,_that.grammarRole);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String surface,  String reading,  String? jlptLevel,  String? meaning,  String? grammarRole)  $default,) {final _that = this;
switch (_that) {
case _FuriganaToken():
return $default(_that.surface,_that.reading,_that.jlptLevel,_that.meaning,_that.grammarRole);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String surface,  String reading,  String? jlptLevel,  String? meaning,  String? grammarRole)?  $default,) {final _that = this;
switch (_that) {
case _FuriganaToken() when $default != null:
return $default(_that.surface,_that.reading,_that.jlptLevel,_that.meaning,_that.grammarRole);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FuriganaToken implements FuriganaToken {
  const _FuriganaToken({required this.surface, required this.reading, this.jlptLevel, this.meaning, this.grammarRole});
  factory _FuriganaToken.fromJson(Map<String, dynamic> json) => _$FuriganaTokenFromJson(json);

@override final  String surface;
@override final  String reading;
@override final  String? jlptLevel;
@override final  String? meaning;
@override final  String? grammarRole;

/// Create a copy of FuriganaToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FuriganaTokenCopyWith<_FuriganaToken> get copyWith => __$FuriganaTokenCopyWithImpl<_FuriganaToken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FuriganaTokenToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FuriganaToken&&(identical(other.surface, surface) || other.surface == surface)&&(identical(other.reading, reading) || other.reading == reading)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.grammarRole, grammarRole) || other.grammarRole == grammarRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,surface,reading,jlptLevel,meaning,grammarRole);

@override
String toString() {
  return 'FuriganaToken(surface: $surface, reading: $reading, jlptLevel: $jlptLevel, meaning: $meaning, grammarRole: $grammarRole)';
}


}

/// @nodoc
abstract mixin class _$FuriganaTokenCopyWith<$Res> implements $FuriganaTokenCopyWith<$Res> {
  factory _$FuriganaTokenCopyWith(_FuriganaToken value, $Res Function(_FuriganaToken) _then) = __$FuriganaTokenCopyWithImpl;
@override @useResult
$Res call({
 String surface, String reading, String? jlptLevel, String? meaning, String? grammarRole
});




}
/// @nodoc
class __$FuriganaTokenCopyWithImpl<$Res>
    implements _$FuriganaTokenCopyWith<$Res> {
  __$FuriganaTokenCopyWithImpl(this._self, this._then);

  final _FuriganaToken _self;
  final $Res Function(_FuriganaToken) _then;

/// Create a copy of FuriganaToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? surface = null,Object? reading = null,Object? jlptLevel = freezed,Object? meaning = freezed,Object? grammarRole = freezed,}) {
  return _then(_FuriganaToken(
surface: null == surface ? _self.surface : surface // ignore: cast_nullable_to_non_nullable
as String,reading: null == reading ? _self.reading : reading // ignore: cast_nullable_to_non_nullable
as String,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,meaning: freezed == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String?,grammarRole: freezed == grammarRole ? _self.grammarRole : grammarRole // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WordEntry {

 String get word; String get reading; String get meaning; String? get partOfSpeech; String? get jlptLevel;
/// Create a copy of WordEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordEntryCopyWith<WordEntry> get copyWith => _$WordEntryCopyWithImpl<WordEntry>(this as WordEntry, _$identity);

  /// Serializes this WordEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WordEntry&&(identical(other.word, word) || other.word == word)&&(identical(other.reading, reading) || other.reading == reading)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.partOfSpeech, partOfSpeech) || other.partOfSpeech == partOfSpeech)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,word,reading,meaning,partOfSpeech,jlptLevel);

@override
String toString() {
  return 'WordEntry(word: $word, reading: $reading, meaning: $meaning, partOfSpeech: $partOfSpeech, jlptLevel: $jlptLevel)';
}


}

/// @nodoc
abstract mixin class $WordEntryCopyWith<$Res>  {
  factory $WordEntryCopyWith(WordEntry value, $Res Function(WordEntry) _then) = _$WordEntryCopyWithImpl;
@useResult
$Res call({
 String word, String reading, String meaning, String? partOfSpeech, String? jlptLevel
});




}
/// @nodoc
class _$WordEntryCopyWithImpl<$Res>
    implements $WordEntryCopyWith<$Res> {
  _$WordEntryCopyWithImpl(this._self, this._then);

  final WordEntry _self;
  final $Res Function(WordEntry) _then;

/// Create a copy of WordEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? word = null,Object? reading = null,Object? meaning = null,Object? partOfSpeech = freezed,Object? jlptLevel = freezed,}) {
  return _then(_self.copyWith(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,reading: null == reading ? _self.reading : reading // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,partOfSpeech: freezed == partOfSpeech ? _self.partOfSpeech : partOfSpeech // ignore: cast_nullable_to_non_nullable
as String?,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WordEntry].
extension WordEntryPatterns on WordEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WordEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WordEntry value)  $default,){
final _that = this;
switch (_that) {
case _WordEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WordEntry value)?  $default,){
final _that = this;
switch (_that) {
case _WordEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String word,  String reading,  String meaning,  String? partOfSpeech,  String? jlptLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordEntry() when $default != null:
return $default(_that.word,_that.reading,_that.meaning,_that.partOfSpeech,_that.jlptLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String word,  String reading,  String meaning,  String? partOfSpeech,  String? jlptLevel)  $default,) {final _that = this;
switch (_that) {
case _WordEntry():
return $default(_that.word,_that.reading,_that.meaning,_that.partOfSpeech,_that.jlptLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String word,  String reading,  String meaning,  String? partOfSpeech,  String? jlptLevel)?  $default,) {final _that = this;
switch (_that) {
case _WordEntry() when $default != null:
return $default(_that.word,_that.reading,_that.meaning,_that.partOfSpeech,_that.jlptLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WordEntry implements WordEntry {
  const _WordEntry({required this.word, required this.reading, required this.meaning, this.partOfSpeech, this.jlptLevel});
  factory _WordEntry.fromJson(Map<String, dynamic> json) => _$WordEntryFromJson(json);

@override final  String word;
@override final  String reading;
@override final  String meaning;
@override final  String? partOfSpeech;
@override final  String? jlptLevel;

/// Create a copy of WordEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordEntryCopyWith<_WordEntry> get copyWith => __$WordEntryCopyWithImpl<_WordEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WordEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordEntry&&(identical(other.word, word) || other.word == word)&&(identical(other.reading, reading) || other.reading == reading)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.partOfSpeech, partOfSpeech) || other.partOfSpeech == partOfSpeech)&&(identical(other.jlptLevel, jlptLevel) || other.jlptLevel == jlptLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,word,reading,meaning,partOfSpeech,jlptLevel);

@override
String toString() {
  return 'WordEntry(word: $word, reading: $reading, meaning: $meaning, partOfSpeech: $partOfSpeech, jlptLevel: $jlptLevel)';
}


}

/// @nodoc
abstract mixin class _$WordEntryCopyWith<$Res> implements $WordEntryCopyWith<$Res> {
  factory _$WordEntryCopyWith(_WordEntry value, $Res Function(_WordEntry) _then) = __$WordEntryCopyWithImpl;
@override @useResult
$Res call({
 String word, String reading, String meaning, String? partOfSpeech, String? jlptLevel
});




}
/// @nodoc
class __$WordEntryCopyWithImpl<$Res>
    implements _$WordEntryCopyWith<$Res> {
  __$WordEntryCopyWithImpl(this._self, this._then);

  final _WordEntry _self;
  final $Res Function(_WordEntry) _then;

/// Create a copy of WordEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? word = null,Object? reading = null,Object? meaning = null,Object? partOfSpeech = freezed,Object? jlptLevel = freezed,}) {
  return _then(_WordEntry(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,reading: null == reading ? _self.reading : reading // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,partOfSpeech: freezed == partOfSpeech ? _self.partOfSpeech : partOfSpeech // ignore: cast_nullable_to_non_nullable
as String?,jlptLevel: freezed == jlptLevel ? _self.jlptLevel : jlptLevel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
