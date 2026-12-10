import 'package:flutter/material.dart';
import 'package:nexus_tpsh/core/constants/consts.dart';

abstract final class DarkTheme {
  static ThemeData get theme => ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.cyan,
      brightness: Brightness.dark,
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
      errorContainer: Color(0xFF93000A),
      onErrorContainer: Color(0xFFFFDAD6),
      primary: Color(0xFFB9C5FF),
      onPrimary: Color(0xFF252F65),
      primaryContainer: Color(0xFF3D477D),
      onPrimaryContainer: Color(0xFFE0E5FF),
      secondary: Color(0xFFBEC6DF),
      onSecondary: Color(0xFF283149),
      secondaryContainer: Color(0xFF404960),
      onSecondaryContainer: Color(0xFFDEE3FA),
      tertiary: Color(0xFF9DD5CE),
      onTertiary: Color(0xFF003734),
      tertiaryContainer: Color(0xFF205F5A),
      onTertiaryContainer: Color(0xFFB9EDE5),
      outline: Color(0xFF8D91A3),
      outlineVariant: Color(0xFF454955),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFFE3E1EC),
      onInverseSurface: Color(0xFF30313A),
      inversePrimary: Color(0xFF4659A8)
    ),
    scaffoldBackgroundColor: const Color(0xFF191B25),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFF191B25),
      foregroundColor: Color(0xFFE3E1EC),
      surfaceTintColor: Color(0xFFB9C5FF),
      shadowColor: Color(0xFF000000),
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Color(0xFFE3E1EC),
        fontSize: NexusConstants.headerTextFontSize,
        fontWeight: FontWeight.w600,
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 57,
        fontWeight: FontWeight.w300,
        letterSpacing: -1.5,
        color: Color(0xFFE3E1EC),
      ),
      displayMedium: TextStyle(
        fontSize: 45,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.5,
        color: Color(0xFFE3E1EC),
      ),
      displaySmall: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: Color(0xFFE3E1EC),
      ),
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w400,
        color: Color(0xFFE3E1EC),
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w400,
        color: Color(0xFFE3E1EC),
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: Color(0xFFE3E1EC),
      ),
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: Color(0xFFE3E1EC),
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color(0xFFE3E1EC),
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFFE3E1EC),
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: Color(0xFFE3E1EC),
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Color(0xFFC5C6D3),
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Color(0xFF8D91A3),
      ),
      labelLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Color(0xFFE3E1EC),
      ),
      labelMedium: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Color(0xFFC5C6D3),
      ),
      labelSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xFF8D91A3),
      ),
    ),
  );
}