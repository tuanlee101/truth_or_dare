import 'package:equatable/equatable.dart';

/// Aggregated statistics for a single [Habit].
class HabitStats extends Equatable {
  /// The id of the [Habit] these stats belong to.
  final String habitId;

  /// Number of consecutive days the habit has been completed up to today.
  final int currentStreak;

  /// The longest streak ever recorded for this habit.
  final int bestStreak;

  /// Total number of days the habit has been completed since creation.
  final int totalCompletions;

  /// Completion rate over the last 7 days (0.0 – 1.0).
  final double completionRate7Days;

  /// Completion rate over the last 30 days (0.0 – 1.0).
  final double completionRate30Days;

  /// Per-week completion rates for the last 4 weeks.
  final List<WeeklyCompletionRate> last4WeeksRates;

  const HabitStats({
    required this.habitId,
    required this.currentStreak,
    required this.bestStreak,
    required this.totalCompletions,
    required this.completionRate7Days,
    required this.completionRate30Days,
    required this.last4WeeksRates,
  });

  @override
  List<Object?> get props => [
        habitId,
        currentStreak,
        bestStreak,
        totalCompletions,
        completionRate7Days,
        completionRate30Days,
        last4WeeksRates,
      ];
}

/// Completion rate for a single calendar week.
class WeeklyCompletionRate extends Equatable {
  /// The Monday (start) of the week.
  final DateTime weekStart;

  /// Completion rate for this week (0.0 – 1.0).
  final double rate;

  const WeeklyCompletionRate({
    required this.weekStart,
    required this.rate,
  });

  @override
  List<Object?> get props => [weekStart, rate];
}
