import 'package:equatable/equatable.dart';

/// A single password record stored in the vault.
///
/// The [encryptedPassword] field is always stored in encrypted form.
/// Decryption is handled by [EncryptionService] before presenting to the UI.
class PasswordEntry extends Equatable {
  /// Unique identifier (UUID).
  final String id;

  /// Name of the service or website (e.g. "Gmail", "GitHub").
  final String serviceName;

  /// Username or email associated with the account.
  final String username;

  /// AES-256 encrypted password ciphertext (stored as base64 or raw bytes).
  final String encryptedPassword;

  /// Optional URL of the service.
  final String? url;

  /// Optional free-text notes.
  final String? notes;

  /// Optional reference to a [Category] id.
  final String? categoryId;

  /// Timestamp when this entry was created.
  final DateTime createdAt;

  /// Timestamp when this entry was last updated.
  final DateTime updatedAt;

  const PasswordEntry({
    required this.id,
    required this.serviceName,
    required this.username,
    required this.encryptedPassword,
    this.url,
    this.notes,
    this.categoryId,
    required this.createdAt,
    required this.updatedAt,
  });

  PasswordEntry copyWith({
    String? id,
    String? serviceName,
    String? username,
    String? encryptedPassword,
    String? url,
    String? notes,
    String? categoryId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PasswordEntry(
      id: id ?? this.id,
      serviceName: serviceName ?? this.serviceName,
      username: username ?? this.username,
      encryptedPassword: encryptedPassword ?? this.encryptedPassword,
      url: url ?? this.url,
      notes: notes ?? this.notes,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        serviceName,
        username,
        encryptedPassword,
        url,
        notes,
        categoryId,
        createdAt,
        updatedAt,
      ];
}
