import 'package:flutter/material.dart';
import 'package:nexus_tpsh/core/constants/consts.dart';

abstract final class LightTheme {
  static ThemeData get theme => ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.cyan,
      brightness: Brightness.light,
      error: Color(0xFFBA1A1A),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      primary: Color(0xFF4659A8),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFFE0E5FF),
      onPrimaryContainer: Color(0xFF151F56),
      secondary: Color(0xFF59647E),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFDEE3FA),
      onSecondaryContainer: Color(0xFF161D32),
      tertiary: Color(0xFF347D78),
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFFB9EDE5),
      onTertiaryContainer: Color(0xFF00201D),
      outline: Color(0xFF777B8B),
      outlineVariant: Color(0xFFC5C6D3),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFF30313A),
      onInverseSurface: Color(0xFFF1F0FA),
      inversePrimary: Color(0xFFBEC6FF)
    ),
    scaffoldBackgroundColor: Color(0xFFF8F9FF),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFFF8F9FF),
      foregroundColor: Color(0xFF191B24),
      surfaceTintColor: Color(0xFF4659A8),
      shadowColor: Color(0xFF000000),
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Color(0xFF191B24),
        fontSize: NexusConstants.headerTextFontSize,
        fontWeight: FontWeight.w600,
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 57,
        fontWeight: FontWeight.w300,
        letterSpacing: -1.5,
        color: Color(0xFF191B24),
      ),
      displayMedium: TextStyle(
        fontSize: 45,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.5,
        color: Color(0xFF191B24),
      ),
      displaySmall: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: Color(0xFF191B24),
      ),
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w400,
        color: Color(0xFF191B24),
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w400,
        color: Color(0xFF191B24),
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: Color(0xFF191B24),
      ),
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: Color(0xFF191B24),
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color(0xFF191B24),
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFF191B24),
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: Color(0xFF191B24),
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Color(0xFF454754),
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Color(0xFF777B8B),
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFF191B24),
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Color(0xFF454754),
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: Color(0xFF777B8B),
      ),
    ),
  );
}