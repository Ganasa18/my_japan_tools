// lib/bloc/sensei/sensei_chat_cubit.dart
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/sensei/sensei_chat_state.dart';
import 'package:my_japan_tools/domain/models/sensei/sensei_models.dart';
import 'package:my_japan_tools/domain/repositories/ai/ai_repository.dart';
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/stt_local_datasource.dart';
import 'package:my_japan_tools/utils/logger/logger.dart';

class SenseiChatCubit extends Cubit<SenseiChatState> {
  final AIRepository _ai;
  final TtsRepository _tts;
  final SttLocalDatasource _stt;
  Timer? _confirmationTimer;

  // Max history entries sent to AI (1 entry = 1 message).
  // 14 = 7 back-and-forth turns — enough context to prevent repetition
  // without bloating the request too much.
  static const _maxHistoryMessages = 14;

  SenseiChatCubit(this._ai, this._tts, this._stt)
      : super(const SenseiChatState());

  // ── Session control ─────────────────────────────────────────────

  Future<void> startSession({
    required String scenario,
    required String level,
  }) async {
    // Parse scenario prefix: e.g. "bunpou::て-form::N5"
    final parsed = _parseScenario(scenario);

    emit(state.copyWith(
      status: SenseiChatStatus.loading,
      scenario: scenario,
      level: level,
      messages: [],
      learningMode: parsed.$1,
      learningTopic: parsed.$2,
    ));

    await _fetchSenseiReply(
      userText: 'こんにちは！よろしくお願いします。',
      scenario: scenario,
      level: level,
      currentMessages: [],
      isGreeting: true,
    );
  }

  /// Parses structured scenario strings like `"bunpou::て-form::N5"`.
  /// Returns (learningMode, topic).
  (SenseiLearningMode, String) _parseScenario(String scenario) {
    final parts = scenario.split('::');
    if (parts.length >= 2) {
      final mode = switch (parts[0].toLowerCase()) {
        'bunpou' => SenseiLearningMode.bunpou,
        'joshi'  => SenseiLearningMode.joshi,
        'kaiwa'  => SenseiLearningMode.kaiwa,
        _        => SenseiLearningMode.freeTalk,
      };
      return (mode, parts[1]);
    }
    return (SenseiLearningMode.freeTalk, '');
  }

  /// Toggle strict grammar correction mode on/off.
  void toggleStrictMode() {
    emit(state.copyWith(isStrictMode: !state.isStrictMode));
  }

  // ── Send message ────────────────────────────────────────────────

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMsg = ChatMessage.user(text.trim());
    final updated = [...state.messages, userMsg];

    emit(state.copyWith(
      status: SenseiChatStatus.waitingReply,
      messages: updated,
      voiceTranscript: '',
    ));

    await _fetchSenseiReply(
      userText: text.trim(),
      scenario: state.scenario,
      level: state.level,
      currentMessages: updated,
    );
  }

  // ── Voice mode ──────────────────────────────────────────────────

  Future<void> enterVoiceMode() async {
    emit(state.copyWith(isVoiceMode: true, isAutoListening: false, voiceTranscript: ''));
    await _stt.init();

    // If session is ready, re-speak last sensei message then auto-listen
    if (state.status == SenseiChatStatus.ready) {
      final lastSensei = state.messages
          .where((m) => m.role == MessageRole.sensei)
          .lastOrNull;
      if (lastSensei != null) {
        await speakMessage(lastSensei);
      }
      if (!isClosed && state.isVoiceMode) {
        await _startAutoListen();
      }
    }
    // If waitingReply, _fetchSenseiReply will speak + auto-listen when it completes
  }

  void exitVoiceMode() {
    _confirmationTimer?.cancel();
    _stt.cancel();
    emit(state.copyWith(
      isVoiceMode: false,
      isAutoListening: false,
      isAwaitingConfirmation: false,
      isConfirmationTimerActive: false,
      voiceTranscript: '',
    ));
  }

  /// Hands-free continuous listen: auto-submits when STT detects 2.5 s of silence.
  Future<void> _startAutoListen() async {
    if (!state.isVoiceMode || isClosed) return;
    emit(state.copyWith(isAutoListening: true, voiceTranscript: ''));
    try {
      await _stt.listenContinuous(
        onPartialResult: (text) {
          if (!isClosed) {
            emit(state.copyWith(voiceTranscript: text, voiceConfidence: 0.92));
          }
        },
        onFinalResult: (text) {
          if (isClosed) return;
          final trimmed = text.trim();
          emit(state.copyWith(isAutoListening: false, voiceTranscript: trimmed));
          if (trimmed.isNotEmpty) {
            AppLogger.info('SenseiChatCubit: Auto-listen final result: "$trimmed"');
            _startConfirmationTimer(trimmed);
          } else {
            emit(state.copyWith(voiceTranscript: ''));
          }
        },
      );
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(isAutoListening: false, voiceTranscript: ''));
      }
    }
    // STT session ended without a final result (e.g., timed out silently)
    if (!isClosed && state.isAutoListening) {
      emit(state.copyWith(isAutoListening: false, voiceTranscript: ''));
    }
  }

  /// Manual hold-to-speak fallback — used when auto-listen is not active.
  Future<void> startVoiceListening() async {
    // Cancel any ongoing auto-listen session first
    if (state.isAutoListening) {
      await _stt.cancel();
      emit(state.copyWith(isAutoListening: false));
    }
    emit(state.copyWith(voiceTranscript: 'Mendengarkan…'));
    try {
      await _stt.listen(
        onResult: (text) {
          if (!isClosed && text.trim().isNotEmpty) {
            emit(state.copyWith(
              voiceTranscript: text,
              voiceConfidence: 0.92,
            ));
          }
        },
      );
    } catch (e) {
      emit(state.copyWith(voiceTranscript: ''));
    }
  }

  Future<void> submitVoiceMessage() async {
    await Future.delayed(const Duration(milliseconds: 800));
    final text = state.voiceTranscript;
    AppLogger.debug('SenseiChatCubit: submitVoiceMessage called. Transcript: "$text"');

    if (text.isEmpty || text == 'Mendengarkan…') {
      AppLogger.warning('SenseiChatCubit: Skipping submit, transcript empty or still "Mendengarkan…"');
      await _stt.cancel();
      emit(state.copyWith(voiceTranscript: ''));
      return;
    }

    await _stt.stop();
    AppLogger.info('SenseiChatCubit: Entering confirmation state for voice message: "$text"');
    emit(state.copyWith(
      isAwaitingConfirmation: true,
      isConfirmationTimerActive: false,
      voiceTranscript: text,
    ));
  }

  /// Updates the voice transcript text, and cancels any active confirmation timer.
  void updateVoiceTranscript(String text) {
    if (_confirmationTimer != null && _confirmationTimer!.isActive) {
      _confirmationTimer?.cancel();
    }
    emit(state.copyWith(
      voiceTranscript: text,
      isConfirmationTimerActive: false,
    ));
  }

  /// Called when user taps the mic button during auto-listen to submit early,
  /// or taps "Kirim" during the confirmation window.
  Future<void> submitAutoListenNow() async {
    _confirmationTimer?.cancel();
    final text = state.voiceTranscript.trim();
    await _stt.stop();
    emit(state.copyWith(
      isAutoListening: false,
      isAwaitingConfirmation: false,
      isConfirmationTimerActive: false,
    ));
    if (text.isNotEmpty) {
      await sendMessage(text);
    }
  }

  /// User tapped "Ulang" — cancel pending submission, restart listening.
  Future<void> redoVoiceInput() async {
    _confirmationTimer?.cancel();
    await _stt.cancel();
    emit(state.copyWith(
      isAwaitingConfirmation: false,
      isConfirmationTimerActive: false,
      isAutoListening: false,
      voiceTranscript: '',
    ));
    await _startAutoListen();
  }

  /// Starts a 2.5 s window before auto-submitting [text].
  /// Cancelled by [redoVoiceInput] or [submitAutoListenNow].
  void _startConfirmationTimer(String text) {
    emit(state.copyWith(
      isAwaitingConfirmation: true,
      isConfirmationTimerActive: true,
    ));
    _confirmationTimer?.cancel();
    _confirmationTimer = Timer(const Duration(milliseconds: 2500), () async {
      if (isClosed || !state.isAwaitingConfirmation) return;
      emit(state.copyWith(
        isAwaitingConfirmation: false,
        isConfirmationTimerActive: false,
      ));
      await sendMessage(text);
    });
  }

  void cancelVoiceListening() {
    _confirmationTimer?.cancel();
    _stt.cancel();
    emit(state.copyWith(
      isAutoListening: false,
      isAwaitingConfirmation: false,
      isConfirmationTimerActive: false,
      voiceTranscript: '',
    ));
  }

  // ── TTS ─────────────────────────────────────────────────────────

  Future<void> speakMessage(ChatMessage message) async {
    AppLogger.debug('SenseiChatCubit: speakMessage triggered for ID: ${message.id}');
    emit(state.copyWith(speakingId: message.id, speakingText: message.jpText));
    try {
      await _tts.speak(message.jpText, smooth: true);
    } catch (e) {
      debugPrint('SenseiChatCubit TTS error: $e');
    } finally {
      if (!isClosed) {
        emit(state.copyWith(clearSpeakingId: true, clearSpeakingText: true));
      }
    }
  }

  Future<void> speakText(String text) async {
    if (text.isEmpty) return;
    AppLogger.debug('SenseiChatCubit: speakText triggered for: "$text"');
    emit(state.copyWith(speakingText: text));
    try {
      await _tts.speak(text, smooth: true);
    } catch (e) {
      debugPrint('SenseiChatCubit TTS error: $e');
    } finally {
      if (!isClosed) emit(state.copyWith(clearSpeakingText: true));
    }
  }

  // ── Internal helpers ─────────────────────────────────────────────

  Future<void> _fetchSenseiReply({
    required String userText,
    required String scenario,
    required String level,
    required List<ChatMessage> currentMessages,
    bool isGreeting = false,
  }) async {
    try {
      // Build compact history — cap at last _maxHistoryMessages entries.
      final history = _buildCompactHistory(currentMessages, userText, isGreeting);

      // Build extra instructions based on learning mode + strict mode
      final extraInstructions = _buildModeInstructions();

      final rawJson = await _ai.chatWithSensei(
        history: history,
        scenario: scenario,
        level: level,
        extraInstructions: extraInstructions,
      );

      final reply = _parseSenseiReply(rawJson);
      final newMessages = [...currentMessages, reply];

      emit(state.copyWith(
        status: SenseiChatStatus.ready,
        messages: newMessages,
      ));

      // Speak reply, then auto-listen if in voice mode
      if (reply.jpText.isNotEmpty) {
        AppLogger.debug('SenseiChatCubit: Auto-speaking sensei reply: "${reply.jpText}"');
        await speakMessage(reply);
      }

      if (!isClosed && state.isVoiceMode) {
        // Brief gap so TTS tail-audio doesn't bleed into the microphone
        await Future.delayed(const Duration(milliseconds: 600));
        await _startAutoListen();
      }
    } catch (e) {
      emit(state.copyWith(
        status: SenseiChatStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  /// Builds extra instruction text injected into the AI prompt based on current mode.
  String _buildModeInstructions() {
    final buffer = StringBuffer();

    // Voice mode: short, spoken replies that always push the conversation forward
    if (state.isVoiceMode) {
      buffer.writeln('VOICE CONVERSATION MODE:');
      buffer.writeln('- Keep jpText SHORT: 1–2 sentences max (this will be spoken aloud).');
      buffer.writeln('- ALWAYS end jpText with an open question to keep the conversation going.');
      buffer.writeln('- VARY your question type every turn — rotate between: asking opinions (どう思いますか？),'
          ' asking reasons (なぜですか？), asking descriptions (どんな〜ですか？),'
          ' asking experiences (〜したことありますか？), asking preferences (どちらが好きですか？).');
      buffer.writeln('- NEVER repeat the same question or near-identical question you already asked in the conversation history.');
      buffer.writeln('- Be natural and conversational — not textbook-formal.');
      buffer.writeln('- suggestedReplies: short spoken-style phrases, 4–8 chars in JP.');
    }

    switch (state.learningMode) {
      case SenseiLearningMode.bunpou:
        buffer.writeln('LEARNING MODE: Grammar Drill — topic: ${state.learningTopic}');
        buffer.writeln('- Every reply MUST naturally include a sentence using the ${state.learningTopic} pattern.');
        buffer.writeln('- After every 3 exchanges, embed a fill-in-the-blank challenge in your JSON response using the "challenge" field: {"sentence": "私___学生です", "answer": "は", "hint": "topic marker"}');
        buffer.writeln('- suggestedReplies must use ${state.learningTopic} pattern.');
      case SenseiLearningMode.joshi:
        buffer.writeln('LEARNING MODE: Particle Drill — particle: ${state.learningTopic}');
        buffer.writeln('- Focus entirely on the ${state.learningTopic} particle and common mistakes.');
        buffer.writeln('- Randomly (1 in 3 messages) insert a fill-blank challenge: {"sentence": "...", "answer": "...", "hint": "..."}');
        buffer.writeln('- In correctionNote, ALWAYS explain WHY the particle choice is right or wrong.');
      case SenseiLearningMode.kaiwa:
        buffer.writeln('LEARNING MODE: Roleplay — scenario: ${state.learningTopic}');
        buffer.writeln('- Stay IN CHARACTER as the appropriate person in this scenario.');
        buffer.writeln('- Gently push the user forward in the roleplay if they are stuck.');
      case SenseiLearningMode.freeTalk:
        break;
    }

    if (state.isStrictMode) {
      buffer.writeln('STRICT MODE ON: Correct EVERY grammar and particle mistake. Do not let errors pass. Use correctionNote field for each correction.');
    }

    return buffer.toString().trim();
  }

  /// Converts messages to role/content pairs, capped at [_maxHistoryMessages].
  /// This keeps AI context compact — only the last 4 back-and-forth turns.
  List<Map<String, String>> _buildCompactHistory(
    List<ChatMessage> messages,
    String lastUserText,
    bool isGreeting,
  ) {
    final pairs = <Map<String, String>>[];

    // Convert existing messages to raw pairs
    for (final m in messages) {
      pairs.add({
        'role': m.role == MessageRole.user ? 'user' : 'assistant',
        'content': m.jpText,
      });
    }

    // For greeting we already included userText as a system bootstrap — skip
    if (!isGreeting && (pairs.isEmpty || pairs.last['role'] != 'user')) {
      pairs.add({'role': 'user', 'content': lastUserText});
    }

    // Keep only the last _maxHistoryMessages entries for compact requests
    if (pairs.length > _maxHistoryMessages) {
      return pairs.sublist(pairs.length - _maxHistoryMessages);
    }
    return pairs;
  }

  ChatMessage _parseSenseiReply(String rawJson) {
    try {
      final clean = rawJson.replaceAll(RegExp(r'```[\w]*\n?'), '').trim();
      final json = jsonDecode(clean) as Map<String, dynamic>;

      final grammarNotes = (json['grammarNotes'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(GrammarNote.fromJson)
          .toList();

      final vocabNotes = (json['vocabNotes'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(VocabNote.fromJson)
          .toList();

      final replies = (json['suggestedReplies'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(QuickReply.fromJson)
          .toList();

      final correctionRaw = json['correctionNote'];
      final correction = (correctionRaw == null ||
              correctionRaw.toString().toLowerCase() == 'null' ||
              correctionRaw.toString().isEmpty)
          ? null
          : correctionRaw.toString();

      // Parse optional fill-in-the-blank challenge
      ChallengeNote? challenge;
      final challengeRaw = json['challenge'];
      if (challengeRaw is Map<String, dynamic>) {
        challenge = ChallengeNote.fromJson(challengeRaw);
      }

      return ChatMessage.sensei(
        jpText: json['jpText']?.toString() ?? '',
        enText: (json['idText'] ?? json['enText'])?.toString() ?? '',
        correctionNote: correction,
        grammarNotes: grammarNotes,
        vocabNotes: vocabNotes,
        suggestedReplies: replies,
        challenge: challenge,
      );
    } catch (e) {
      // Graceful fallback — treat raw text as jpText
      return ChatMessage.sensei(
        jpText: rawJson.length > 200 ? rawJson.substring(0, 200) : rawJson,
        enText: '(Could not parse reply)',
      );
    }
  }

  @override
  Future<void> close() async {
    _confirmationTimer?.cancel();
    await _stt.cancel();
    return super.close();
  }
}
