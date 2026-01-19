import 'package:flutter/widgets.dart';
import '../../tokens.dart';
import '../theme/dsp_theme.dart';
import '../theme/dsp_theme_data.dart';

enum DspTextVariant {
  h1,
  h2,
  h3,
  h4,
  body1,
  body2,
  caption,
  overline,
}

enum DspTextColor {
  primary,
  secondary,
  tertiary,
  inverse,
  brand,
  error,
  success,
}

class DspText extends StatelessWidget {
  const DspText(
    this.text, {
    super.key,
    this.variant = DspTextVariant.body1,
    this.color = DspTextColor.primary,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  final String text;
  final DspTextVariant variant;
  final DspTextColor color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final theme = DspTheme.of(context);
    final style = _getStyle(theme);

    return Text(
      variant == DspTextVariant.overline ? text.toUpperCase() : text,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  TextStyle _getStyle(DspThemeData theme) {
    final config = _variantConfig[variant]!;

    return TextStyle(
      fontFamily: DspTokens.fontFamilyInter,
      fontSize: config.fontSize,
      fontWeight: config.fontWeight,
      height: config.lineHeight,
      color: _getColor(theme),
      letterSpacing: variant == DspTextVariant.overline ? 1.2 : null,
    );
  }

  Color _getColor(DspThemeData theme) {
    switch (color) {
      case DspTextColor.primary:
        return theme.colors.textPrimary;
      case DspTextColor.secondary:
        return theme.colors.textSecondary;
      case DspTextColor.tertiary:
        return theme.colors.textTertiary;
      case DspTextColor.inverse:
        return theme.colors.textInverse;
      case DspTextColor.brand:
        return theme.colors.textBrand;
      case DspTextColor.error:
        return theme.colors.error;
      case DspTextColor.success:
        return theme.colors.success;
    }
  }

  static final Map<DspTextVariant, _TextConfig> _variantConfig = {
    DspTextVariant.h1: const _TextConfig(
      fontSize: DspTokens.fontSizeDisplayLg,
      fontWeight: DspTokens.fontWeightSemibold,
      lineHeight: DspTokens.fontLineHeightDefault,
    ),
    DspTextVariant.h2: const _TextConfig(
      fontSize: DspTokens.fontSizeDisplayMd,
      fontWeight: DspTokens.fontWeightSemibold,
      lineHeight: DspTokens.fontLineHeightDefault,
    ),
    DspTextVariant.h3: const _TextConfig(
      fontSize: DspTokens.fontSizeDisplayXs,
      fontWeight: DspTokens.fontWeightSemibold,
      lineHeight: DspTokens.fontLineHeightDefault,
    ),
    DspTextVariant.h4: const _TextConfig(
      fontSize: DspTokens.fontSizeTextXl,
      fontWeight: DspTokens.fontWeightSemibold,
      lineHeight: DspTokens.fontLineHeightDefault,
    ),
    DspTextVariant.body1: const _TextConfig(
      fontSize: DspTokens.fontSizeTextMd,
      fontWeight: DspTokens.fontWeightRegular,
      lineHeight: DspTokens.fontLineHeightDefault,
    ),
    DspTextVariant.body2: const _TextConfig(
      fontSize: DspTokens.fontSizeTextXs,
      fontWeight: DspTokens.fontWeightRegular,
      lineHeight: DspTokens.fontLineHeightDefault,
    ),
    DspTextVariant.caption: const _TextConfig(
      fontSize: DspTokens.fontSizeTextXxs,
      fontWeight: DspTokens.fontWeightRegular,
      lineHeight: DspTokens.fontLineHeightDefault,
    ),
    DspTextVariant.overline: const _TextConfig(
      fontSize: DspTokens.fontSizeTextXxs,
      fontWeight: DspTokens.fontWeightSemibold,
      lineHeight: DspTokens.fontLineHeightDefault,
    ),
  };
}

class _TextConfig {
  const _TextConfig({
    required this.fontSize,
    required this.fontWeight,
    required this.lineHeight,
  });

  final double fontSize;
  final FontWeight fontWeight;
  final double lineHeight;
}
