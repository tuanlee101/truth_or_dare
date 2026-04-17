import 'package:equatable/equatable.dart';

import '../../../appointment_manager/domain/entities/appointment.dart';
import '../../../habit_manager/domain/entities/habit.dart';
import '../../../habit_manager/domain/entities/habit_log.dart';
import '../../../password_manager/domain/entities/category.dart';
import '../../../password_manager/domain/entities/password_entry.dart';

/// Serialisable snapshot of all user data, used for backup/restore.
class BackupData extends Equatable {
  /// Schema version string (e.g. "1.0.0") for forward-compatibility checks.
  final String version;

  /// Timestamp when this backup was created.
  final DateTime exportedAt;

  /// All password entries at the time of export.
  final List<PasswordEntry> passwords;

  /// All categories (password + appointment) at the time of export.
  final List<Category> categories;

  /// All habits at the time of export.
  final List<Habit> habits;

  /// All habit completion logs at the time of export.
  final List<HabitLog> habitLogs;

  /// All appointments at the time of export.
  final List<Appointment> appointments;

  const BackupData({
    required this.version,
    required this.exportedAt,
    required this.passwords,
    required this.categories,
    required this.habits,
    required this.habitLogs,
    required this.appointments,
  });

  @override
  List<Object?> get props => [
        version,
        exportedAt,
        passwords,
        categories,
        habits,
        habitLogs,
        appointments,
      ];
}
