// lib/domain/models/sensei/sensei_models.dart
// Small value objects for the Sensei Chat feature.

class GrammarNote {
  final String pattern;
  final String meaning;
  final String example;
  final String exampleTranslation;

  const GrammarNote({
    required this.pattern,
    required this.meaning,
    required this.example,
    required this.exampleTranslation,
  });

  factory GrammarNote.fromJson(Map<String, dynamic> j) => GrammarNote(
        pattern: j['pattern']?.toString() ?? '',
        meaning: j['meaning']?.toString() ?? '',
        example: j['example']?.toString() ?? '',
        exampleTranslation: j['exampleTranslation']?.toString() ?? '',
      );
}

class VocabNote {
  final String kanji;
  final String reading;
  final String meaning;
  final String jlpt;

  const VocabNote({
    required this.kanji,
    required this.reading,
    required this.meaning,
    this.jlpt = 'N5',
  });

  factory VocabNote.fromJson(Map<String, dynamic> j) => VocabNote(
        kanji: j['kanji']?.toString() ?? '',
        reading: j['reading']?.toString() ?? '',
        meaning: j['meaning']?.toString() ?? '',
        jlpt: j['jlpt']?.toString() ?? 'N5',
      );
}

class QuickReply {
  final String jp;
  final String? en;

  const QuickReply({required this.jp, this.en});

  factory QuickReply.fromJson(Map<String, dynamic> j) => QuickReply(
        jp: j['jp']?.toString() ?? '',
        en: (j['id'] ?? j['en'])?.toString(),
      );
}

/// A fill-in-the-blank challenge sent by Sensei.
class ChallengeNote {
  /// The sentence with a blank marked as `___`.
  final String sentence;
  /// The correct answer (hidden from user until submitted).
  final String answer;
  /// Optional hint to help the user.
  final String hint;

  const ChallengeNote({
    required this.sentence,
    required this.answer,
    this.hint = '',
  });

  factory ChallengeNote.fromJson(Map<String, dynamic> j) => ChallengeNote(
        sentence: j['sentence']?.toString() ?? '',
        answer: j['answer']?.toString() ?? '',
        hint: j['hint']?.toString() ?? '',
      );
}

/// A single roleplay mission task.
class MissionTask {
  final String description;
  final String? hint; // optional Japanese phrase hint
  bool isCompleted;

  MissionTask({required this.description, this.hint, this.isCompleted = false});
}

/// A set of tasks for a specific scenario.
class ScenarioMission {
  final String scenarioKey; // matches _Scenario.jp
  final List<MissionTask> tasks;

  const ScenarioMission({required this.scenarioKey, required this.tasks});
}

enum MessageRole { sensei, user }

class ChatMessage {
  final String id;
  final MessageRole role;
  final String jpText;
  final String enText;
  final String? correctionNote;
  final List<GrammarNote> grammarNotes;
  final List<VocabNote> vocabNotes;
  final List<QuickReply> suggestedReplies;
  final ChallengeNote? challenge;
  final DateTime timestamp;

  ChatMessage({
    String? id,
    required this.role,
    required this.jpText,
    this.enText = '',
    this.correctionNote,
    this.grammarNotes = const [],
    this.vocabNotes = const [],
    this.suggestedReplies = const [],
    this.challenge,
    required this.timestamp,
  }) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();

  factory ChatMessage.user(String text) => ChatMessage(
        role: MessageRole.user,
        jpText: text,
        timestamp: DateTime.now(),
      );

  factory ChatMessage.sensei({
    required String jpText,
    required String enText,
    String? correctionNote,
    List<GrammarNote> grammarNotes = const [],
    List<VocabNote> vocabNotes = const [],
    List<QuickReply> suggestedReplies = const [],
    ChallengeNote? challenge,
  }) =>
      ChatMessage(
        role: MessageRole.sensei,
        jpText: jpText,
        enText: enText,
        correctionNote: correctionNote,
        grammarNotes: grammarNotes,
        vocabNotes: vocabNotes,
        suggestedReplies: suggestedReplies,
        challenge: challenge,
        timestamp: DateTime.now(),
      );
}
