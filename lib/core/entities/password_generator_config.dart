import 'package:equatable/equatable.dart';

/// Configuration for the password generator.
class PasswordGeneratorConfig extends Equatable {
  /// Desired password length. Must be between 8 and 64 (inclusive).
  final int length;

  /// Whether to include uppercase letters (A–Z).
  final bool includeUppercase;

  /// Whether to include lowercase letters (a–z).
  final bool includeLowercase;

  /// Whether to include digits (0–9).
  final bool includeDigits;

  /// Whether to include special characters (e.g. !@#\$%^&*).
  final bool includeSpecial;

  const PasswordGeneratorConfig({
    required this.length,
    required this.includeUppercase,
    required this.includeLowercase,
    required this.includeDigits,
    required this.includeSpecial,
  });

  /// Default configuration: 16 characters, all character groups enabled.
  const PasswordGeneratorConfig.defaults()
      : length = 16,
        includeUppercase = true,
        includeLowercase = true,
        includeDigits = true,
        includeSpecial = true;

  /// Returns true if at least one character group is enabled.
  bool get hasAtLeastOneGroup =>
      includeUppercase || includeLowercase || includeDigits || includeSpecial;

  @override
  List<Object?> get props => [
        length,
        includeUppercase,
        includeLowercase,
        includeDigits,
        includeSpecial,
      ];
}
