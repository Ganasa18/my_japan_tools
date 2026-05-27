class FlashcardModel {
  final String cardId; // "hiragana_あ"
  final String type; // "kana" | "kanji"
  final int correctCount;
  final int incorrectCount;
  final DateTime? nextReview;
  final int srsLevel; // 0–5

  FlashcardModel({
    required this.cardId,
    required this.type,
    this.correctCount = 0,
    this.incorrectCount = 0,
    this.nextReview,
    this.srsLevel = 0,
  });

  Map<String, dynamic> toMap() => {
        'id': cardId,
        'type': type,
        'correct_count': correctCount,
        'incorrect_count': incorrectCount,
        'next_review': nextReview?.toIso8601String(),
        'srs_level': srsLevel,
      };

  factory FlashcardModel.fromMap(Map<String, dynamic> map) => FlashcardModel(
        cardId: map['id'],
        type: map['type'],
        correctCount: map['correct_count'] ?? 0,
        incorrectCount: map['incorrect_count'] ?? 0,
        nextReview: map['next_review'] != null ? DateTime.parse(map['next_review']) : null,
        srsLevel: map['srs_level'] ?? 0,
      );

  FlashcardModel copyWith({
    String? cardId,
    String? type,
    int? correctCount,
    int? incorrectCount,
    DateTime? nextReview,
    int? srsLevel,
  }) {
    return FlashcardModel(
      cardId: cardId ?? this.cardId,
      type: type ?? this.type,
      correctCount: correctCount ?? this.correctCount,
      incorrectCount: incorrectCount ?? this.incorrectCount,
      nextReview: nextReview ?? this.nextReview,
      srsLevel: srsLevel ?? this.srsLevel,
    );
  }
}
