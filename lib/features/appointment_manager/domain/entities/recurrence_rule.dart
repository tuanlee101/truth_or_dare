import 'package:equatable/equatable.dart';

import '../../../../core/enums/recurrence_type.dart';

/// Defines the recurrence pattern for a repeating [Appointment].
class RecurrenceRule extends Equatable {
  /// The cycle type (daily, weekly, monthly, yearly).
  final RecurrenceType type;

  /// Optional end date for the recurrence. Null means repeat indefinitely.
  final DateTime? endDate;

  /// Optional maximum number of occurrences. Null means repeat indefinitely.
  /// Capped at 500 to prevent memory overflow.
  final int? occurrences;

  const RecurrenceRule({
    required this.type,
    this.endDate,
    this.occurrences,
  });

  @override
  List<Object?> get props => [type, endDate, occurrences];
}
