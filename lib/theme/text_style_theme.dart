import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_japan_tools/theme/app_colors.dart';

class Style {
  static final Style _instance = Style._internal();
  factory Style() => _instance;
  Style._internal();

  // Latin Font (Plus Jakarta Sans)
  TextStyle latin({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
    FontStyle? fontStyle,
    List<Shadow>? shadows,
    TextDecoration? decoration,
    Color? backgroundColor,
    String? fontFamily,
  }) =>
      GoogleFonts.plusJakartaSans(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color ?? AppColors.text,
        letterSpacing: letterSpacing,
        height: height,
        fontStyle: fontStyle,
        shadows: shadows,
        decoration: decoration,
        backgroundColor: backgroundColor,
      ).copyWith(fontFamily: fontFamily);

  // Japanese Font (Noto Sans JP)
  TextStyle jp({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
    FontStyle? fontStyle,
    List<Shadow>? shadows,
    TextDecoration? decoration,
    Color? backgroundColor,
    String? fontFamily,
  }) =>
      GoogleFonts.notoSansJp(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color ?? AppColors.text,
        letterSpacing: letterSpacing,
        height: height,
        fontStyle: fontStyle,
        shadows: shadows,
        decoration: decoration,
        backgroundColor: backgroundColor,
      ).copyWith(fontFamily: fontFamily);

  // Legacy mappings for compatibility if needed, but we'll use specific methods for precision
  TextStyle get title => latin(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: -0.4);
  TextStyle get subtitle => latin(fontSize: 16, color: AppColors.textMuted);
}
