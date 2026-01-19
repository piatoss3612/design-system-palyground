import 'dart:ui' show Brightness;
import 'package:flutter/painting.dart';
import '../../tokens.dart';

class DspColorScheme {
  const DspColorScheme({
    required this.primary,
    required this.primaryHover,
    required this.primaryActive,
    required this.backgroundPrimary,
    required this.backgroundSecondary,
    required this.backgroundTertiary,
    required this.backgroundInverse,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textInverse,
    required this.textBrand,
    required this.borderDefault,
    required this.borderStrong,
    required this.borderFocus,
    required this.success,
    required this.warning,
    required this.error,
  });

  final Color primary;
  final Color primaryHover;
  final Color primaryActive;
  final Color backgroundPrimary;
  final Color backgroundSecondary;
  final Color backgroundTertiary;
  final Color backgroundInverse;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textInverse;
  final Color textBrand;
  final Color borderDefault;
  final Color borderStrong;
  final Color borderFocus;
  final Color success;
  final Color warning;
  final Color error;

  static const light = DspColorScheme(
    primary: DspTokens.colorPrimary500,
    primaryHover: DspTokens.colorPrimary600,
    primaryActive: DspTokens.colorPrimary700,
    backgroundPrimary: DspTokens.colorGray0,
    backgroundSecondary: DspTokens.colorGray50,
    backgroundTertiary: DspTokens.colorGray100,
    backgroundInverse: DspTokens.colorGray900,
    textPrimary: DspTokens.colorGray900,
    textSecondary: DspTokens.colorGray600,
    textTertiary: DspTokens.colorGray500,
    textInverse: DspTokens.colorGray0,
    textBrand: DspTokens.colorPrimary500,
    borderDefault: DspTokens.colorGray200,
    borderStrong: DspTokens.colorGray300,
    borderFocus: DspTokens.colorPrimary500,
    success: DspTokens.colorSuccess,
    warning: DspTokens.colorWarning,
    error: DspTokens.colorError,
  );

  static const dark = DspColorScheme(
    primary: DspTokens.colorPrimary500,
    primaryHover: DspTokens.colorPrimary600,
    primaryActive: DspTokens.colorPrimary700,
    backgroundPrimary: DspTokens.colorGray1000,
    backgroundSecondary: DspTokens.colorGray900,
    backgroundTertiary: DspTokens.colorGray800,
    backgroundInverse: DspTokens.colorGray0,
    textPrimary: DspTokens.colorGray0,
    textSecondary: DspTokens.colorGray500,
    textTertiary: DspTokens.colorGray600,
    textInverse: DspTokens.colorGray900,
    textBrand: DspTokens.colorPrimary400,
    borderDefault: DspTokens.colorGray800,
    borderStrong: DspTokens.colorGray700,
    borderFocus: DspTokens.colorPrimary400,
    success: DspTokens.colorSuccess,
    warning: DspTokens.colorWarning,
    error: DspTokens.colorError,
  );
}

class DspSpacing {
  static const double s0 = DspTokens.spacing0;
  static const double s1 = DspTokens.spacing1;
  static const double s2 = DspTokens.spacing2;
  static const double s3 = DspTokens.spacing3;
  static const double s4 = DspTokens.spacing4;
  static const double s5 = DspTokens.spacing5;
  static const double s6 = DspTokens.spacing6;
  static const double s8 = DspTokens.spacing8;
  static const double s10 = DspTokens.spacing10;
  static const double s12 = DspTokens.spacing12;
  static const double s16 = DspTokens.spacing16;
}

class DspRadius {
  static const double none = DspTokens.radiusNone;
  static const double sm = DspTokens.radiusSm;
  static const double base = DspTokens.radiusBase;
  static const double md = DspTokens.radiusMd;
  static const double lg = DspTokens.radiusLg;
  static const double xl = DspTokens.radiusXl;
  static const double full = DspTokens.radiusFull;
}

class DspThemeData {
  const DspThemeData({
    required this.colors,
    required this.brightness,
  });

  final DspColorScheme colors;
  final Brightness brightness;

  static const light = DspThemeData(
    colors: DspColorScheme.light,
    brightness: Brightness.light,
  );

  static const dark = DspThemeData(
    colors: DspColorScheme.dark,
    brightness: Brightness.dark,
  );
}
