import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notimoni/core/theme/app_colors.dart';

abstract final class AppTheme {
  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: AppColors.action,
        secondary: AppColors.accent,
        tertiary: AppColors.tertiary,
        surface: AppColors.tertiary,
      ),
      cardColor: Colors.white,
      textTheme: GoogleFonts.urbanistTextTheme(base.textTheme).copyWith(
        titleLarge: GoogleFonts.urbanist(
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        bodyMedium: GoogleFonts.urbanist(color: AppColors.textSecondary),
      ),
    );
  }

  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.action,
        secondary: AppColors.accent,
        tertiary: AppColors.tertiary,
      ),
      cardColor: AppColors.cardDark,
      textTheme: GoogleFonts.urbanistTextTheme(base.textTheme).copyWith(
        titleLarge: GoogleFonts.urbanist(
          fontWeight: FontWeight.w700,
          color: AppColors.textDark,
        ),
        bodyMedium: GoogleFonts.urbanist(color: AppColors.textDark),
      ),
    );
  }
}
