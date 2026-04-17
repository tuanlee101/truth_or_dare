import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../core/enums/habit_frequency.dart';

/// A habit that the user wants to track.
class Habit extends Equatable {
  /// Unique identifier (UUID).
  final String id;

  /// Display name of the habit (required).
  final String name;

  /// Optional description or notes about the habit.
  final String? description;

  /// How often the habit should be performed.
  final HabitFrequency frequency;

  /// Days of the week on which the habit is scheduled.
  /// Only relevant when [frequency] is [HabitFrequency.specificDays].
  /// Values: 1 = Monday … 7 = Sunday (ISO 8601).
  final List<int>? weekdays;

  /// Optional time of day for the reminder notification.
  final TimeOfDay? reminderTime;

  /// Whether the reminder notification is enabled.
  final bool reminderEnabled;

  /// ARGB color value used to visually distinguish this habit.
  final int colorValue;

  /// Optional icon code point (e.g. from [Icons]).
  final String? iconCode;

  /// Timestamp when this habit was created.
  final DateTime createdAt;

  const Habit({
    required this.id,
    required this.name,
    this.description,
    required this.frequency,
    this.weekdays,
    this.reminderTime,
    required this.reminderEnabled,
    required this.colorValue,
    this.iconCode,
    required this.createdAt,
  });

  Habit copyWith({
    String? id,
    String? name,
    String? description,
    HabitFrequency? frequency,
    List<int>? weekdays,
    TimeOfDay? reminderTime,
    bool? reminderEnabled,
    int? colorValue,
    String? iconCode,
    DateTime? createdAt,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      frequency: frequency ?? this.frequency,
      weekdays: weekdays ?? this.weekdays,
      reminderTime: reminderTime ?? this.reminderTime,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      colorValue: colorValue ?? this.colorValue,
      iconCode: iconCode ?? this.iconCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        frequency,
        weekdays,
        reminderTime,
        reminderEnabled,
        colorValue,
        iconCode,
        createdAt,
      ];
}
