import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  // ── Orange — couleur principale ASM ─────────────────────
  static const Color primary      = Color(0xFFD4650A);
  static const Color primaryLight = Color(0xFFE8934A);
  static const Color primarySoft  = Color(0xFFFDF0E6);

  // ── Gris foncé / Noir — couleur sombre ASM ───────────────
  static const Color dark         = Color(0xFF1E293B);
  static const Color darkMedium   = Color(0xFF334155);
  static const Color darkSoft     = Color(0xFFF1F5F9);

  // ── Surfaces & fonds ─────────────────────────────────────
  static const Color surface      = Color(0xFFFFFFFF);
  static const Color background   = Color(0xFFF8F9FA);
  static const Color surfaceDark  = Color(0xFF1C1F26);

  // ── Bordures ─────────────────────────────────────────────
  static const Color border       = Color(0xFFE5E7EB);
  static const Color borderLight  = Color(0xFFF3F4F6);

  // ── Textes ───────────────────────────────────────────────
  static const Color textPrimary  = Color(0xFF111827);
  static const Color textSecond   = Color(0xFF6B7280);
  static const Color textLight    = Color(0xFF9CA3AF);
  static const Color textDark     = Color(0xFF0F172A);
  static const Color textOnDark   = Color(0xFFD1D5DB);

  // ── Sémantiques ──────────────────────────────────────────
  static const Color success      = Color(0xFF22C55E);
  static const Color successSoft  = Color(0xFFF0FDF4);
  static const Color error        = Color(0xFFEF4444);
  static const Color danger       = Color(0xFFEF4444);
  static const Color warning      = Color(0xFFD97706);
  static const Color info         = Color(0xFF3B82F6);
  static const Color infoBg       = Color(0xFFEFF6FF);

  // ── Rayons ───────────────────────────────────────────────
  static const double radiusXS = 6;
  static const double radiusSM = 8;
  static const double radiusMD = 12;
  static const double radiusLG = 16;
  static const double radiusXL = 24;

  // ── Ombres ───────────────────────────────────────────────
  static List<BoxShadow> get shadowLight => [
    BoxShadow(
      color: Colors.black.withOpacity(0.03),
      blurRadius: 6,
      offset: const Offset(0, 1),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.02),
      blurRadius: 2,
      offset: const Offset(0, 1),
    ),
  ];

  static List<BoxShadow> get shadowSM => [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> get shadowMD => [
    BoxShadow(
      color: Colors.black.withOpacity(0.10),
      blurRadius: 20,
      offset: const Offset(0, 4),
    ),
  ];

  // Ombre orange — boutons CTA principaux
  static List<BoxShadow> get shadowOrange => [
    BoxShadow(
      color: primary.withOpacity(0.25),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];

  // Ombre sombre — boutons dark
  static List<BoxShadow> get shadowDark => [
    BoxShadow(
      color: dark.withOpacity(0.20),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];

  // ── ThemeData ─────────────────────────────────────────────
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    primaryColor: primary,
    scaffoldBackgroundColor: background,
    fontFamily: 'Poppins',
    colorScheme: const ColorScheme.light(
      primary: primary,
      secondary: dark,
      surface: surface,
      error: error,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: textPrimary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: surface,
      elevation: 0,
      scrolledUnderElevation: 0,
      foregroundColor: textPrimary,
      centerTitle: false,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: textDark,
      ),
    ),
    // Bouton principal = orange
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMD),
        ),
        padding: const EdgeInsets.symmetric(
            vertical: 14, horizontal: 20),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: dark,
        side: const BorderSide(color: dark, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMD),
        ),
        padding: const EdgeInsets.symmetric(
            vertical: 14, horizontal: 20),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: dark,
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surface,
      contentPadding: const EdgeInsets.symmetric(
          horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMD),
        borderSide: const BorderSide(color: border, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMD),
        borderSide: const BorderSide(color: border, width: 0.5),
      ),
      // Focus = orange
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMD),
        borderSide: const BorderSide(color: primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMD),
        borderSide: const BorderSide(color: error, width: 0.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMD),
        borderSide: const BorderSide(color: error, width: 1),
      ),
      hintStyle: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: textLight,
      ),
      labelStyle: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: textSecond,
      ),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusLG),
        side: const BorderSide(color: border, width: 0.5),
      ),
    ),
    // Bottom nav : icône active = gris foncé
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: dark,
      unselectedItemColor: textLight,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedLabelStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 11,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: background,
      selectedColor: darkSoft,
      labelStyle: const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textPrimary,
      ),
      side: const BorderSide(color: border, width: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusSM),
      ),
      padding: const EdgeInsets.symmetric(
          horizontal: 10, vertical: 4),
    ),
    dividerTheme: const DividerThemeData(
      color: border,
      thickness: 0.5,
      space: 1,
    ),
    // Slider = gris foncé
    sliderTheme: const SliderThemeData(
      activeTrackColor: dark,
      inactiveTrackColor: border,
      thumbColor: dark,
      overlayColor: Color(0x1A1E293B),
      trackHeight: 4,
    ),
    // Progress bar = orange
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primary,
      linearTrackColor: border,
    ),
    textTheme: const TextTheme(
      displayLarge:   TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: textDark,    letterSpacing: -1),
      displayMedium:  TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: textDark,    letterSpacing: -0.5),
      displaySmall:   TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: textDark,    letterSpacing: -0.3),
      headlineLarge:  TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: textDark,    letterSpacing: -0.3),
      headlineMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: textDark),
      headlineSmall:  TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: textDark),
      titleLarge:     TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: textPrimary),
      titleMedium:    TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: textPrimary),
      titleSmall:     TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: textSecond),
      bodyLarge:      TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: textPrimary),
      bodyMedium:     TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: textPrimary),
      bodySmall:      TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: textSecond),
      labelLarge:     TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: textPrimary),
      labelMedium:    TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: textSecond),
      labelSmall:     TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: textLight),
    ),
  );
}