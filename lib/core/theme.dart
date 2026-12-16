import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const bg = Color(0xFF101010);

  static const surface = Color(0xFF1A1A1A);

  static const surfaceHigh = Color(0xFF232323);

  static const border = Color(0xFF2C2C2C);

  static const accent = Color(0xFFC5A47E); // Gold (نفس لون الـ splash)

  static const accent2 = Color(0xFF8F7352); // Bronze (دهبي أغمق للتدرجات)

  static const text = Color(0xFFF8F8F6);

  static const muted = Color(0xFF8D8D8D);

  static const warning = Color(0xFFF59E0B);
}

ThemeData buildTheme() {
  final base = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.accent,
      brightness: Brightness.dark,
      surface: AppColors.surface,
      primary: AppColors.accent,
      onPrimary: AppColors.bg, // نص الأزرار الدهبية يبقى غامق عشان يتقري
      secondary: AppColors.accent2,
      onSurface: AppColors.text,
      outline: AppColors.border,
    ),
  );

  return base.copyWith(
    textTheme: GoogleFonts.cairoTextTheme(base.textTheme).apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg,
      elevation: 0,
    ),
  );
}
