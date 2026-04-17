/// Base exception class for all application-level errors.
class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => 'AppException: $message${code != null ? ' (code: $code)' : ''}';
}

/// Thrown when decryption fails (e.g., wrong key or corrupted data).
class DecryptionException extends AppException {
  const DecryptionException([super.message = 'Decryption failed'])
      : super(code: 'DECRYPTION_FAILED');
}

/// Thrown when a backup file is corrupted or has an invalid format.
class CorruptedBackupException extends AppException {
  const CorruptedBackupException(
      [super.message = 'Backup file is corrupted or invalid'])
      : super(code: 'CORRUPTED_BACKUP');
}

/// Thrown when the provided master password does not match the stored one.
class WrongPasswordException extends AppException {
  const WrongPasswordException([super.message = 'Wrong master password'])
      : super(code: 'WRONG_PASSWORD');
}
