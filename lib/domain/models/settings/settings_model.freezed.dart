// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingsModel {

 String? get openRouterApiKey; String? get geminiApiKey; String? get nvidiaApiKey; String? get groqApiKey; String get aiProvider; String get aiModel; String get nvidiaModel; String get geminiModel; bool get useLocalModel; bool get soundEnabled; String get aiBaseUrl; String get openRouterBaseUrl;// TTS Engine selection
 String get ttsEngine;// "kokoro" | "cosyvoice" | "system"
// Kokoro TTS settings
 String get kokoroApiUrl;// e.g. "http://192.168.1.x:8880"
 String get kokoroVoice;// "jf_alpha" | "jm_kumo"
 double get kokoroSpeed; String get kokoroModel;
/// Create a copy of SettingsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsModelCopyWith<SettingsModel> get copyWith => _$SettingsModelCopyWithImpl<SettingsModel>(this as SettingsModel, _$identity);

  /// Serializes this SettingsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsModel&&(identical(other.openRouterApiKey, openRouterApiKey) || other.openRouterApiKey == openRouterApiKey)&&(identical(other.geminiApiKey, geminiApiKey) || other.geminiApiKey == geminiApiKey)&&(identical(other.nvidiaApiKey, nvidiaApiKey) || other.nvidiaApiKey == nvidiaApiKey)&&(identical(other.groqApiKey, groqApiKey) || other.groqApiKey == groqApiKey)&&(identical(other.aiProvider, aiProvider) || other.aiProvider == aiProvider)&&(identical(other.aiModel, aiModel) || other.aiModel == aiModel)&&(identical(other.nvidiaModel, nvidiaModel) || other.nvidiaModel == nvidiaModel)&&(identical(other.geminiModel, geminiModel) || other.geminiModel == geminiModel)&&(identical(other.useLocalModel, useLocalModel) || other.useLocalModel == useLocalModel)&&(identical(other.soundEnabled, soundEnabled) || other.soundEnabled == soundEnabled)&&(identical(other.aiBaseUrl, aiBaseUrl) || other.aiBaseUrl == aiBaseUrl)&&(identical(other.openRouterBaseUrl, openRouterBaseUrl) || other.openRouterBaseUrl == openRouterBaseUrl)&&(identical(other.ttsEngine, ttsEngine) || other.ttsEngine == ttsEngine)&&(identical(other.kokoroApiUrl, kokoroApiUrl) || other.kokoroApiUrl == kokoroApiUrl)&&(identical(other.kokoroVoice, kokoroVoice) || other.kokoroVoice == kokoroVoice)&&(identical(other.kokoroSpeed, kokoroSpeed) || other.kokoroSpeed == kokoroSpeed)&&(identical(other.kokoroModel, kokoroModel) || other.kokoroModel == kokoroModel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,openRouterApiKey,geminiApiKey,nvidiaApiKey,groqApiKey,aiProvider,aiModel,nvidiaModel,geminiModel,useLocalModel,soundEnabled,aiBaseUrl,openRouterBaseUrl,ttsEngine,kokoroApiUrl,kokoroVoice,kokoroSpeed,kokoroModel);

@override
String toString() {
  return 'SettingsModel(openRouterApiKey: $openRouterApiKey, geminiApiKey: $geminiApiKey, nvidiaApiKey: $nvidiaApiKey, groqApiKey: $groqApiKey, aiProvider: $aiProvider, aiModel: $aiModel, nvidiaModel: $nvidiaModel, geminiModel: $geminiModel, useLocalModel: $useLocalModel, soundEnabled: $soundEnabled, aiBaseUrl: $aiBaseUrl, openRouterBaseUrl: $openRouterBaseUrl, ttsEngine: $ttsEngine, kokoroApiUrl: $kokoroApiUrl, kokoroVoice: $kokoroVoice, kokoroSpeed: $kokoroSpeed, kokoroModel: $kokoroModel)';
}


}

/// @nodoc
abstract mixin class $SettingsModelCopyWith<$Res>  {
  factory $SettingsModelCopyWith(SettingsModel value, $Res Function(SettingsModel) _then) = _$SettingsModelCopyWithImpl;
@useResult
$Res call({
 String? openRouterApiKey, String? geminiApiKey, String? nvidiaApiKey, String? groqApiKey, String aiProvider, String aiModel, String nvidiaModel, String geminiModel, bool useLocalModel, bool soundEnabled, String aiBaseUrl, String openRouterBaseUrl, String ttsEngine, String kokoroApiUrl, String kokoroVoice, double kokoroSpeed, String kokoroModel
});




}
/// @nodoc
class _$SettingsModelCopyWithImpl<$Res>
    implements $SettingsModelCopyWith<$Res> {
  _$SettingsModelCopyWithImpl(this._self, this._then);

  final SettingsModel _self;
  final $Res Function(SettingsModel) _then;

/// Create a copy of SettingsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? openRouterApiKey = freezed,Object? geminiApiKey = freezed,Object? nvidiaApiKey = freezed,Object? groqApiKey = freezed,Object? aiProvider = null,Object? aiModel = null,Object? nvidiaModel = null,Object? geminiModel = null,Object? useLocalModel = null,Object? soundEnabled = null,Object? aiBaseUrl = null,Object? openRouterBaseUrl = null,Object? ttsEngine = null,Object? kokoroApiUrl = null,Object? kokoroVoice = null,Object? kokoroSpeed = null,Object? kokoroModel = null,}) {
  return _then(_self.copyWith(
openRouterApiKey: freezed == openRouterApiKey ? _self.openRouterApiKey : openRouterApiKey // ignore: cast_nullable_to_non_nullable
as String?,geminiApiKey: freezed == geminiApiKey ? _self.geminiApiKey : geminiApiKey // ignore: cast_nullable_to_non_nullable
as String?,nvidiaApiKey: freezed == nvidiaApiKey ? _self.nvidiaApiKey : nvidiaApiKey // ignore: cast_nullable_to_non_nullable
as String?,groqApiKey: freezed == groqApiKey ? _self.groqApiKey : groqApiKey // ignore: cast_nullable_to_non_nullable
as String?,aiProvider: null == aiProvider ? _self.aiProvider : aiProvider // ignore: cast_nullable_to_non_nullable
as String,aiModel: null == aiModel ? _self.aiModel : aiModel // ignore: cast_nullable_to_non_nullable
as String,nvidiaModel: null == nvidiaModel ? _self.nvidiaModel : nvidiaModel // ignore: cast_nullable_to_non_nullable
as String,geminiModel: null == geminiModel ? _self.geminiModel : geminiModel // ignore: cast_nullable_to_non_nullable
as String,useLocalModel: null == useLocalModel ? _self.useLocalModel : useLocalModel // ignore: cast_nullable_to_non_nullable
as bool,soundEnabled: null == soundEnabled ? _self.soundEnabled : soundEnabled // ignore: cast_nullable_to_non_nullable
as bool,aiBaseUrl: null == aiBaseUrl ? _self.aiBaseUrl : aiBaseUrl // ignore: cast_nullable_to_non_nullable
as String,openRouterBaseUrl: null == openRouterBaseUrl ? _self.openRouterBaseUrl : openRouterBaseUrl // ignore: cast_nullable_to_non_nullable
as String,ttsEngine: null == ttsEngine ? _self.ttsEngine : ttsEngine // ignore: cast_nullable_to_non_nullable
as String,kokoroApiUrl: null == kokoroApiUrl ? _self.kokoroApiUrl : kokoroApiUrl // ignore: cast_nullable_to_non_nullable
as String,kokoroVoice: null == kokoroVoice ? _self.kokoroVoice : kokoroVoice // ignore: cast_nullable_to_non_nullable
as String,kokoroSpeed: null == kokoroSpeed ? _self.kokoroSpeed : kokoroSpeed // ignore: cast_nullable_to_non_nullable
as double,kokoroModel: null == kokoroModel ? _self.kokoroModel : kokoroModel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingsModel].
extension SettingsModelPatterns on SettingsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsModel value)  $default,){
final _that = this;
switch (_that) {
case _SettingsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsModel value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? openRouterApiKey,  String? geminiApiKey,  String? nvidiaApiKey,  String? groqApiKey,  String aiProvider,  String aiModel,  String nvidiaModel,  String geminiModel,  bool useLocalModel,  bool soundEnabled,  String aiBaseUrl,  String openRouterBaseUrl,  String ttsEngine,  String kokoroApiUrl,  String kokoroVoice,  double kokoroSpeed,  String kokoroModel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsModel() when $default != null:
return $default(_that.openRouterApiKey,_that.geminiApiKey,_that.nvidiaApiKey,_that.groqApiKey,_that.aiProvider,_that.aiModel,_that.nvidiaModel,_that.geminiModel,_that.useLocalModel,_that.soundEnabled,_that.aiBaseUrl,_that.openRouterBaseUrl,_that.ttsEngine,_that.kokoroApiUrl,_that.kokoroVoice,_that.kokoroSpeed,_that.kokoroModel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? openRouterApiKey,  String? geminiApiKey,  String? nvidiaApiKey,  String? groqApiKey,  String aiProvider,  String aiModel,  String nvidiaModel,  String geminiModel,  bool useLocalModel,  bool soundEnabled,  String aiBaseUrl,  String openRouterBaseUrl,  String ttsEngine,  String kokoroApiUrl,  String kokoroVoice,  double kokoroSpeed,  String kokoroModel)  $default,) {final _that = this;
switch (_that) {
case _SettingsModel():
return $default(_that.openRouterApiKey,_that.geminiApiKey,_that.nvidiaApiKey,_that.groqApiKey,_that.aiProvider,_that.aiModel,_that.nvidiaModel,_that.geminiModel,_that.useLocalModel,_that.soundEnabled,_that.aiBaseUrl,_that.openRouterBaseUrl,_that.ttsEngine,_that.kokoroApiUrl,_that.kokoroVoice,_that.kokoroSpeed,_that.kokoroModel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? openRouterApiKey,  String? geminiApiKey,  String? nvidiaApiKey,  String? groqApiKey,  String aiProvider,  String aiModel,  String nvidiaModel,  String geminiModel,  bool useLocalModel,  bool soundEnabled,  String aiBaseUrl,  String openRouterBaseUrl,  String ttsEngine,  String kokoroApiUrl,  String kokoroVoice,  double kokoroSpeed,  String kokoroModel)?  $default,) {final _that = this;
switch (_that) {
case _SettingsModel() when $default != null:
return $default(_that.openRouterApiKey,_that.geminiApiKey,_that.nvidiaApiKey,_that.groqApiKey,_that.aiProvider,_that.aiModel,_that.nvidiaModel,_that.geminiModel,_that.useLocalModel,_that.soundEnabled,_that.aiBaseUrl,_that.openRouterBaseUrl,_that.ttsEngine,_that.kokoroApiUrl,_that.kokoroVoice,_that.kokoroSpeed,_that.kokoroModel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettingsModel implements SettingsModel {
  const _SettingsModel({this.openRouterApiKey, this.geminiApiKey, this.nvidiaApiKey, this.groqApiKey, this.aiProvider = 'openrouter', this.aiModel = 'gpt-4o-mini', this.nvidiaModel = '', this.geminiModel = 'gemini-2.0-flash', this.useLocalModel = true, this.soundEnabled = true, this.aiBaseUrl = 'https://openrouter.ai/api/v1', this.openRouterBaseUrl = 'https://openrouter.ai/api/v1', this.ttsEngine = 'kokoro', this.kokoroApiUrl = '', this.kokoroVoice = 'jf_alpha', this.kokoroSpeed = 1.0, this.kokoroModel = 'model_quantized.onnx'});
  factory _SettingsModel.fromJson(Map<String, dynamic> json) => _$SettingsModelFromJson(json);

@override final  String? openRouterApiKey;
@override final  String? geminiApiKey;
@override final  String? nvidiaApiKey;
@override final  String? groqApiKey;
@override@JsonKey() final  String aiProvider;
@override@JsonKey() final  String aiModel;
@override@JsonKey() final  String nvidiaModel;
@override@JsonKey() final  String geminiModel;
@override@JsonKey() final  bool useLocalModel;
@override@JsonKey() final  bool soundEnabled;
@override@JsonKey() final  String aiBaseUrl;
@override@JsonKey() final  String openRouterBaseUrl;
// TTS Engine selection
@override@JsonKey() final  String ttsEngine;
// "kokoro" | "cosyvoice" | "system"
// Kokoro TTS settings
@override@JsonKey() final  String kokoroApiUrl;
// e.g. "http://192.168.1.x:8880"
@override@JsonKey() final  String kokoroVoice;
// "jf_alpha" | "jm_kumo"
@override@JsonKey() final  double kokoroSpeed;
@override@JsonKey() final  String kokoroModel;

/// Create a copy of SettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsModelCopyWith<_SettingsModel> get copyWith => __$SettingsModelCopyWithImpl<_SettingsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettingsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsModel&&(identical(other.openRouterApiKey, openRouterApiKey) || other.openRouterApiKey == openRouterApiKey)&&(identical(other.geminiApiKey, geminiApiKey) || other.geminiApiKey == geminiApiKey)&&(identical(other.nvidiaApiKey, nvidiaApiKey) || other.nvidiaApiKey == nvidiaApiKey)&&(identical(other.groqApiKey, groqApiKey) || other.groqApiKey == groqApiKey)&&(identical(other.aiProvider, aiProvider) || other.aiProvider == aiProvider)&&(identical(other.aiModel, aiModel) || other.aiModel == aiModel)&&(identical(other.nvidiaModel, nvidiaModel) || other.nvidiaModel == nvidiaModel)&&(identical(other.geminiModel, geminiModel) || other.geminiModel == geminiModel)&&(identical(other.useLocalModel, useLocalModel) || other.useLocalModel == useLocalModel)&&(identical(other.soundEnabled, soundEnabled) || other.soundEnabled == soundEnabled)&&(identical(other.aiBaseUrl, aiBaseUrl) || other.aiBaseUrl == aiBaseUrl)&&(identical(other.openRouterBaseUrl, openRouterBaseUrl) || other.openRouterBaseUrl == openRouterBaseUrl)&&(identical(other.ttsEngine, ttsEngine) || other.ttsEngine == ttsEngine)&&(identical(other.kokoroApiUrl, kokoroApiUrl) || other.kokoroApiUrl == kokoroApiUrl)&&(identical(other.kokoroVoice, kokoroVoice) || other.kokoroVoice == kokoroVoice)&&(identical(other.kokoroSpeed, kokoroSpeed) || other.kokoroSpeed == kokoroSpeed)&&(identical(other.kokoroModel, kokoroModel) || other.kokoroModel == kokoroModel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,openRouterApiKey,geminiApiKey,nvidiaApiKey,groqApiKey,aiProvider,aiModel,nvidiaModel,geminiModel,useLocalModel,soundEnabled,aiBaseUrl,openRouterBaseUrl,ttsEngine,kokoroApiUrl,kokoroVoice,kokoroSpeed,kokoroModel);

@override
String toString() {
  return 'SettingsModel(openRouterApiKey: $openRouterApiKey, geminiApiKey: $geminiApiKey, nvidiaApiKey: $nvidiaApiKey, groqApiKey: $groqApiKey, aiProvider: $aiProvider, aiModel: $aiModel, nvidiaModel: $nvidiaModel, geminiModel: $geminiModel, useLocalModel: $useLocalModel, soundEnabled: $soundEnabled, aiBaseUrl: $aiBaseUrl, openRouterBaseUrl: $openRouterBaseUrl, ttsEngine: $ttsEngine, kokoroApiUrl: $kokoroApiUrl, kokoroVoice: $kokoroVoice, kokoroSpeed: $kokoroSpeed, kokoroModel: $kokoroModel)';
}


}

/// @nodoc
abstract mixin class _$SettingsModelCopyWith<$Res> implements $SettingsModelCopyWith<$Res> {
  factory _$SettingsModelCopyWith(_SettingsModel value, $Res Function(_SettingsModel) _then) = __$SettingsModelCopyWithImpl;
@override @useResult
$Res call({
 String? openRouterApiKey, String? geminiApiKey, String? nvidiaApiKey, String? groqApiKey, String aiProvider, String aiModel, String nvidiaModel, String geminiModel, bool useLocalModel, bool soundEnabled, String aiBaseUrl, String openRouterBaseUrl, String ttsEngine, String kokoroApiUrl, String kokoroVoice, double kokoroSpeed, String kokoroModel
});




}
/// @nodoc
class __$SettingsModelCopyWithImpl<$Res>
    implements _$SettingsModelCopyWith<$Res> {
  __$SettingsModelCopyWithImpl(this._self, this._then);

  final _SettingsModel _self;
  final $Res Function(_SettingsModel) _then;

/// Create a copy of SettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? openRouterApiKey = freezed,Object? geminiApiKey = freezed,Object? nvidiaApiKey = freezed,Object? groqApiKey = freezed,Object? aiProvider = null,Object? aiModel = null,Object? nvidiaModel = null,Object? geminiModel = null,Object? useLocalModel = null,Object? soundEnabled = null,Object? aiBaseUrl = null,Object? openRouterBaseUrl = null,Object? ttsEngine = null,Object? kokoroApiUrl = null,Object? kokoroVoice = null,Object? kokoroSpeed = null,Object? kokoroModel = null,}) {
  return _then(_SettingsModel(
openRouterApiKey: freezed == openRouterApiKey ? _self.openRouterApiKey : openRouterApiKey // ignore: cast_nullable_to_non_nullable
as String?,geminiApiKey: freezed == geminiApiKey ? _self.geminiApiKey : geminiApiKey // ignore: cast_nullable_to_non_nullable
as String?,nvidiaApiKey: freezed == nvidiaApiKey ? _self.nvidiaApiKey : nvidiaApiKey // ignore: cast_nullable_to_non_nullable
as String?,groqApiKey: freezed == groqApiKey ? _self.groqApiKey : groqApiKey // ignore: cast_nullable_to_non_nullable
as String?,aiProvider: null == aiProvider ? _self.aiProvider : aiProvider // ignore: cast_nullable_to_non_nullable
as String,aiModel: null == aiModel ? _self.aiModel : aiModel // ignore: cast_nullable_to_non_nullable
as String,nvidiaModel: null == nvidiaModel ? _self.nvidiaModel : nvidiaModel // ignore: cast_nullable_to_non_nullable
as String,geminiModel: null == geminiModel ? _self.geminiModel : geminiModel // ignore: cast_nullable_to_non_nullable
as String,useLocalModel: null == useLocalModel ? _self.useLocalModel : useLocalModel // ignore: cast_nullable_to_non_nullable
as bool,soundEnabled: null == soundEnabled ? _self.soundEnabled : soundEnabled // ignore: cast_nullable_to_non_nullable
as bool,aiBaseUrl: null == aiBaseUrl ? _self.aiBaseUrl : aiBaseUrl // ignore: cast_nullable_to_non_nullable
as String,openRouterBaseUrl: null == openRouterBaseUrl ? _self.openRouterBaseUrl : openRouterBaseUrl // ignore: cast_nullable_to_non_nullable
as String,ttsEngine: null == ttsEngine ? _self.ttsEngine : ttsEngine // ignore: cast_nullable_to_non_nullable
as String,kokoroApiUrl: null == kokoroApiUrl ? _self.kokoroApiUrl : kokoroApiUrl // ignore: cast_nullable_to_non_nullable
as String,kokoroVoice: null == kokoroVoice ? _self.kokoroVoice : kokoroVoice // ignore: cast_nullable_to_non_nullable
as String,kokoroSpeed: null == kokoroSpeed ? _self.kokoroSpeed : kokoroSpeed // ignore: cast_nullable_to_non_nullable
as double,kokoroModel: null == kokoroModel ? _self.kokoroModel : kokoroModel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
