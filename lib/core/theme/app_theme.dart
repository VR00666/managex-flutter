import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.midnight,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.hyperBlue,
        secondary: AppColors.starGlow,
        surface: AppColors.deepSpace,
        error: AppColors.error,
        onPrimary: Colors.white,
        onSecondary: AppColors.midnight,
        onSurface: AppColors.onSurface,
        onError: Colors.white,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.sora(fontSize: 40, fontWeight: FontWeight.bold, color: AppColors.onSurface),
        displayMedium: GoogleFonts.sora(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.onSurface),
        headlineLarge: GoogleFonts.sora(fontSize: 26, fontWeight: FontWeight.w600, color: AppColors.onSurface),
        headlineMedium: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.onSurface),
        bodyLarge: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.onSurface),
        bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.onSurfaceVariant),
        labelSmall: GoogleFonts.jetbrainsMono(fontSize: 13, fontWeight: FontWeight.normal, color: AppColors.outline),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.nebula.withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.hyperBlue),
        ),
        hintStyle: GoogleFonts.inter(color: AppColors.outline),
        labelStyle: GoogleFonts.inter(color: AppColors.onSurfaceVariant),
      ),
    );
  }
}
