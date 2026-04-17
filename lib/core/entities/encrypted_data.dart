import 'dart:typed_data';

import 'package:equatable/equatable.dart';

/// Holds the output of an AES-256-GCM encryption operation.
class EncryptedData extends Equatable {
  /// The encrypted ciphertext bytes.
  final Uint8List ciphertext;

  /// The Initialization Vector used during encryption.
  final Uint8List iv;

  /// The GCM authentication tag for integrity verification.
  final Uint8List authTag;

  /// The PBKDF2 salt used to derive the encryption key.
  final Uint8List salt;

  const EncryptedData({
    required this.ciphertext,
    required this.iv,
    required this.authTag,
    required this.salt,
  });

  @override
  List<Object?> get props => [ciphertext, iv, authTag, salt];
}
