import 'package:equatable/equatable.dart';

/// Result returned by authentication operations.
class AuthResult extends Equatable {
  /// Whether the authentication was successful.
  final bool success;

  /// Human-readable error message when [success] is false.
  final String? errorMessage;

  /// Number of remaining attempts before lockout (when applicable).
  final int? remainingAttempts;

  /// The time when the lockout period ends (when applicable).
  final DateTime? lockoutEndTime;

  const AuthResult({
    required this.success,
    this.errorMessage,
    this.remainingAttempts,
    this.lockoutEndTime,
  });

  /// Creates a successful [AuthResult].
  const AuthResult.success()
      : success = true,
        errorMessage = null,
        remainingAttempts = null,
        lockoutEndTime = null;

  /// Creates a failed [AuthResult] with an optional error message.
  const AuthResult.failure({
    this.errorMessage,
    this.remainingAttempts,
    this.lockoutEndTime,
  })  : success = false;

  @override
  List<Object?> get props => [
        success,
        errorMessage,
        remainingAttempts,
        lockoutEndTime,
      ];
}
