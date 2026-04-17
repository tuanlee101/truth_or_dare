import '../../../../core/entities/auth_result.dart';

/// Abstract interface for authentication operations.
///
/// Implementations handle Master Password verification, biometric auth,
/// lockout logic, and vault reset.
abstract class AuthRepository {
  /// Returns true if this is the first time the app is launched
  /// (i.e. no Master Password has been set up yet).
  Future<bool> isFirstLaunch();

  /// Stores the hashed Master Password during initial setup.
  ///
  /// Throws [ArgumentError] if [password] does not meet complexity requirements.
  Future<void> setupMasterPassword(String password);

  /// Verifies [password] against the stored hash.
  ///
  /// Returns an [AuthResult] indicating success or failure.
  /// On failure, decrements the remaining attempts counter.
  Future<AuthResult> verifyMasterPassword(String password);

  /// Attempts biometric authentication (Face ID / Touch ID / fingerprint).
  ///
  /// Returns an [AuthResult] indicating success or failure.
  Future<AuthResult> verifyBiometric();

  /// Enables or disables biometric authentication.
  Future<void> enableBiometric(bool enabled);

  /// Returns true if the user has enabled biometric authentication.
  Future<bool> isBiometricEnabled();

  /// Returns true if the device supports biometric authentication.
  Future<bool> isBiometricAvailable();

  /// Increments the failed-attempt counter by one.
  Future<void> incrementFailedAttempts();

  /// Returns the current number of consecutive failed attempts.
  Future<int> getFailedAttempts();

  /// Resets the failed-attempt counter to zero.
  Future<void> resetFailedAttempts();

  /// Returns the end time of the current lockout period, or null if not locked.
  Future<DateTime?> getLockoutEndTime();

  /// Deletes all user data and resets the app to its initial state.
  ///
  /// This is irreversible. The caller must confirm with the user before calling.
  Future<void> resetVault();
}
