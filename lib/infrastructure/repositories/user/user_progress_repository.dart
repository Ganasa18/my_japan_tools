import 'dart:convert';
import 'package:my_japan_tools/domain/models/user/user_progress.dart';
import 'package:my_japan_tools/utils/manager/shared_manager.dart';

class UserProgressRepository {
  final SharedManager<String> _shared = SharedManager<String>();
  static const String _key = 'user_progress';

  Future<UserProgress> getProgress() async {
    final String? jsonStr = await _shared.read(_key);
    if (jsonStr == null) return const UserProgress();
    try {
      return UserProgress.fromJson(json.decode(jsonStr));
    } catch (e) {
      return const UserProgress();
    }
  }

  Future<void> saveProgress(UserProgress progress) async {
    await _shared.store(_key, json.encode(progress.toJson()));
  }

  Future<void> updateLastActive() async {
    final current = await getProgress();
    final now = DateTime.now();
    final last = current.lastActiveDate;
    
    int newStreak = current.streak;
    
    final diff = DateTime(now.year, now.month, now.day)
        .difference(DateTime(last.year, last.month, last.day))
        .inDays;

    if (diff == 1) {
      newStreak++;
    } else if (diff > 1) {
      newStreak = 1;
    } else if (current.streak == 0) {
      newStreak = 1;
    }

    await saveProgress(current.copyWith(
      lastActiveDateString: now.toIso8601String(),
      streak: newStreak,
    ));
  }

  Future<void> addXp(int amount) async {
    final current = await getProgress();
    final newXp = current.xp + amount;
    final newLevel = (newXp / 1000).floor() + 1;
    await saveProgress(current.copyWith(xp: newXp, level: newLevel));
  }
}
