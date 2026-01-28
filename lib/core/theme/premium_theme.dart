import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PremiumTheme {
  // Premium Color Palette
  static const Color premiumGold = Color(0xFFFFD700);
  static const Color premiumGoldVariant = Color(0xFFFFB300);
  static const Color premiumDark = Color(0xFF1A1A1A);
  static const Color premiumAccent = Color(0xFF6B73FF);
  
  static ThemeData get theme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: premiumGold,
      brightness: Brightness.light,
      primary: premiumGold,
      secondary: premiumAccent,
      surface: Colors.white,
      error: const Color(0xFFB00020),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: GoogleFonts.inter().fontFamily,
      
      // Text Theme
      textTheme: GoogleFonts.interTextTheme().copyWith(
        headlineLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: premiumDark,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: premiumDark,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: premiumDark,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: premiumDark,
        ),
      ),
      
      // Card Theme - Fixed to use CardThemeData
      cardTheme: CardThemeData(
        elevation: 4,
        shadowColor: Colors.black.withValues(alpha: 0.15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: colorScheme.surface,
      ),
      
      // Color Scheme with proper surface colors
      scaffoldBackgroundColor: const Color(0xFFFAFAFA),
    );
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: premiumGold,
      brightness: Brightness.dark,
      primary: premiumGold,
      secondary: premiumAccent,
      surface: premiumDark,
      onSurface: Colors.white,
    );

    return theme.copyWith(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFF121212),
      cardTheme: theme.cardTheme.copyWith(
        color: premiumDark,
      ),
    );
  }
}