import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFFC6FF00);
  static const Color background = Color(0xFF000000);
  static const Color cardBg = Color(0xFF111111);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color textMain = Colors.white;
  static const Color textSecondary = Color(0xFF888888);
  static const Color error = Color(0xFFFF4B4B);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      fontFamily: 'Outfit',
      textTheme: const TextTheme(
        displayMedium: TextStyle(
          color: textMain,
          fontSize: 80,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: textMain,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          color: textMain,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: textSecondary,
          fontSize: 14,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFF222222), width: 1),
        ),
        elevation: 0,
      ),
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: primary,
        surface: cardBg,
        error: error,
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF9FAFB),
      primaryColor: primary,
      fontFamily: 'Outfit',
      textTheme: const TextTheme(
        displayMedium: TextStyle(
          color: Colors.black87,
          fontSize: 80,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: Colors.black87,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          color: Colors.black87,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: Colors.black54,
          fontSize: 14,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFF1F5F9), width: 1),
        ),
        elevation: 2,
        shadowColor: Colors.black12,
      ),
      iconTheme: const IconThemeData(color: Colors.black87),
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: primary,
        surface: Colors.white,
        error: error,
      ),
    );
  }
}
