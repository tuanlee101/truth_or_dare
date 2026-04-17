import 'package:equatable/equatable.dart';

import '../../../../core/enums/category_type.dart';

/// A category used to organise [PasswordEntry] or [Appointment] items.
class Category extends Equatable {
  /// Unique identifier (UUID).
  final String id;

  /// Display name of the category.
  final String name;

  /// Optional icon code point (e.g. from [Icons]).
  final String? iconCode;

  /// ARGB color value for the category chip/badge.
  final int colorValue;

  /// Which module this category belongs to.
  final CategoryType type;

  const Category({
    required this.id,
    required this.name,
    this.iconCode,
    required this.colorValue,
    required this.type,
  });

  Category copyWith({
    String? id,
    String? name,
    String? iconCode,
    int? colorValue,
    CategoryType? type,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      iconCode: iconCode ?? this.iconCode,
      colorValue: colorValue ?? this.colorValue,
      type: type ?? this.type,
    );
  }

  @override
  List<Object?> get props => [id, name, iconCode, colorValue, type];
}
