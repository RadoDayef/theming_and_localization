import 'package:flutter/material.dart';

class ThemingTypography {
  ThemingTypography._();

  /// Font Families
  static const String timesNewRoman = "Times New Roman";

  /// Font Sizes
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s24 = 24;
  static const double s32 = 32;

  /// Font Weights
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight black = FontWeight.w900;
  static const FontWeight normal = FontWeight.w400;
  static const FontWeight regular = FontWeight.w500;

  /// Text Styles
  static const TextStyle bodyLarge = TextStyle(fontSize: s16, fontWeight: regular);
}
