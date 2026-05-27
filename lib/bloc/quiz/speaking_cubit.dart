import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/quiz/speaking_state.dart';
import 'package:my_japan_tools/domain/repositories/dictionary/dictionary_repository.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/stt_local_datasource.dart';
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';
import 'package:my_japan_tools/utils/japanese/romaji_matcher.dart';
import 'dart:math';

class SpeakingCubit extends Cubit<SpeakingState> {
  final SttLocalDatasource _sttDatasource;
  final DictionaryRepository _dictionaryRepository;
  final TtsRepository _ttsRepository;
  
  SpeakingCubit(
    this._sttDatasource, 
    this._dictionaryRepository,
    this._ttsRepository,
  ) : super(const SpeakingState.initial(
    targetWord: '',
    targetKana: '',
    targetRomaji: '',
  ));

  Future<void> loadNextRandom() async {
    try {
      final vocabs = await _dictionaryRepository.getVocabularies();
      if (vocabs.isEmpty) {
        emit(SpeakingState.error(
          targetWord: state.targetWord, 
          targetKana: state.targetKana,
          targetRomaji: state.targetRomaji, 
          errorMessage: "No vocabulary data found."
        ));
        return;
      }
      
      final random = Random();
      final vocab = vocabs[random.nextInt(vocabs.length)];
      
      loadTarget(vocab.kanji ?? vocab.kana, vocab.kana, vocab.romaji);
    } catch (e) {
      emit(SpeakingState.error(
        targetWord: state.targetWord, 
        targetKana: state.targetKana,
        targetRomaji: state.targetRomaji, 
        errorMessage: e.toString()
      ));
    }
  }

  Future<void> loadTarget(String targetWord, String targetKana, String targetRomaji) async {
    // Stop any ongoing listening just in case
    if (_sttDatasource.isListening) {
      await _sttDatasource.stop();
    }
    emit(SpeakingState.initial(
      targetWord: targetWord, 
      targetKana: targetKana, 
      targetRomaji: targetRomaji
    ));
  }

  Future<void> startListening() async {
    final currentState = state;
    final String targetWord = currentState.targetWord;
    final String targetKana = currentState.targetKana;
    final String targetRomaji = currentState.targetRomaji;

    emit(SpeakingState.listening(
      targetWord: targetWord,
      targetKana: targetKana,
      targetRomaji: targetRomaji,
      currentRecognizedText: 'Listening...',
    ));

    try {
      final isAvailable = await _sttDatasource.init();
      if (!isAvailable) {
        emit(SpeakingState.error(
          targetWord: targetWord,
          targetKana: targetKana,
          targetRomaji: targetRomaji,
          errorMessage: 'Speech recognition is not available or permission denied.',
        ));
        return;
      }

      await _sttDatasource.listen(
        onResult: (text) {
          if (isClosed) return;
          
          if (text.trim().isNotEmpty) {
            _handleSpeechResult(text, targetWord, targetKana, targetRomaji);
          }
        },
      );
    } catch (e) {
      if (!isClosed) {
        emit(SpeakingState.error(
          targetWord: targetWord,
          targetKana: targetKana,
          targetRomaji: targetRomaji,
          errorMessage: e.toString(),
        ));
      }
    }
  }

  void _handleSpeechResult(String recognizedText, String targetWord, String targetKana, String targetRomaji) async {
    if (isClosed || state is Success) return;

    // Check match against Kanji, Kana, or Romaji
    bool isMatch = RomajiMatcher.isMatch(recognizedText, targetWord) || 
                   RomajiMatcher.isMatch(recognizedText, targetKana) ||
                   RomajiMatcher.isMatch(recognizedText, targetRomaji);
    
    if (isMatch) {
      await _sttDatasource.stop();
      if (isClosed) return;
      
      emit(SpeakingState.success(
        targetWord: targetWord,
        targetKana: targetKana,
        targetRomaji: targetRomaji,
        recognizedText: recognizedText,
      ));
      
      // Speak the correct word after success
      _ttsRepository.speak(targetWord);
    } else {
      emit(SpeakingState.listening(
        targetWord: targetWord,
        targetKana: targetKana,
        targetRomaji: targetRomaji,
        currentRecognizedText: recognizedText,
      ));
    }
  }

  Future<void> stopListening() async {
    await _sttDatasource.stop();
    final currentState = state;
    if (currentState is! Success && currentState is! Failed && currentState is! Error) {
      String lastText = '';
      if (currentState is Listening) {
          lastText = currentState.currentRecognizedText;
          
          // Show checking state to inform user it's processing
          if (lastText.isNotEmpty && lastText != 'Listening...') {
            emit(currentState.copyWith(currentRecognizedText: 'Checking: $lastText...'));
          }
      }
      
      if (lastText == 'Listening...' || lastText.isEmpty) {
          emit(SpeakingState.initial(
            targetWord: currentState.targetWord, 
            targetKana: currentState.targetKana,
            targetRomaji: currentState.targetRomaji
          ));
      } else {
          bool isMatch = RomajiMatcher.isMatch(lastText, currentState.targetWord) || 
                         RomajiMatcher.isMatch(lastText, currentState.targetKana) ||
                         RomajiMatcher.isMatch(lastText, currentState.targetRomaji);
          if (isMatch) {
            emit(SpeakingState.success(
              targetWord: currentState.targetWord,
              targetKana: currentState.targetKana,
              targetRomaji: currentState.targetRomaji,
              recognizedText: lastText,
            ));
            
            // Speak the correct word after success
            _ttsRepository.speak(currentState.targetWord);
          } else {
            emit(SpeakingState.failed(
              targetWord: currentState.targetWord,
              targetKana: currentState.targetKana,
              targetRomaji: currentState.targetRomaji,
              recognizedText: lastText,
            ));
          }
      }
    }
  }

  @override
  Future<void> close() async {
    await _sttDatasource.cancel();
    return super.close();
  }
}
