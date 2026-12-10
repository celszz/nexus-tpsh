import 'package:flutter/material.dart';
import 'light_theme.dart';
import 'dark_theme.dart';

abstract final class NexusTheme {
  static ThemeData get light => LightTheme.theme;
  static ThemeData get dark => DarkTheme.theme;
}