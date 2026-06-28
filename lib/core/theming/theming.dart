import 'package:flutter/material.dart';
import 'package:theming_and_localization/core/theming/theming_colors.dart';
import 'package:theming_and_localization/core/theming/theming_typography.dart';

class Theming {
  Theming._();

  /// Light Theme
  static ThemeData get lightTheme => ThemeData(
    primaryColor: ThemingColors.primaryLight,
    brightness: .light,
    scaffoldBackgroundColor: ThemingColors.backgroundLight,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
    ),
    fontFamily: ThemingTypography.timesNewRoman,
    inputDecorationTheme: InputDecorationTheme(),
    textTheme: TextTheme(bodyLarge: ThemingTypography.bodyLarge),
    appBarTheme: AppBarTheme(backgroundColor: Colors.blue, foregroundColor: Colors.white),
  );

  /// DarkTheme
  static ThemeData get darkTheme => ThemeData(
    brightness: .dark,
    primaryColor: ThemingColors.primaryDark,
    scaffoldBackgroundColor: ThemingColors.backgroundDark,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
    ),
    fontFamily: ThemingTypography.timesNewRoman,
    textTheme: TextTheme(bodyLarge: ThemingTypography.bodyLarge),
    appBarTheme: AppBarTheme(backgroundColor: Colors.red, foregroundColor: Colors.white),
  );
}
