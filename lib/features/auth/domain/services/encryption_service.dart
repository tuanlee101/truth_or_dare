import 'dart:typed_data';

import '../../../../core/entities/encrypted_data.dart';
import '../../../../core/enums/password_strength.dart';

/// Abstract interface for AES-256-GCM encryption and key derivation.
///
/// All sensitive data (passwords, backup files) must be processed through
/// this service before being persisted.
abstract class EncryptionService {
  /// Derives a 256-bit encryption key from [masterPassword] using PBKDF2.
  ///
  /// [salt] must be a cryptographically random 16-byte value.
  Future<Uint8List> deriveKey(String masterPassword, Uint8List salt);

  /// Encrypts [plaintext] with AES-256-GCM using [key].
  ///
  /// Returns an [EncryptedData] containing the ciphertext, IV, auth tag,
  /// and the salt used for key derivation.
  Future<EncryptedData> encrypt(String plaintext, Uint8List key);

  /// Decrypts [encryptedData] using [key].
  ///
  /// Throws [DecryptionException] if the key is wrong or the data is corrupted.
  Future<String> decrypt(EncryptedData encryptedData, Uint8List key);

  /// Encrypts raw [data] bytes for a backup file using [masterPassword].
  ///
  /// Internally derives a key from [masterPassword] and embeds the salt
  /// in the output so it can be recovered during decryption.
  Future<Uint8List> encryptFile(Uint8List data, String masterPassword);

  /// Decrypts a backup file previously encrypted with [encryptFile].
  ///
  /// Throws [DecryptionException] if [masterPassword] is wrong.
  /// Throws [CorruptedBackupException] if the file format is invalid.
  Future<Uint8List> decryptFile(Uint8List encryptedData, String masterPassword);

  /// Evaluates the strength of [password] and returns a [PasswordStrength] level.
  PasswordStrength evaluateStrength(String password);
}
