/// Defines how far in advance a reminder should be sent before an appointment.
enum ReminderOffset {
  /// 5 minutes before.
  fiveMinutes,

  /// 10 minutes before.
  tenMinutes,

  /// 15 minutes before.
  fifteenMinutes,

  /// 30 minutes before.
  thirtyMinutes,

  /// 1 hour before.
  oneHour,

  /// 2 hours before.
  twoHours,

  /// 1 day before.
  oneDay,
}

/// Extension to get the duration in minutes for each [ReminderOffset].
extension ReminderOffsetDuration on ReminderOffset {
  Duration get duration {
    switch (this) {
      case ReminderOffset.fiveMinutes:
        return const Duration(minutes: 5);
      case ReminderOffset.tenMinutes:
        return const Duration(minutes: 10);
      case ReminderOffset.fifteenMinutes:
        return const Duration(minutes: 15);
      case ReminderOffset.thirtyMinutes:
        return const Duration(minutes: 30);
      case ReminderOffset.oneHour:
        return const Duration(hours: 1);
      case ReminderOffset.twoHours:
        return const Duration(hours: 2);
      case ReminderOffset.oneDay:
        return const Duration(days: 1);
    }
  }
}
