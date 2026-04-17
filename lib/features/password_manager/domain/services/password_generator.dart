import '../../../../core/entities/password_generator_config.dart';
import '../../../../core/enums/password_strength.dart';

/// Abstract interface for generating random passwords and evaluating strength.
abstract class PasswordGenerator {
  /// Generates a random password that satisfies [config].
  ///
  /// The generated password:
  /// - Has exactly [PasswordGeneratorConfig.length] characters.
  /// - Contains only characters from the enabled groups.
  /// - Contains at least one character from each enabled group.
  ///
  /// Throws [ArgumentError] if no character group is enabled in [config].
  String generate(PasswordGeneratorConfig config);

  /// Evaluates the strength of [password] and returns a [PasswordStrength] level.
  PasswordStrength evaluateStrength(String password);
}
