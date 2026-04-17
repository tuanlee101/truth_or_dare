import '../entities/appointment.dart';

/// Abstract interface for CRUD operations on [Appointment].
abstract class AppointmentRepository {
  /// Returns all appointments.
  Future<List<Appointment>> getAllAppointments();

  /// Returns the appointment with the given [id], or null if not found.
  Future<Appointment?> getAppointmentById(String id);

  /// Persists a new [appointment] to local storage.
  Future<void> createAppointment(Appointment appointment);

  /// Updates an existing [appointment] in local storage.
  Future<void> updateAppointment(Appointment appointment);

  /// Deletes the appointment with the given [id].
  Future<void> deleteAppointment(String id);

  /// Returns all appointments whose [Appointment.startTime] falls on [date].
  ///
  /// Results are sorted by [Appointment.startTime] ascending.
  Future<List<Appointment>> getAppointmentsForDate(DateTime date);

  /// Returns all appointments that overlap with the week starting on [weekStart].
  ///
  /// [weekStart] should be a Monday (ISO 8601).
  Future<List<Appointment>> getAppointmentsForWeek(DateTime weekStart);

  /// Returns all appointments that fall within the calendar month of [month].
  Future<List<Appointment>> getAppointmentsForMonth(DateTime month);

  /// Returns all appointments whose [Appointment.title] or
  /// [Appointment.location] contains [query] (case-insensitive).
  Future<List<Appointment>> searchAppointments(String query);
}
