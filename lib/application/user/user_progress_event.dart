part of 'user_progress_bloc.dart';

@freezed
abstract class UserProgressEvent with _$UserProgressEvent {
  const factory UserProgressEvent.started() = _Started;
  const factory UserProgressEvent.addXp(int amount) = _AddXp;
  const factory UserProgressEvent.updateLastLesson({
    required String title,
    required String category,
    required String icon,
  }) = _UpdateLastLesson;
}
