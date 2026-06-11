import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors
  static const Color primary = Color(0xff6366f1);     // Indigo
  static const Color secondary = Color(0xff8b5cf6);   // Purple
  static const Color accent = Color(0xff06b6d4);      // Cyan
  
  // Dark Colors
  static const Color darkBg = Color(0xff0b1120);
  static const Color darkCard = Color(0xff111827);
  static const Color darkText = Color(0xfff8fafc);
  static const Color darkTextSecondary = Color(0xff94a3b8);
  static const Color darkBorder = Color(0xff1e293b);

  // Light Colors
  static const Color lightBg = Color(0xfff8fafc);
  static const Color lightCard = Color(0xffffffff);
  static const Color lightText = Color(0xff0f172a);
  static const Color lightTextSecondary = Color(0xff475569);
  static const Color lightBorder = Color(0xffe2e8f0);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: primary,
      scaffoldBackgroundColor: darkBg,
      cardColor: darkCard,
      dividerColor: darkBorder,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        tertiary: accent,
        surface: darkCard,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: darkText,
      ),
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).copyWith(
        bodyLarge: GoogleFonts.inter(textStyle: const TextStyle(color: darkText, fontSize: 16, height: 1.5)),
        bodyMedium: GoogleFonts.inter(textStyle: const TextStyle(color: darkTextSecondary, fontSize: 14, height: 1.5)),
        titleLarge: GoogleFonts.outfit(textStyle: const TextStyle(color: darkText, fontWeight: FontWeight.bold)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primary,
      scaffoldBackgroundColor: lightBg,
      cardColor: lightCard,
      dividerColor: lightBorder,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: secondary,
        tertiary: accent,
        surface: lightCard,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: lightText,
      ),
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.light().textTheme).copyWith(
        bodyLarge: GoogleFonts.inter(textStyle: const TextStyle(color: lightText, fontSize: 16, height: 1.5)),
        bodyMedium: GoogleFonts.inter(textStyle: const TextStyle(color: lightTextSecondary, fontSize: 14, height: 1.5)),
        titleLarge: GoogleFonts.outfit(textStyle: const TextStyle(color: lightText, fontWeight: FontWeight.bold)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }
}
