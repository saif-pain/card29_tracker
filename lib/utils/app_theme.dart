import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    // Color system
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF00C2FF),
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFF00C2FF),
      secondary: const Color(0xFFFFC107),
      surface: const Color(0xFF171717),
    ),

    // Background
    scaffoldBackgroundColor: const Color(0xFF0A0A0A),

    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF111111),
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
      ),
      iconTheme: IconThemeData(
        color: Color(0xFF00C2FF),
      ),
    ),

    // Cards used in your UI
    cardTheme: CardThemeData(
      color: const Color(0xFF171717),
      elevation: 5,
      shadowColor: Colors.black54,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF00C2FF),
        foregroundColor: Colors.black,
        elevation: 4,
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    ),

    // Dropdown / Input fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1C1C1C),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xFF00C2FF),
          width: 2,
        ),
      ),
    ),

    // Text style
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        color: Colors.white70,
        fontSize: 16,
      ),
      bodyMedium: TextStyle(
        color: Colors.white60,
        fontSize: 14,
      ),
    ),

    // Icons
    iconTheme: const IconThemeData(
      color: Color(0xFF00C2FF),
      size: 24,
    ),

    dividerColor: Colors.white12,
  );
}