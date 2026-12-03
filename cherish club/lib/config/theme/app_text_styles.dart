import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// CherishClub typography from Figma:
/// - **Poppins** for Titles & Subtitles
/// - **League Spartan** for Body Text
class AppTextStyles {
  AppTextStyles._();

  // ─── Poppins – Headings ────────────────────────────────────
  static TextStyle get headlineLarge => GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static TextStyle get headlineMedium => GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static TextStyle get headlineSmall => GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static TextStyle get titleLarge => GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static TextStyle get titleMedium => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static TextStyle get titleSmall => GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  );

  // ─── League Spartan – Body ─────────────────────────────────
  static TextStyle get bodyLarge => GoogleFonts.leagueSpartan(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.darkGrey,
  );

  static TextStyle get bodyMedium => GoogleFonts.leagueSpartan(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.darkGrey,
  );

  static TextStyle get bodySmall => GoogleFonts.leagueSpartan(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.grey,
  );

  // ─── Button Text ───────────────────────────────────────────
  static TextStyle get buttonText => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle get buttonTextSmall => GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
  );

  // ─── Captions / Labels ────────────────────────────────────
  static TextStyle get caption => GoogleFonts.leagueSpartan(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.grey,
  );

  static TextStyle get label => GoogleFonts.poppins(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.grey,
  );
}
