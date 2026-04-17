import 'package:equatable/equatable.dart';

import '../../../../core/enums/reminder_offset.dart';

/// A reminder notification associated with an [Appointment].
class Reminder extends Equatable {
  /// Unique identifier (UUID).
  final String id;

  /// How far in advance the reminder should fire.
  final ReminderOffset offset;

  const Reminder({
    required this.id,
    required this.offset,
  });

  @override
  List<Object?> get props => [id, offset];
}
