import 'package:flutter/material.dart';

class AppTheme {
  // Colors
  static const Color primaryRed = Color(0xFFE53935);
  static const Color darkRed = Color(0xFFB71C1C);
  static const Color roseGold = Color(0xFFE8A598);
  static const Color deepPurple = Color(0xFF4A148C);
  static const Color softPink = Color(0xFFF48FB1);
  static const Color darkBackground = Color(0xFF1A0A0A);
  static const Color cardDark = Color(0xFF2D1515);
  static const Color cardTruth = Color(0xFF1A237E);
  static const Color cardDare = Color(0xFF880E4F);
  static const Color cardPenalty = Color(0xFF1B5E20);
  static const Color goldAccent = Color(0xFFFFD700);

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A0A0A),
      Color(0xFF2D0A1A),
      Color(0xFF1A0A2D),
    ],
  );

  static const LinearGradient truthGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A237E), Color(0xFF283593), Color(0xFF3949AB)],
  );

  static const LinearGradient dareGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF880E4F), Color(0xFFAD1457), Color(0xFFC2185B)],
  );

  static const LinearGradient penaltyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF388E3C)],
  );

  static const LinearGradient buttonTruth = LinearGradient(
    colors: [Color(0xFF3949AB), Color(0xFF5C6BC0)],
  );

  static const LinearGradient buttonDare = LinearGradient(
    colors: [Color(0xFFC2185B), Color(0xFFE91E63)],
  );

  static BoxDecoration cardDecoration(LinearGradient gradient) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: gradient.colors.first.withOpacity(0.4),
          blurRadius: 20,
          spreadRadius: 2,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}
