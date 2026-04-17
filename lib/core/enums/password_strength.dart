/// Represents the strength level of a password.
enum PasswordStrength {
  /// Weak password — does not meet basic security requirements.
  weak,

  /// Medium strength — meets some but not all security requirements.
  medium,

  /// Strong password — meets most security requirements.
  strong,

  /// Very strong password — meets all security requirements with high entropy.
  veryStrong,
}

/// Extension to get a human-readable label for each [PasswordStrength].
extension PasswordStrengthLabel on PasswordStrength {
  String get label {
    switch (this) {
      case PasswordStrength.weak:
        return 'Yếu';
      case PasswordStrength.medium:
        return 'Trung bình';
      case PasswordStrength.strong:
        return 'Mạnh';
      case PasswordStrength.veryStrong:
        return 'Rất mạnh';
    }
  }
}
