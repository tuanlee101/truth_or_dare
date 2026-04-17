import 'package:equatable/equatable.dart';

/// Records a single completion of a [Habit] on a specific date.
class HabitLog extends Equatable {
  /// Unique identifier (UUID).
  final String id;

  /// The id of the [Habit] this log belongs to.
  final String habitId;

  /// The calendar date on which the habit was completed.
  /// Only the date portion is significant; time is ignored.
  final DateTime date;

  /// The exact timestamp when the completion was recorded.
  final DateTime completedAt;

  const HabitLog({
    required this.id,
    required this.habitId,
    required this.date,
    required this.completedAt,
  });

  @override
  List<Object?> get props => [id, habitId, date, completedAt];
}
