import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_progress.freezed.dart';
part 'user_progress.g.dart';

@freezed
abstract class UserProgress with _$UserProgress {
  const factory UserProgress({
    @Default(0) int xp,
    @Default(1) int level,
    @Default(0) int streak,
    @Default("N5") String currentJlpt,
    @Default(0.0) double currentJlptProgress,
    String? lastActiveDateString, // Store as String for easier persistence
  }) = _UserProgress;

  factory UserProgress.fromJson(Map<String, dynamic> json) =>
      _$UserProgressFromJson(json);
}

extension UserProgressX on UserProgress {
  DateTime get lastActiveDate => lastActiveDateString != null
      ? DateTime.parse(lastActiveDateString!)
      : DateTime.now();
}
