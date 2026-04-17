import '../../../appointment_manager/domain/entities/appointment.dart';
import '../../../appointment_manager/domain/entities/reminder.dart';
import '../../../habit_manager/domain/entities/habit.dart';

/// Abstract interface for scheduling and cancelling local notifications.
abstract class NotificationService {
  /// Initialises the notification plugin and sets up notification channels.
  ///
  /// Must be called once at app startup before any other method.
  Future<void> initialize();

  /// Schedules a recurring reminder notification for [habit].
  ///
  /// Uses [Habit.reminderTime] and [Habit.frequency] to determine when to fire.
  /// Does nothing if [Habit.reminderEnabled] is false.
  Future<void> scheduleHabitReminder(Habit habit);

  /// Cancels all scheduled reminder notifications for the habit with [habitId].
  Future<void> cancelHabitReminder(String habitId);

  /// Schedules a single reminder notification for [appointment] at the time
  /// defined by [reminder.offset] before [appointment.startTime].
  Future<void> scheduleAppointmentReminder(
    Appointment appointment,
    Reminder reminder,
  );

  /// Cancels all reminder notifications associated with [appointmentId].
  Future<void> cancelAppointmentReminders(String appointmentId);

  /// Cancels existing reminders for [appointment] and reschedules them
  /// based on the current [appointment.reminders] list.
  Future<void> updateAppointmentReminders(Appointment appointment);

  /// Requests notification permission from the OS.
  ///
  /// Returns true if permission was granted.
  Future<bool> requestPermission();
}
