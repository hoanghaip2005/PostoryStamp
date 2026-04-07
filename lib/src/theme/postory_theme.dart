import 'package:flutter/material.dart';

abstract final class PostoryColors {
  static const Color teal = Color(0xFF2F5D62);
  static const Color tealDark = Color(0xFF1B3B3F);
  static const Color paper = Color(0xFFF4EBD0);
  static const Color cream = Color(0xFFFFFBF5);
  static const Color background = Color(0xFFFAFBFC);
  static const Color ink = Color(0xFF1F2933);
  static const Color muted = Color(0xFF717182);
  static const Color mutedLight = Color(0xFFD9E2EC);
  static const Color coral = Color(0xFFD96C4A);
  static const Color golden = Color(0xFFC48A00);
  static const Color success = Color(0xFF2E8B57);
  static const Color film = Color(0xFF151515);
}

ThemeData buildPostoryTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: PostoryColors.teal,
          brightness: Brightness.light,
        ).copyWith(
          primary: PostoryColors.teal,
          secondary: PostoryColors.coral,
          surface: Colors.white,
          onSurface: PostoryColors.ink,
        ),
    scaffoldBackgroundColor: PostoryColors.background,
  );

  return base.copyWith(
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    textTheme: base.textTheme.copyWith(
      displaySmall: const TextStyle(
        color: PostoryColors.ink,
        fontWeight: FontWeight.w700,
        height: 1.1,
      ),
      headlineSmall: const TextStyle(
        color: PostoryColors.ink,
        fontWeight: FontWeight.w700,
        height: 1.2,
      ),
      titleLarge: const TextStyle(
        color: PostoryColors.ink,
        fontWeight: FontWeight.w700,
        height: 1.2,
      ),
      titleMedium: const TextStyle(
        color: PostoryColors.ink,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: const TextStyle(color: PostoryColors.ink, height: 1.45),
      bodyMedium: const TextStyle(color: PostoryColors.ink, height: 1.45),
      bodySmall: const TextStyle(color: PostoryColors.muted, height: 1.4),
      labelLarge: const TextStyle(fontWeight: FontWeight.w600),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: PostoryColors.ink,
      elevation: 0,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      hintStyle: const TextStyle(color: Color(0xFF9BA3AF), fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: PostoryColors.mutedLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: PostoryColors.mutedLight,
          width: 1.4,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: PostoryColors.teal, width: 1.6),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: Colors.white,
      selectedColor: PostoryColors.teal,
      secondarySelectedColor: PostoryColors.teal,
      side: const BorderSide(color: PostoryColors.mutedLight),
      labelStyle: const TextStyle(color: PostoryColors.ink),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
    ),
    dividerColor: const Color(0xFFE5E9EF),
  );
}
