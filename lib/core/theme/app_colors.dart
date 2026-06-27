import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ===============================
  // BRAND COLORS
  // ===============================

  static const Color primary = Color(0xFF5B4BFF);
  static const Color secondary = Color(0xFFFF6B8A);
  static const Color accent = Color(0xFF22D3EE);

  // ===============================
  // DARK THEME
  // ===============================

  static const Color background = Color(0xFF0B1020);
  static const Color surface = Color(0xFF171C2F);
  static const Color card = Color(0xFF232A45);

  // ===============================
  // TEXT
  // ===============================

  static const Color white = Color(0xFFFFFFFF);

  static const Color textPrimary = Color(0xFFF8FAFC);

  static const Color textSecondary = Color(0xFFB8C1D9);

  static const Color textHint = Color(0xFF7D879C);

  // ===============================
  // BORDER
  // ===============================

  static const Color border = Color(0xFF323B57);

  // ===============================
  // STATUS
  // ===============================

  static const Color success = Color(0xFF22C55E);

  static const Color warning = Color(0xFFF59E0B);

  static const Color error = Color(0xFFEF4444);

  // ===============================
  // INPUT
  // ===============================

  static const Color inputFill = Color(0xFF202741);

  // ===============================
  // BUTTON
  // ===============================

  static const Color button = primary;

  // ===============================
  // GRADIENT
  // ===============================

  static const LinearGradient primaryGradient =
      LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF5B4BFF),
      Color(0xFF7A5CFF),
      Color(0xFFFF6B8A),
    ],
  );

  static const LinearGradient backgroundGradient =
      LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0B1020),
      Color(0xFF141A2E),
      Color(0xFF0B1020),
    ],
  );
}