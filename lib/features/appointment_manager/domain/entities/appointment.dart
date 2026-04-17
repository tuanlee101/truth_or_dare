import 'package:equatable/equatable.dart';

import 'recurrence_rule.dart';
import 'reminder.dart';

/// A scheduled event or meeting.
class Appointment extends Equatable {
  /// Unique identifier (UUID).
  final String id;

  /// Title of the appointment (required).
  final String title;

  /// Start date and time (required).
  final DateTime startTime;

  /// End date and time (required). Must be strictly after [startTime].
  final DateTime endTime;

  /// Optional location of the appointment.
  final String? location;

  /// Optional description or notes.
  final String? description;

  /// Optional reference to a [Category] id.
  final String? categoryId;

  /// Optional recurrence rule for repeating appointments.
  final RecurrenceRule? recurrence;

  /// List of reminders associated with this appointment.
  final List<Reminder> reminders;

  /// Timestamp when this appointment was created.
  final DateTime createdAt;

  /// Timestamp when this appointment was last updated.
  final DateTime updatedAt;

  const Appointment({
    required this.id,
    required this.title,
    required this.startTime,
    required this.endTime,
    this.location,
    this.description,
    this.categoryId,
    this.recurrence,
    required this.reminders,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Returns true if [endTime] is strictly after [startTime].
  bool get isValid => endTime.isAfter(startTime);

  Appointment copyWith({
    String? id,
    String? title,
    DateTime? startTime,
    DateTime? endTime,
    String? location,
    String? description,
    String? categoryId,
    RecurrenceRule? recurrence,
    List<Reminder>? reminders,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Appointment(
      id: id ?? this.id,
      title: title ?? this.title,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      location: location ?? this.location,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      recurrence: recurrence ?? this.recurrence,
      reminders: reminders ?? this.reminders,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        startTime,
        endTime,
        location,
        description,
        categoryId,
        recurrence,
        reminders,
        createdAt,
        updatedAt,
      ];
}
