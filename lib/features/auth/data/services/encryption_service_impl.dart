import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:pointycastle/export.dart';

import '../../../../core/entities/encrypted_data.dart';
import '../../../../core/enums/password_strength.dart';
import '../../../../core/exceptions/app_exception.dart';
import '../../domain/services/encryption_service.dart';

/// AES-256-GCM implementation of [EncryptionService].
///
/// Key derivation uses PBKDF2-HMAC-SHA256 with 100 000 iterations.
/// File format for [encryptFile] / [decryptFile]:
///   [4 bytes: salt length][salt bytes][4 bytes: iv length][iv bytes]
///   [4 bytes: authTag length][authTag bytes][remaining: ciphertext]
class EncryptionServiceImpl implements EncryptionService {
  static const int _keyLength = 32; // 256 bits
  static const int _saltLength = 16; // 128 bits
  static const int _ivLength = 12; // 96 bits — recommended for GCM
  static const int _authTagLength = 16; // 128 bits
  static const int _pbkdf2Iterations = 100000;

  final SecureRandom _secureRandom = _buildSecureRandom();

  // ---------------------------------------------------------------------------
  // Key derivation
  // ---------------------------------------------------------------------------

  @override
  Future<Uint8List> deriveKey(String masterPassword, Uint8List salt) async {
    final passwordBytes = utf8.encode(masterPassword);

    final params = Pbkdf2Parameters(
      salt,
      _pbkdf2Iterations,
      _keyLength,
    );

    final pbkdf2 = PBKDF2KeyDerivator(HMac(SHA256Digest(), 64));
    pbkdf2.init(params);

    return pbkdf2.process(Uint8List.fromList(passwordBytes));
  }

  // ---------------------------------------------------------------------------
  // Encrypt / Decrypt
  // ---------------------------------------------------------------------------

  @override
  Future<EncryptedData> encrypt(String plaintext, Uint8List key) async {
    final iv = _generateRandom(_ivLength);
    final salt = _generateRandom(_saltLength);
    final plaintextBytes = utf8.encode(plaintext);

    final (ciphertext, authTag) = _aesGcmEncrypt(
      key: key,
      iv: iv,
      plaintext: Uint8List.fromList(plaintextBytes),
    );

    return EncryptedData(
      ciphertext: ciphertext,
      iv: iv,
      authTag: authTag,
      salt: salt,
    );
  }

  @override
  Future<String> decrypt(EncryptedData encryptedData, Uint8List key) async {
    try {
      final plaintext = _aesGcmDecrypt(
        key: key,
        iv: encryptedData.iv,
        ciphertext: encryptedData.ciphertext,
        authTag: encryptedData.authTag,
      );
      return utf8.decode(plaintext);
    } on InvalidCipherTextException catch (e) {
      throw DecryptionException('AES-GCM authentication failed: ${e.message}');
    } catch (e) {
      throw DecryptionException('Decryption failed: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // File encryption / decryption
  // ---------------------------------------------------------------------------

  /// Binary format:
  ///   [4 bytes big-endian: saltLen][saltLen bytes: salt]
  ///   [4 bytes big-endian: ivLen][ivLen bytes: iv]
  ///   [4 bytes big-endian: authTagLen][authTagLen bytes: authTag]
  ///   [remaining bytes: ciphertext]
  @override
  Future<Uint8List> encryptFile(Uint8List data, String masterPassword) async {
    final salt = _generateRandom(_saltLength);
    final iv = _generateRandom(_ivLength);
    final key = await deriveKey(masterPassword, salt);

    final (ciphertext, authTag) = _aesGcmEncrypt(
      key: key,
      iv: iv,
      plaintext: data,
    );

    return _packFileBytes(salt: salt, iv: iv, authTag: authTag, ciphertext: ciphertext);
  }

  @override
  Future<Uint8List> decryptFile(Uint8List encryptedData, String masterPassword) async {
    try {
      final (salt, iv, authTag, ciphertext) = _unpackFileBytes(encryptedData);
      final key = await deriveKey(masterPassword, salt);

      try {
        return _aesGcmDecrypt(
          key: key,
          iv: iv,
          ciphertext: ciphertext,
          authTag: authTag,
        );
      } on InvalidCipherTextException {
        throw const DecryptionException('Wrong master password or corrupted file');
      }
    } on DecryptionException {
      rethrow;
    } on CorruptedBackupException {
      rethrow;
    } catch (e) {
      throw CorruptedBackupException('Failed to parse backup file: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // Password strength evaluation
  // ---------------------------------------------------------------------------

  @override
  PasswordStrength evaluateStrength(String password) {
    final length = password.length;
    final hasUpper = RegExp(r'[A-Z]').hasMatch(password);
    final hasLower = RegExp(r'[a-z]').hasMatch(password);
    final hasDigit = RegExp(r'[0-9]').hasMatch(password);
    final hasSpecial = RegExp(r'[^A-Za-z0-9]').hasMatch(password);

    final charTypes = [hasUpper, hasLower, hasDigit, hasSpecial].where((b) => b).length;

    // weak: length < 8 OR only one character type
    if (length < 8 || charTypes <= 1) {
      return PasswordStrength.weak;
    }

    // veryStrong: length >= 16 with all 4 character types
    if (length >= 16 && charTypes == 4) {
      return PasswordStrength.veryStrong;
    }

    // strong: length >= 12 with 3+ types OR length 8-11 with all 4 types
    if ((length >= 12 && charTypes >= 3) || (length >= 8 && length <= 11 && charTypes == 4)) {
      return PasswordStrength.strong;
    }

    // medium: length 8-11 with 2 character types (already excluded length < 8 and charTypes <= 1)
    return PasswordStrength.medium;
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  /// Encrypts [plaintext] with AES-256-GCM.
  /// Returns (ciphertext, authTag) as separate byte arrays.
  (Uint8List ciphertext, Uint8List authTag) _aesGcmEncrypt({
    required Uint8List key,
    required Uint8List iv,
    required Uint8List plaintext,
  }) {
    final cipher = GCMBlockCipher(AESEngine());
    final params = AEADParameters(
      KeyParameter(key),
      _authTagLength * 8, // tag size in bits
      iv,
      Uint8List(0), // no additional authenticated data
    );
    cipher.init(true, params);

    // pointycastle GCM appends the auth tag to the ciphertext output
    final outputLength = cipher.getOutputSize(plaintext.length);
    final output = Uint8List(outputLength);
    var offset = cipher.processBytes(plaintext, 0, plaintext.length, output, 0);
    offset += cipher.doFinal(output, offset);

    // Split ciphertext and auth tag
    final ciphertext = output.sublist(0, offset - _authTagLength);
    final authTag = output.sublist(offset - _authTagLength, offset);

    return (ciphertext, authTag);
  }

  /// Decrypts [ciphertext] with AES-256-GCM, verifying [authTag].
  /// Throws [InvalidCipherTextException] on authentication failure.
  Uint8List _aesGcmDecrypt({
    required Uint8List key,
    required Uint8List iv,
    required Uint8List ciphertext,
    required Uint8List authTag,
  }) {
    final cipher = GCMBlockCipher(AESEngine());
    final params = AEADParameters(
      KeyParameter(key),
      _authTagLength * 8,
      iv,
      Uint8List(0),
    );
    cipher.init(false, params);

    // Reconstruct the combined ciphertext+authTag that pointycastle expects
    final combined = Uint8List(ciphertext.length + authTag.length);
    combined.setAll(0, ciphertext);
    combined.setAll(ciphertext.length, authTag);

    final outputLength = cipher.getOutputSize(combined.length);
    final output = Uint8List(outputLength);
    var offset = cipher.processBytes(combined, 0, combined.length, output, 0);
    offset += cipher.doFinal(output, offset);

    return output.sublist(0, offset);
  }

  /// Packs salt, iv, authTag, and ciphertext into a single byte array.
  Uint8List _packFileBytes({
    required Uint8List salt,
    required Uint8List iv,
    required Uint8List authTag,
    required Uint8List ciphertext,
  }) {
    final totalLength = 4 + salt.length + 4 + iv.length + 4 + authTag.length + ciphertext.length;
    final buffer = ByteData(totalLength);
    var offset = 0;

    buffer.setUint32(offset, salt.length, Endian.big);
    offset += 4;
    for (final b in salt) {
      buffer.setUint8(offset++, b);
    }

    buffer.setUint32(offset, iv.length, Endian.big);
    offset += 4;
    for (final b in iv) {
      buffer.setUint8(offset++, b);
    }

    buffer.setUint32(offset, authTag.length, Endian.big);
    offset += 4;
    for (final b in authTag) {
      buffer.setUint8(offset++, b);
    }

    for (final b in ciphertext) {
      buffer.setUint8(offset++, b);
    }

    return buffer.buffer.asUint8List();
  }

  /// Unpacks the file bytes produced by [_packFileBytes].
  /// Returns (salt, iv, authTag, ciphertext).
  (Uint8List, Uint8List, Uint8List, Uint8List) _unpackFileBytes(Uint8List bytes) {
    if (bytes.length < 12) {
      throw const CorruptedBackupException('Backup file is too short');
    }

    final data = ByteData.sublistView(bytes);
    var offset = 0;

    Uint8List readChunk() {
      if (offset + 4 > bytes.length) {
        throw const CorruptedBackupException('Unexpected end of backup file');
      }
      final length = data.getUint32(offset, Endian.big);
      offset += 4;
      if (offset + length > bytes.length) {
        throw const CorruptedBackupException('Backup file segment out of bounds');
      }
      final chunk = bytes.sublist(offset, offset + length);
      offset += length;
      return chunk;
    }

    final salt = readChunk();
    final iv = readChunk();
    final authTag = readChunk();
    final ciphertext = bytes.sublist(offset);

    return (salt, iv, authTag, ciphertext);
  }

  Uint8List _generateRandom(int length) {
    return _secureRandom.nextBytes(length);
  }

  static SecureRandom _buildSecureRandom() {
    final secureRandom = FortunaRandom();
    final seedSource = Random.secure();
    final seeds = List<int>.generate(32, (_) => seedSource.nextInt(256));
    secureRandom.seed(KeyParameter(Uint8List.fromList(seeds)));
    return secureRandom;
  }
}
