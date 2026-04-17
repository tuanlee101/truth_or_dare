/// Abstract interface for exporting and importing encrypted backup files.
abstract class BackupService {
  /// Exports all user data to an encrypted `.pmbackup` file.
  ///
  /// [masterPassword] is used to encrypt the file.
  /// Returns the absolute file path of the created backup file.
  ///
  /// Throws [AppException] if the export fails (e.g. insufficient storage).
  Future<String> exportData(String masterPassword);

  /// Imports and restores data from an encrypted `.pmbackup` file.
  ///
  /// [filePath] is the absolute path to the backup file.
  /// [masterPassword] must match the password used during export.
  ///
  /// Throws [WrongPasswordException] if [masterPassword] is incorrect.
  /// Throws [CorruptedBackupException] if the file is invalid or corrupted.
  Future<void> importData(String filePath, String masterPassword);
}
