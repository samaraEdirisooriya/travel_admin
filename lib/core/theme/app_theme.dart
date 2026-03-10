import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Premium Night Mode Colors (Solid, Blended, Elegant Dark Mood)
  static const Color nightBg = Color(0xFF181824); // Deep charcoal background
  static const Color nightSurface = Color(
    0xFF222230,
  ); // Slightly lighter for cards
  static const Color nightSidebar = Color(0xFF181824); // Matches background

  // Refined Accents (No stark neon)
  static const Color accentTeal = Color(0xFF14A0A6);
  static const Color accentOrange = Color(0xFFE5A158);
  static const Color accentBlue = Color(0xFF538AF4);
  static const Color accentPink = Color(0xFFE66A6A);

  static const Color textLight = Color(0xFFEAEAEA); // Soft off-white
  static const Color textLightDim = Color(0xFF888899); // Subdued grayish text

  // Premium Day Mode Colors (Solid, Modern, Fancy)
  static const Color dayBg = Color(0xFFF0F2F5); // Soft cool grey background
  static const Color daySurface = Color(
    0xFFFFFFFF,
  ); // Crisp white surface for contrast
  static const Color textDark = Color(0xFF20202A); // Almost black, soft
  static const Color textDarkDim = Color(0xFF707080); // Muted slate text

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: accentTeal,
      scaffoldBackgroundColor: dayBg,
      fontFamily: GoogleFonts.outfit().fontFamily,
      colorScheme: const ColorScheme.light(
        primary: accentBlue,
        secondary: accentTeal,
        tertiary: accentOrange,
        error: accentPink,
        surface: daySurface,
        onSurface: textDark,
        onSurfaceVariant: textDarkDim,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.outfit(
          fontSize: 40,
          fontWeight: FontWeight.w800,
          color: textDark,
        ),
        headlineLarge: GoogleFonts.outfit(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: textDark,
        ),
        headlineMedium: GoogleFonts.outfit(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: textDark,
        ),
        titleLarge: GoogleFonts.outfit(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: textDark,
        ),
        bodyLarge: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: textDark,
        ),
        bodyMedium: GoogleFonts.outfit(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: textDarkDim,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: textDark),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: accentTeal,
      scaffoldBackgroundColor: nightBg,
      fontFamily: GoogleFonts.outfit().fontFamily,
      colorScheme: const ColorScheme.dark(
        primary: accentTeal,
        secondary: accentBlue,
        tertiary: accentOrange,
        error: accentPink,
        surface: nightSurface,
        onSurface: textLight,
        onSurfaceVariant: textLightDim,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.outfit(
          fontSize: 40,
          fontWeight: FontWeight.w800,
          color: textLight,
        ),
        headlineLarge: GoogleFonts.outfit(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: textLight,
        ),
        headlineMedium: GoogleFonts.outfit(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: textLight,
        ),
        titleLarge: GoogleFonts.outfit(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: textLight,
        ),
        bodyLarge: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: textLight,
        ),
        bodyMedium: GoogleFonts.outfit(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: textLightDim,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: textLight),
      ),
    );
  }
}
