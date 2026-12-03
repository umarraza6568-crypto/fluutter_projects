import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,

  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF2563EB),
    brightness: Brightness.light,
  ),

  scaffoldBackgroundColor: const Color(0xFFF5F7FB),

  
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    foregroundColor: Color(0xFF111827),
    elevation: 0,
    centerTitle: false,

    titleTextStyle: TextStyle(
      color: Color(0xFF111827),
      fontSize: 22,
      fontWeight: FontWeight.w700,
    ),
  ),

  // =========================
  // INPUT FIELDS
  // =========================
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,

    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),

    hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 15),

    prefixIconColor: const Color(0xFF6B7280),
    suffixIconColor: const Color(0xFF2563EB),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Color(0xFFE5E7EB), width: 1),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
    ),
  ),

  // =========================
  // CARDS
  // =========================
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 0,

    margin: EdgeInsets.zero,

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(22),
      side: const BorderSide(color: Color(0xFFE5E7EB), width: 1),
    ),
  ),

  // =========================
  // BUTTON
  // =========================
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF2563EB),
      foregroundColor: Colors.white,

      elevation: 0,

      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    ),
  ),

  // =========================
  // ICON BUTTON
  // =========================
  iconButtonTheme: IconButtonThemeData(
    style: IconButton.styleFrom(foregroundColor: const Color(0xFF2563EB)),
  ),

  // =========================
  // DIVIDER
  // =========================
  dividerTheme: const DividerThemeData(
    color: Color(0xFFE5E7EB),
    thickness: 1,
    space: 1,
  ),

  // =========================
  // TEXT
  // =========================
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
      color: Color(0xFF111827),
      fontSize: 32,
      fontWeight: FontWeight.w700,
    ),

    headlineMedium: TextStyle(
      color: Color(0xFF111827),
      fontSize: 26,
      fontWeight: FontWeight.w700,
    ),

    titleLarge: TextStyle(
      color: Color(0xFF111827),
      fontSize: 22,
      fontWeight: FontWeight.w700,
    ),

    titleMedium: TextStyle(
      color: Color(0xFF1F2937),
      fontSize: 17,
      fontWeight: FontWeight.w600,
    ),

    bodyLarge: TextStyle(color: Color(0xFF374151), fontSize: 16),

    bodyMedium: TextStyle(color: Color(0xFF6B7280), fontSize: 14),

    bodySmall: TextStyle(color: Color(0xFF9CA3AF), fontSize: 12),
  ),
);
