// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dictionary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DictionaryEntry {

 String get kanji; String get level; String get meaning;@JsonKey(name: 'meaning_id') String get meaningId;@JsonKey(name: 'on_yomi') String get onYomi;@JsonKey(name: 'kun_yomi') String get kunYomi;@JsonKey(name: 'mnemonic_scene') String get mnemonicScene;@JsonKey(name: 'example_words') List<String>? get exampleWords; Radical? get radical; List<KanjiComponent>? get components; bool get isFavorite;
/// Create a copy of DictionaryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DictionaryEntryCopyWith<DictionaryEntry> get copyWith => _$DictionaryEntryCopyWithImpl<DictionaryEntry>(this as DictionaryEntry, _$identity);

  /// Serializes this DictionaryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DictionaryEntry&&(identical(other.kanji, kanji) || other.kanji == kanji)&&(identical(other.level, level) || other.level == level)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.meaningId, meaningId) || other.meaningId == meaningId)&&(identical(other.onYomi, onYomi) || other.onYomi == onYomi)&&(identical(other.kunYomi, kunYomi) || other.kunYomi == kunYomi)&&(identical(other.mnemonicScene, mnemonicScene) || other.mnemonicScene == mnemonicScene)&&const DeepCollectionEquality().equals(other.exampleWords, exampleWords)&&(identical(other.radical, radical) || other.radical == radical)&&const DeepCollectionEquality().equals(other.components, components)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kanji,level,meaning,meaningId,onYomi,kunYomi,mnemonicScene,const DeepCollectionEquality().hash(exampleWords),radical,const DeepCollectionEquality().hash(components),isFavorite);

@override
String toString() {
  return 'DictionaryEntry(kanji: $kanji, level: $level, meaning: $meaning, meaningId: $meaningId, onYomi: $onYomi, kunYomi: $kunYomi, mnemonicScene: $mnemonicScene, exampleWords: $exampleWords, radical: $radical, components: $components, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class $DictionaryEntryCopyWith<$Res>  {
  factory $DictionaryEntryCopyWith(DictionaryEntry value, $Res Function(DictionaryEntry) _then) = _$DictionaryEntryCopyWithImpl;
@useResult
$Res call({
 String kanji, String level, String meaning,@JsonKey(name: 'meaning_id') String meaningId,@JsonKey(name: 'on_yomi') String onYomi,@JsonKey(name: 'kun_yomi') String kunYomi,@JsonKey(name: 'mnemonic_scene') String mnemonicScene,@JsonKey(name: 'example_words') List<String>? exampleWords, Radical? radical, List<KanjiComponent>? components, bool isFavorite
});


$RadicalCopyWith<$Res>? get radical;

}
/// @nodoc
class _$DictionaryEntryCopyWithImpl<$Res>
    implements $DictionaryEntryCopyWith<$Res> {
  _$DictionaryEntryCopyWithImpl(this._self, this._then);

  final DictionaryEntry _self;
  final $Res Function(DictionaryEntry) _then;

/// Create a copy of DictionaryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kanji = null,Object? level = null,Object? meaning = null,Object? meaningId = null,Object? onYomi = null,Object? kunYomi = null,Object? mnemonicScene = null,Object? exampleWords = freezed,Object? radical = freezed,Object? components = freezed,Object? isFavorite = null,}) {
  return _then(_self.copyWith(
kanji: null == kanji ? _self.kanji : kanji // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,meaningId: null == meaningId ? _self.meaningId : meaningId // ignore: cast_nullable_to_non_nullable
as String,onYomi: null == onYomi ? _self.onYomi : onYomi // ignore: cast_nullable_to_non_nullable
as String,kunYomi: null == kunYomi ? _self.kunYomi : kunYomi // ignore: cast_nullable_to_non_nullable
as String,mnemonicScene: null == mnemonicScene ? _self.mnemonicScene : mnemonicScene // ignore: cast_nullable_to_non_nullable
as String,exampleWords: freezed == exampleWords ? _self.exampleWords : exampleWords // ignore: cast_nullable_to_non_nullable
as List<String>?,radical: freezed == radical ? _self.radical : radical // ignore: cast_nullable_to_non_nullable
as Radical?,components: freezed == components ? _self.components : components // ignore: cast_nullable_to_non_nullable
as List<KanjiComponent>?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of DictionaryEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RadicalCopyWith<$Res>? get radical {
    if (_self.radical == null) {
    return null;
  }

  return $RadicalCopyWith<$Res>(_self.radical!, (value) {
    return _then(_self.copyWith(radical: value));
  });
}
}


/// Adds pattern-matching-related methods to [DictionaryEntry].
extension DictionaryEntryPatterns on DictionaryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DictionaryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DictionaryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DictionaryEntry value)  $default,){
final _that = this;
switch (_that) {
case _DictionaryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DictionaryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _DictionaryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kanji,  String level,  String meaning, @JsonKey(name: 'meaning_id')  String meaningId, @JsonKey(name: 'on_yomi')  String onYomi, @JsonKey(name: 'kun_yomi')  String kunYomi, @JsonKey(name: 'mnemonic_scene')  String mnemonicScene, @JsonKey(name: 'example_words')  List<String>? exampleWords,  Radical? radical,  List<KanjiComponent>? components,  bool isFavorite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DictionaryEntry() when $default != null:
return $default(_that.kanji,_that.level,_that.meaning,_that.meaningId,_that.onYomi,_that.kunYomi,_that.mnemonicScene,_that.exampleWords,_that.radical,_that.components,_that.isFavorite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kanji,  String level,  String meaning, @JsonKey(name: 'meaning_id')  String meaningId, @JsonKey(name: 'on_yomi')  String onYomi, @JsonKey(name: 'kun_yomi')  String kunYomi, @JsonKey(name: 'mnemonic_scene')  String mnemonicScene, @JsonKey(name: 'example_words')  List<String>? exampleWords,  Radical? radical,  List<KanjiComponent>? components,  bool isFavorite)  $default,) {final _that = this;
switch (_that) {
case _DictionaryEntry():
return $default(_that.kanji,_that.level,_that.meaning,_that.meaningId,_that.onYomi,_that.kunYomi,_that.mnemonicScene,_that.exampleWords,_that.radical,_that.components,_that.isFavorite);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kanji,  String level,  String meaning, @JsonKey(name: 'meaning_id')  String meaningId, @JsonKey(name: 'on_yomi')  String onYomi, @JsonKey(name: 'kun_yomi')  String kunYomi, @JsonKey(name: 'mnemonic_scene')  String mnemonicScene, @JsonKey(name: 'example_words')  List<String>? exampleWords,  Radical? radical,  List<KanjiComponent>? components,  bool isFavorite)?  $default,) {final _that = this;
switch (_that) {
case _DictionaryEntry() when $default != null:
return $default(_that.kanji,_that.level,_that.meaning,_that.meaningId,_that.onYomi,_that.kunYomi,_that.mnemonicScene,_that.exampleWords,_that.radical,_that.components,_that.isFavorite);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DictionaryEntry implements DictionaryEntry {
  const _DictionaryEntry({required this.kanji, required this.level, required this.meaning, @JsonKey(name: 'meaning_id') required this.meaningId, @JsonKey(name: 'on_yomi') required this.onYomi, @JsonKey(name: 'kun_yomi') required this.kunYomi, @JsonKey(name: 'mnemonic_scene') required this.mnemonicScene, @JsonKey(name: 'example_words') final  List<String>? exampleWords, this.radical, final  List<KanjiComponent>? components, this.isFavorite = false}): _exampleWords = exampleWords,_components = components;
  factory _DictionaryEntry.fromJson(Map<String, dynamic> json) => _$DictionaryEntryFromJson(json);

@override final  String kanji;
@override final  String level;
@override final  String meaning;
@override@JsonKey(name: 'meaning_id') final  String meaningId;
@override@JsonKey(name: 'on_yomi') final  String onYomi;
@override@JsonKey(name: 'kun_yomi') final  String kunYomi;
@override@JsonKey(name: 'mnemonic_scene') final  String mnemonicScene;
 final  List<String>? _exampleWords;
@override@JsonKey(name: 'example_words') List<String>? get exampleWords {
  final value = _exampleWords;
  if (value == null) return null;
  if (_exampleWords is EqualUnmodifiableListView) return _exampleWords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  Radical? radical;
 final  List<KanjiComponent>? _components;
@override List<KanjiComponent>? get components {
  final value = _components;
  if (value == null) return null;
  if (_components is EqualUnmodifiableListView) return _components;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  bool isFavorite;

/// Create a copy of DictionaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DictionaryEntryCopyWith<_DictionaryEntry> get copyWith => __$DictionaryEntryCopyWithImpl<_DictionaryEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DictionaryEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DictionaryEntry&&(identical(other.kanji, kanji) || other.kanji == kanji)&&(identical(other.level, level) || other.level == level)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.meaningId, meaningId) || other.meaningId == meaningId)&&(identical(other.onYomi, onYomi) || other.onYomi == onYomi)&&(identical(other.kunYomi, kunYomi) || other.kunYomi == kunYomi)&&(identical(other.mnemonicScene, mnemonicScene) || other.mnemonicScene == mnemonicScene)&&const DeepCollectionEquality().equals(other._exampleWords, _exampleWords)&&(identical(other.radical, radical) || other.radical == radical)&&const DeepCollectionEquality().equals(other._components, _components)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kanji,level,meaning,meaningId,onYomi,kunYomi,mnemonicScene,const DeepCollectionEquality().hash(_exampleWords),radical,const DeepCollectionEquality().hash(_components),isFavorite);

@override
String toString() {
  return 'DictionaryEntry(kanji: $kanji, level: $level, meaning: $meaning, meaningId: $meaningId, onYomi: $onYomi, kunYomi: $kunYomi, mnemonicScene: $mnemonicScene, exampleWords: $exampleWords, radical: $radical, components: $components, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class _$DictionaryEntryCopyWith<$Res> implements $DictionaryEntryCopyWith<$Res> {
  factory _$DictionaryEntryCopyWith(_DictionaryEntry value, $Res Function(_DictionaryEntry) _then) = __$DictionaryEntryCopyWithImpl;
@override @useResult
$Res call({
 String kanji, String level, String meaning,@JsonKey(name: 'meaning_id') String meaningId,@JsonKey(name: 'on_yomi') String onYomi,@JsonKey(name: 'kun_yomi') String kunYomi,@JsonKey(name: 'mnemonic_scene') String mnemonicScene,@JsonKey(name: 'example_words') List<String>? exampleWords, Radical? radical, List<KanjiComponent>? components, bool isFavorite
});


@override $RadicalCopyWith<$Res>? get radical;

}
/// @nodoc
class __$DictionaryEntryCopyWithImpl<$Res>
    implements _$DictionaryEntryCopyWith<$Res> {
  __$DictionaryEntryCopyWithImpl(this._self, this._then);

  final _DictionaryEntry _self;
  final $Res Function(_DictionaryEntry) _then;

/// Create a copy of DictionaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kanji = null,Object? level = null,Object? meaning = null,Object? meaningId = null,Object? onYomi = null,Object? kunYomi = null,Object? mnemonicScene = null,Object? exampleWords = freezed,Object? radical = freezed,Object? components = freezed,Object? isFavorite = null,}) {
  return _then(_DictionaryEntry(
kanji: null == kanji ? _self.kanji : kanji // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,meaningId: null == meaningId ? _self.meaningId : meaningId // ignore: cast_nullable_to_non_nullable
as String,onYomi: null == onYomi ? _self.onYomi : onYomi // ignore: cast_nullable_to_non_nullable
as String,kunYomi: null == kunYomi ? _self.kunYomi : kunYomi // ignore: cast_nullable_to_non_nullable
as String,mnemonicScene: null == mnemonicScene ? _self.mnemonicScene : mnemonicScene // ignore: cast_nullable_to_non_nullable
as String,exampleWords: freezed == exampleWords ? _self._exampleWords : exampleWords // ignore: cast_nullable_to_non_nullable
as List<String>?,radical: freezed == radical ? _self.radical : radical // ignore: cast_nullable_to_non_nullable
as Radical?,components: freezed == components ? _self._components : components // ignore: cast_nullable_to_non_nullable
as List<KanjiComponent>?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DictionaryEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RadicalCopyWith<$Res>? get radical {
    if (_self.radical == null) {
    return null;
  }

  return $RadicalCopyWith<$Res>(_self.radical!, (value) {
    return _then(_self.copyWith(radical: value));
  });
}
}

// dart format on
