import '../../../../core/enums/habit_frequency.dart';
import '../entities/habit_log.dart';

/// Abstract interface for computing streak and completion-rate statistics
/// from a list of [HabitLog] records.
abstract class StreakCalculator {
  /// Returns the number of consecutive scheduled days (up to and including
  /// today) on which the habit was completed.
  ///
  /// For [HabitFrequency.daily], every calendar day counts.
  /// For [HabitFrequency.specificDays], only the scheduled weekdays count.
  ///
  /// Returns 0 if [logs] is empty or today was not completed.
  int calculateCurrentStreak(List<HabitLog> logs, HabitFrequency frequency);

  /// Returns the longest consecutive streak ever recorded in [logs].
  ///
  /// Always >= [calculateCurrentStreak] for the same inputs.
  int calculateBestStreak(List<HabitLog> logs, HabitFrequency frequency);

  /// Returns the fraction of the last [days] calendar days on which the
  /// habit was completed.
  ///
  /// Result is in the range [0.0, 1.0].
  /// [days] is typically 7 or 30.
  double calculateCompletionRate(List<HabitLog> logs, int days);
}
