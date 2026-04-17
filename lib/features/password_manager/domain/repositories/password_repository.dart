import '../entities/category.dart';
import '../entities/password_entry.dart';

/// Abstract interface for CRUD operations on [PasswordEntry] and [Category].
abstract class PasswordRepository {
  // ── Password Entries ──────────────────────────────────────────────────────

  /// Returns all password entries sorted alphabetically by [PasswordEntry.serviceName].
  Future<List<PasswordEntry>> getAllEntries();

  /// Returns the entry with the given [id], or null if not found.
  Future<PasswordEntry?> getEntryById(String id);

  /// Persists a new [entry] to local storage.
  Future<void> createEntry(PasswordEntry entry);

  /// Updates an existing [entry] in local storage.
  Future<void> updateEntry(PasswordEntry entry);

  /// Deletes the entry with the given [id].
  Future<void> deleteEntry(String id);

  /// Returns all entries whose [PasswordEntry.serviceName] or
  /// [PasswordEntry.username] contains [query] (case-insensitive).
  Future<List<PasswordEntry>> searchEntries(String query);

  // ── Categories ────────────────────────────────────────────────────────────

  /// Returns all password categories.
  Future<List<Category>> getAllCategories();

  /// Persists a new [category] to local storage.
  Future<void> createCategory(Category category);

  /// Updates an existing [category] in local storage.
  Future<void> updateCategory(Category category);

  /// Deletes the category with the given [id].
  Future<void> deleteCategory(String id);
}
