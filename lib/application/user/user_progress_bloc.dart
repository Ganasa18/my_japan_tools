import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_japan_tools/domain/models/user/user_progress.dart';
import 'package:my_japan_tools/infrastructure/repositories/user/user_progress_repository.dart';

part 'user_progress_bloc.freezed.dart';
part 'user_progress_event.dart';
part 'user_progress_state.dart';

class UserProgressBloc extends Bloc<UserProgressEvent, UserProgressState> {
  final UserProgressRepository _repository;

  UserProgressBloc(this._repository)
    : super(const UserProgressState.initial()) {
    on<_Started>(_onStarted);
    on<_AddXp>(_onAddXp);
    // on<_UpdateLastLesson>(_onUpdateLastLesson);
  }

  Future<void> _onStarted(
    _Started event,
    Emitter<UserProgressState> emit,
  ) async {
    emit(const UserProgressState.loading());
    await _repository.updateLastActive();
    final progress = await _repository.getProgress();
    emit(UserProgressState.loaded(progress));
  }

  Future<void> _onAddXp(_AddXp event, Emitter<UserProgressState> emit) async {
    await _repository.addXp(event.amount);
    final progress = await _repository.getProgress();
    emit(UserProgressState.loaded(progress));
  }

  // Future<void> _onUpdateLastLesson(_UpdateLastLesson event, Emitter<UserProgressState> emit) async {
  //   final current = await _repository.getProgress();
  //   final updated = current.copyWith(
  //     lastLessonTitle: event.title,
  //     lastLessonCategory: event.category,
  //     lastLessonIcon: event.icon,
  //   );
  //   await _repository.saveProgress(updated);
  //   emit(UserProgressState.loaded(updated));
  // }
}
