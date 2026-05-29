import 'package:flutter/material.dart';

class AppTheme {
  // ── Palette ──────────────────────────────────────────────────────────────
  static const Color background    = Color(0xFF050A18);
  static const Color surface       = Color(0xFF0D1526);
  static const Color surfaceLight  = Color(0xFF152035);
  static const Color accent        = Color(0xFF00D4FF);
  static const Color accentGold    = Color(0xFFFFB830);
  static const Color accentGreen   = Color(0xFF00FF9D);
  static const Color accentRed     = Color(0xFFFF4E6A);
  static const Color textPrimary   = Color(0xFFE8F0FF);
  static const Color textSecondary = Color(0xFF7A8DB3);
  static const Color border        = Color(0xFF1E3050);

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(
      primary: accent,
      secondary: accentGold,
      surface: surface,
      error: accentRed,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
      iconTheme: IconThemeData(color: accent),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        side: BorderSide(color: border, width: 1),
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: textPrimary, fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: 1.5),
      displayMedium: TextStyle(color: textPrimary, fontSize: 24, fontWeight: FontWeight.w700, letterSpacing: 1.2),
      titleLarge: TextStyle(color: textPrimary, fontSize: 18, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(color: textPrimary, fontSize: 15, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(color: textPrimary, fontSize: 14),
      bodyMedium: TextStyle(color: textSecondary, fontSize: 13),
      labelSmall: TextStyle(color: textSecondary, fontSize: 11, letterSpacing: 1.0),
    ),
    dividerColor: border,
    iconTheme: const IconThemeData(color: textSecondary),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: accent,
      foregroundColor: background,
    ),
  );
}
