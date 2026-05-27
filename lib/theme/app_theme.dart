import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.lavender,
      hintColor: AppColors.textMuted,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: AppColors.bg),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      colorScheme: const ColorScheme.light(
        primary: AppColors.lavender,
        secondary: AppColors.blue,
        surface: Colors.white,
        onSurface: AppColors.bg,
        error: AppColors.coral,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme().copyWith(
        bodyLarge: Style().latin(color: AppColors.bg),
        bodyMedium: Style().latin(color: AppColors.bg),
        bodySmall: Style().latin(color: AppColors.bg),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.lavender,
      hintColor: AppColors.textMuted,
      scaffoldBackgroundColor: AppColors.bg,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg,
        iconTheme: IconThemeData(color: AppColors.text),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.lavender,
        secondary: AppColors.blue,
        surface: AppColors.surface,
        onSurface: AppColors.text,
        error: AppColors.coral,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme().copyWith(
        bodyLarge: Style().latin(color: AppColors.text),
        bodyMedium: Style().latin(color: AppColors.text),
        bodySmall: Style().latin(color: AppColors.text),
      ),
    );
  }
}
