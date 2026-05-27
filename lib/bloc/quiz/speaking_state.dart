import 'package:freezed_annotation/freezed_annotation.dart';

part 'speaking_state.freezed.dart';

@freezed
abstract class SpeakingState with _$SpeakingState {
  const SpeakingState._();

  const factory SpeakingState.initial({
    required String targetWord,
    required String targetKana,
    required String targetRomaji,
  }) = Initial;
  
  const factory SpeakingState.listening({
    required String targetWord,
    required String targetKana,
    required String targetRomaji,
    required String currentRecognizedText,
  }) = Listening;
  
  const factory SpeakingState.success({
    required String targetWord,
    required String targetKana,
    required String targetRomaji,
    required String recognizedText,
  }) = Success;
  
  const factory SpeakingState.failed({
    required String targetWord,
    required String targetKana,
    required String targetRomaji,
    required String recognizedText,
  }) = Failed;
  
  const factory SpeakingState.error({
    required String targetWord,
    required String targetKana,
    required String targetRomaji,
    required String errorMessage,
  }) = Error;
}
