import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme Colors
  static const Color primaryLight = Color(0xFF4A90E2);
  static const Color primaryVariantLight = Color(0xFF357ABD);
  static const Color secondaryLight = Color(0xFFFF6B6B);
  static const Color backgroundLight = Color(0xFFF5F7FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color errorLight = Color(0xFFE74C3C);
  static const Color onPrimaryLight = Color(0xFFFFFFFF);
  static const Color onSecondaryLight = Color(0xFFFFFFFF);
  static const Color onBackgroundLight = Color(0xFF2C3E50);
  static const Color onSurfaceLight = Color(0xFF2C3E50);
  static const Color onErrorLight = Color(0xFFFFFFFF);

  // Dark Theme Colors
  static const Color primaryDark = Color(0xFF5AA3F0);
  static const Color primaryVariantDark = Color(0xFF4A90E2);
  static const Color secondaryDark = Color(0xFFFF8A80);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color errorDark = Color(0xFFCF6679);
  static const Color onPrimaryDark = Color(0xFF000000);
  static const Color onSecondaryDark = Color(0xFF000000);
  static const Color onBackgroundDark = Color(0xFFE0E0E0);
  static const Color onSurfaceDark = Color(0xFFE0E0E0);
  static const Color onErrorDark = Color(0xFF000000);

  // Task Colors for Light Theme
  static const List<Color> taskColorsLight = [
    Color(0xFF4A90E2), // Blue
    Color(0xFFFF6B6B), // Red
    Color(0xFF4ECDC4), // Teal
    Color(0xFFFFE66D), // Yellow
    Color(0xFF95E1D3), // Mint
    Color(0xFFFF8A80), // Pink
    Color(0xFFB388FF), // Purple
    Color(0xFF81C784), // Green
  ];

  // Task Colors for Dark Theme
  static const List<Color> taskColorsDark = [
    Color(0xFF5AA3F0), // Blue
    Color(0xFFFF8A80), // Red
    Color(0xFF4DD0E1), // Teal
    Color(0xFFFFF176), // Yellow
    Color(0xFFA5D6A7), // Mint
    Color(0xFFF48FB1), // Pink
    Color(0xFFCE93D8), // Purple
    Color(0xFF90CAF9), // Green
  ];

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: primaryLight,
        secondary: secondaryLight,
        surface: surfaceLight,
        error: errorLight,
        onPrimary: onPrimaryLight,
        onSecondary: onSecondaryLight,
        onSurface: onSurfaceLight,
        onError: onErrorLight,
      ),
      scaffoldBackgroundColor: backgroundLight,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryLight,
        foregroundColor: onPrimaryLight,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: onPrimaryLight,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceLight,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryLight,
          foregroundColor: onPrimaryLight,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryLight, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: onBackgroundLight),
        displayMedium: TextStyle(color: onBackgroundLight),
        displaySmall: TextStyle(color: onBackgroundLight),
        headlineLarge: TextStyle(color: onBackgroundLight),
        headlineMedium: TextStyle(color: onBackgroundLight),
        headlineSmall: TextStyle(color: onBackgroundLight),
        titleLarge: TextStyle(color: onBackgroundLight),
        titleMedium: TextStyle(color: onBackgroundLight),
        titleSmall: TextStyle(color: onBackgroundLight),
        bodyLarge: TextStyle(color: onBackgroundLight),
        bodyMedium: TextStyle(color: onBackgroundLight),
        bodySmall: TextStyle(color: onBackgroundLight),
        labelLarge: TextStyle(color: onBackgroundLight),
        labelMedium: TextStyle(color: onBackgroundLight),
        labelSmall: TextStyle(color: onBackgroundLight),
      ),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primaryDark,
        secondary: secondaryDark,
        surface: surfaceDark,
        error: errorDark,
        onPrimary: onPrimaryDark,
        onSecondary: onSecondaryDark,
        onSurface: onSurfaceDark,
        onError: onErrorDark,
      ),
      scaffoldBackgroundColor: backgroundDark,
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceDark,
        foregroundColor: onSurfaceDark,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: onSurfaceDark,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceDark,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryDark,
          foregroundColor: onPrimaryDark,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey.shade800,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade600),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade600),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryDark, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: onBackgroundDark),
        displayMedium: TextStyle(color: onBackgroundDark),
        displaySmall: TextStyle(color: onBackgroundDark),
        headlineLarge: TextStyle(color: onBackgroundDark),
        headlineMedium: TextStyle(color: onBackgroundDark),
        headlineSmall: TextStyle(color: onBackgroundDark),
        titleLarge: TextStyle(color: onBackgroundDark),
        titleMedium: TextStyle(color: onBackgroundDark),
        titleSmall: TextStyle(color: onBackgroundDark),
        bodyLarge: TextStyle(color: onBackgroundDark),
        bodyMedium: TextStyle(color: onBackgroundDark),
        bodySmall: TextStyle(color: onBackgroundDark),
        labelLarge: TextStyle(color: onBackgroundDark),
        labelMedium: TextStyle(color: onBackgroundDark),
        labelSmall: TextStyle(color: onBackgroundDark),
      ),
    );
  }

  // Helper method to get task colors based on theme
  static List<Color> getTaskColors(bool isDarkMode) {
    return isDarkMode ? taskColorsDark : taskColorsLight;
  }

  // Helper method to get contrast color for text on colored backgrounds
  static Color getContrastColor(Color backgroundColor) {
    // Calculate luminance
    final luminance = backgroundColor.computeLuminance();
    // Return white for dark colors, black for light colors
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}
