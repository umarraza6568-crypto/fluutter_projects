import 'package:flutter/material.dart';

/// CherishClub brand colors extracted from the Figma design system.
class AppColors {
  AppColors._();

  // ─── Primary ───────────────────────────────────────────────
  static const Color primary = Color(0xFFE91E63);
  static const Color primaryDark = Color(0xFFC2185B);
  static const Color primaryLight = Color(0xFFF8BBD0);

  // ─── Secondary ─────────────────────────────────────────────
  static const Color secondary = Color(0xFF1A237E);
  static const Color secondaryLight = Color(0xFF3949AB);

  // ─── Neutrals ──────────────────────────────────────────────
  static const Color black = Color(0xFF000000);
  static const Color darkGrey = Color(0xFF333333);
  static const Color grey = Color(0xFF757575);
  static const Color lightGrey = Color(0xFFE0E0E0);
  static const Color backgroundGrey = Color(0xFFF5F5F5);
  static const Color white = Color(0xFFFFFFFF);

  // ─── Accents ───────────────────────────────────────────────
  static const Color gold = Color(0xFFF9A825);
  static const Color lavender = Color(0xFFE8EAF6);
  static const Color softPink = Color(0xFFFCE4EC);

  // ─── Semantic ──────────────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // ─── Gradients ─────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );
}
