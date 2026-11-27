import 'package:flutter/material.dart';

class JSSColors {
  static const Color primaryMaroon = Color(0xFF78100D);
  static const Color deepMaroon = Color(0xFF5D0B0A);
  static const Color mediumMaroon = Color(0xFF941C17);
  static const Color lightMaroon = Color(0xFFA72B21);
  static const Color goldenAccent = Color(0xFFC99619);
  static const Color darkBlueGrey = Color(0xFF2A3E48);
  static const Color background = Color(0xFFFAF8F3); // Clean, airy, premium warm ivory canvas
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1A1A1A); // Crisp high-contrast dark text
  static const Color textMuted = Color(0xFF4A4A4A);
  static const Color borderGrey = Color(0xFFDCD6CE);
}

class JSSTypography {
  static const TextStyle displayTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w900,
    color: JSSColors.primaryMaroon,
    letterSpacing: 0.8,
  );

  static const TextStyle sectionHeader = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w800,
    color: JSSColors.primaryMaroon,
    letterSpacing: 0.5,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w900,
    color: JSSColors.primaryMaroon,
    letterSpacing: 0.4,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    color: JSSColors.textDark,
    height: 1.45,
  );

  static const TextStyle captionText = TextStyle(
    fontSize: 11.5,
    fontWeight: FontWeight.w700,
    color: JSSColors.goldenAccent,
    letterSpacing: 0.5,
  );
}

class JSSTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: JSSColors.primaryMaroon,
        primary: JSSColors.primaryMaroon,
        secondary: JSSColors.goldenAccent,
        surface: Colors.transparent,
      ),
      scaffoldBackgroundColor: Colors.transparent,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: JSSColors.primaryMaroon,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: JSSColors.surfaceWhite.withValues(alpha: 0.95),
        indicatorColor: JSSColors.primaryMaroon.withValues(alpha: 0.15),
        elevation: 8,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: JSSColors.primaryMaroon);
          }
          return const IconThemeData(color: JSSColors.textMuted);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: JSSColors.primaryMaroon,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            );
          }
          return const TextStyle(
            color: JSSColors.textMuted,
            fontSize: 11,
          );
        }),
      ),
    );
  }
}
