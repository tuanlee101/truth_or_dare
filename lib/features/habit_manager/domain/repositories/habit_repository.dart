import '../entities/habit.dart';
import '../entities/habit_log.dart';
import '../entities/habit_stats.dart';

/// Abstract interface for CRUD operations on [Habit] and [HabitLog].
abstract class HabitRepository {
  // ── Habits ────────────────────────────────────────────────────────────────

  /// Returns all habits.
  Future<List<Habit>> getAllHabits();

  /// Returns the habit with the given [id], or null if not found.
  Future<Habit?> getHabitById(String id);

  /// Persists a new [habit] to local storage.
  Future<void> createHabit(Habit habit);

  /// Updates an existing [habit] in local storage.
  Future<void> updateHabit(Habit habit);

  /// Deletes the habit with the given [id] and all associated [HabitLog] records.
  Future<void> deleteHabit(String id);

  // ── Habit Logs ────────────────────────────────────────────────────────────

  /// Records a completion of [habitId] on [date].
  ///
  /// If a log already exists for that date, this is a no-op.
  Future<void> logCompletion(String habitId, DateTime date);

  /// Removes the completion log for [habitId] on [date], if it exists.
  Future<void> removeCompletion(String habitId, DateTime date);

  /// Returns all completion logs for the habit with [habitId].
  Future<List<HabitLog>> getLogsForHabit(String habitId);

  /// Returns all completion logs recorded on [date] (any habit).
  Future<List<HabitLog>> getLogsForDate(DateTime date);

  // ── Statistics ────────────────────────────────────────────────────────────

  /// Computes and returns aggregated statistics for the habit with [habitId].
  Future<HabitStats> getStatsForHabit(String habitId);
}
