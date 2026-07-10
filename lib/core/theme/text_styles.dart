import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTextStyles {
  static TextStyle get headlineLarge => GoogleFonts.hankenGrotesk(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.onSurface,
        height: 36 / 28,
      );

  static TextStyle get headlineMedium => GoogleFonts.hankenGrotesk(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
        height: 28 / 20,
      );

  static TextStyle get bodyLarge => GoogleFonts.hankenGrotesk(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.onSurface,
        height: 24 / 16,
      );

  static TextStyle get bodyMedium => GoogleFonts.hankenGrotesk(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.onSurface,
        height: 20 / 14,
      );

  static TextStyle get labelMedium => GoogleFonts.hankenGrotesk(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurfaceVariant,
        height: 16 / 12,
        letterSpacing: 0.5,
      );

  static TextStyle get labelSmall => GoogleFonts.hankenGrotesk(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurfaceVariant,
        height: 14 / 11,
      );
}
