// lib/bloc/sensei/sensei_chat_state.dart
import 'package:my_japan_tools/domain/models/sensei/sensei_models.dart';

enum SenseiChatStatus { initial, loading, ready, waitingReply, error }

/// The decoded learning mode when scenario uses a structured prefix like `bunpou::te-form::N5`.
enum SenseiLearningMode { freeTalk, bunpou, joshi, kaiwa }

class SenseiChatState {
  final SenseiChatStatus status;
  final List<ChatMessage> messages;
  final String scenario;
  final String level;
  final bool isVoiceMode;
  /// True when the app is automatically listening for the user's voice
  /// response (hands-free turn-based conversation).
  final bool isAutoListening;
  final String voiceTranscript;
  final double voiceConfidence;
  final String? errorMessage;
  final String? speakingId;
  final String? speakingText;
  final bool isStrictMode;
  final SenseiLearningMode learningMode;
  final String learningTopic;
  /// True for ~2.5 s after STT finalises — lets user tap "Ulang" to re-record
  /// before the message is auto-submitted.
  final bool isAwaitingConfirmation;
  /// True if the 2.5 s automatic submission countdown timer is active.
  final bool isConfirmationTimerActive;

  const SenseiChatState({
    this.status = SenseiChatStatus.initial,
    this.messages = const [],
    this.scenario = '',
    this.level = 'N5',
    this.isVoiceMode = false,
    this.isAutoListening = false,
    this.voiceTranscript = '',
    this.voiceConfidence = 0,
    this.errorMessage,
    this.speakingId,
    this.speakingText,
    this.isStrictMode = false,
    this.learningMode = SenseiLearningMode.freeTalk,
    this.learningTopic = '',
    this.isAwaitingConfirmation = false,
    this.isConfirmationTimerActive = false,
  });

  SenseiChatState copyWith({
    SenseiChatStatus? status,
    List<ChatMessage>? messages,
    String? scenario,
    String? level,
    bool? isVoiceMode,
    bool? isAutoListening,
    String? voiceTranscript,
    double? voiceConfidence,
    String? errorMessage,
    String? speakingId,
    String? speakingText,
    bool clearSpeakingId = false,
    bool clearSpeakingText = false,
    bool? isStrictMode,
    SenseiLearningMode? learningMode,
    String? learningTopic,
    bool? isAwaitingConfirmation,
    bool? isConfirmationTimerActive,
  }) =>
      SenseiChatState(
        status: status ?? this.status,
        messages: messages ?? this.messages,
        scenario: scenario ?? this.scenario,
        level: level ?? this.level,
        isVoiceMode: isVoiceMode ?? this.isVoiceMode,
        isAutoListening: isAutoListening ?? this.isAutoListening,
        voiceTranscript: voiceTranscript ?? this.voiceTranscript,
        voiceConfidence: voiceConfidence ?? this.voiceConfidence,
        errorMessage: errorMessage ?? this.errorMessage,
        speakingId: clearSpeakingId ? null : (speakingId ?? this.speakingId),
        speakingText: clearSpeakingText ? null : (speakingText ?? this.speakingText),
        isStrictMode: isStrictMode ?? this.isStrictMode,
        learningMode: learningMode ?? this.learningMode,
        learningTopic: learningTopic ?? this.learningTopic,
        isAwaitingConfirmation: isAwaitingConfirmation ?? this.isAwaitingConfirmation,
        isConfirmationTimerActive: isConfirmationTimerActive ?? this.isConfirmationTimerActive,
      );

  bool get isThinking => status == SenseiChatStatus.waitingReply;
  bool get isListening => isVoiceMode && voiceTranscript.isNotEmpty;

  List<QuickReply> get lastSuggestedReplies {
    final senseiMsgs = messages.where((m) => m.role == MessageRole.sensei);
    if (senseiMsgs.isEmpty) return [];
    return senseiMsgs.last.suggestedReplies;
  }
}
