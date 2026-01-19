import 'package:flutter/material.dart';
import 'package:design_system_playground/design_system_playground.dart';

class DSFontFamily {
  static const String inter = DspTokens.fontFamilyInter;
  static const String notoSansKR = DspTokens.fontFamilyNotoSansKR;

  static String fromLocale(Locale? locale) {
    if (locale == null) return inter;

    switch (locale.languageCode) {
      case 'ko':
        return notoSansKR;
      default:
        return inter;
    }
  }
}

class TypographyStyle {
  final double fontSize;
  final double lineHeight;
  final double letterSpacing;

  const TypographyStyle({
    required this.fontSize,
    required this.lineHeight,
    required this.letterSpacing,
  });

  TextStyle semibold(Color? color, {String? fontFamily}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize,
        fontWeight: DspTokens.fontWeightSemibold,
        height: lineHeight,
        letterSpacing: letterSpacing,
        color: color,
      );

  TextStyle medium(Color? color, {String? fontFamily}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize,
        fontWeight: DspTokens.fontWeightMedium,
        height: lineHeight,
        letterSpacing: letterSpacing,
        color: color,
      );

  TextStyle regular(Color? color, {String? fontFamily}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize,
        fontWeight: DspTokens.fontWeightRegular,
        height: lineHeight,
        letterSpacing: letterSpacing,
        color: color,
      );
}

/// Supernova Design System Typography
///
/// Usage: DSTypography.textMd.semibold(color)
/// Usage with font: DSTypography.textMd.semibold(color, fontFamily: DSFontFamily.inter)
class DSTypography {
  static const double _lineHeight = DspTokens.fontLineHeightDefault;

  static double _letterSpacing(double fontSize) => fontSize >= 14
      ? fontSize * DspTokens.fontLetterSpacingLarge
      : fontSize * DspTokens.fontLetterSpacingSmall;

  static TypographyStyle _style(double fontSize) => TypographyStyle(
        fontSize: fontSize,
        lineHeight: _lineHeight,
        letterSpacing: _letterSpacing(fontSize),
      );

  static TypographyStyle get displayXl => _style(DspTokens.fontSizeDisplayXl);
  static TypographyStyle get displayLg => _style(DspTokens.fontSizeDisplayLg);
  static TypographyStyle get displayMd => _style(DspTokens.fontSizeDisplayMd);
  static TypographyStyle get displaySm => _style(DspTokens.fontSizeDisplaySm);
  static TypographyStyle get displayXs => _style(DspTokens.fontSizeDisplayXs);
  static TypographyStyle get displayXxs =>
      _style(DspTokens.fontSizeDisplayXxs);

  static TypographyStyle get textXl => _style(DspTokens.fontSizeTextXl);
  static TypographyStyle get textLg => _style(DspTokens.fontSizeTextLg);
  static TypographyStyle get textMd => _style(DspTokens.fontSizeTextMd);
  static TypographyStyle get textSm => _style(DspTokens.fontSizeTextSm);
  static TypographyStyle get textXs => _style(DspTokens.fontSizeTextXs);
  static TypographyStyle get textXxs => _style(DspTokens.fontSizeTextXxs);

  // Temp (legacy 13px, to be migrated to 14px)
  static TypographyStyle get temp1 => _style(DspTokens.fontSizeTemp1);
}
