// Feature: personal-manager-app, Property 1: encrypt-decrypt round trip
// For any valid password string and master password, encrypt then decrypt returns original

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kiri_check/kiri_check.dart';

import 'package:truth_or_dare/features/auth/data/services/encryption_service_impl.dart';

/// Validates: Requirements 2.2, 1.7
///
/// A valid Master Password must:
///   - length >= 8
///   - contain at least one uppercase letter
///   - contain at least one digit
///   - contain at least one special character

// ---------------------------------------------------------------------------
// Generators
// ---------------------------------------------------------------------------

/// Generates a random Unicode string with 1–500 characters.
///
/// Uses UTF-32 encoding to ensure only valid Unicode scalar values are
/// generated (no lone surrogates), so the string round-trips cleanly
/// through UTF-8 encode/decode.
Arbitrary<String> _unicodePlaintext() {
  return string(
    minLength: 1,
    maxLength: 500,
    characterSet: CharacterSet.all(CharacterEncoding.utf32),
  );
}

/// Generates a random valid Master Password.
///
/// Strategy: build from fixed required parts + random filler so that
/// every generated password satisfies the validity rules.
Arbitrary<String> _validMasterPassword() {
  // We combine:
  //   - one uppercase letter (A–Z)
  //   - one digit (0–9)
  //   - one special character from a fixed set
  //   - filler lowercase letters to reach a total length of 8–20
  final upperArb = string(
    minLength: 1,
    maxLength: 1,
    characterSet: CharacterSet.upper(CharacterEncoding.ascii),
  );
  final digitArb = string(
    minLength: 1,
    maxLength: 1,
    characterSet: CharacterSet.digit(CharacterEncoding.ascii),
  );
  final specialArb = constantFrom(const [
    '!', '@', '#', '\$', '%', '^', '&', '*', '(', ')',
    '-', '_', '+', '=', '[', ']', '{', '}', '|', ';',
    ':', ',', '.', '?', '/',
  ]);
  final fillerArb = string(
    minLength: 5,
    maxLength: 17,
    characterSet: CharacterSet.lower(CharacterEncoding.ascii),
  );

  return combine4(upperArb, digitArb, specialArb, fillerArb).map(
    (tuple) {
      final (upper, digit, special, filler) = tuple;
      // Interleave the required characters so the password is not trivially
      // predictable, while still satisfying all validity constraints.
      return upper + digit + special + filler;
    },
  );
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  final service = EncryptionServiceImpl();

  // Configure kiri_check to run at least 100 iterations.
  KiriCheck.maxExamples = 100;

  group('EncryptionService — Property 1: encrypt-decrypt round trip', () {
    /// **Validates: Requirements 2.2, 1.7**
    ///
    /// For any valid plaintext string and any valid Master Password,
    /// `decrypt(encrypt(plaintext, key), key) == plaintext`.
    property(
      'decrypt(encrypt(plaintext, key), key) == plaintext '
      'for random Unicode strings and valid master passwords',
      () {
        forAll(
          combine2(_unicodePlaintext(), _validMasterPassword()),
          (tuple) async {
            final (plaintext, masterPassword) = tuple;

            // Derive a key from the master password using a fresh random salt.
            final salt = Uint8List(16); // zero salt is fine for testing
            final key = await service.deriveKey(masterPassword, salt);

            // Encrypt then decrypt.
            final encrypted = await service.encrypt(plaintext, key);
            final decrypted = await service.decrypt(encrypted, key);

            expect(
              decrypted,
              equals(plaintext),
              reason: 'Round-trip failed for plaintext of length '
                  '${plaintext.length} with master password '
                  '"$masterPassword"',
            );
          },
          maxExamples: 100,
        );
      },
    );
  });
}
