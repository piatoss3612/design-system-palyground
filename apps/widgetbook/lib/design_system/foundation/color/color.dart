import 'package:flutter/material.dart';

class _BaseColor {
  static const blue300 = Color(0xFF35C6FF);
  static const blue400 = Color(0xFF14AFEB);
  static const blue500 = Color(0xFF009FDD);
  static const blue600 = Color(0xFF0093CC);
  static const blue700 = Color(0xFF00719C);
  static const blue800 = Color(0xFF21262D);

  static const gray10 = Color(0xFFF6F6F9);
  static const gray200 = Color(0xFFABABB5);
  static const gray300 = Color(0xFF72747B);
  static const gray400 = Color(0xFF424247);
  static const gray500 = Color(0xFF2E2E32);
  static const gray550 = Color(0xFF242428);
  static const gray600 = Color(0xFF1D1D1F);
  static const gray650 = Color(0xFF151517);
  static const gray700 = Color(0xFF09090A);

  static const orange400 = Color(0xFFFA6410);
  static const orange500 = Color(0xFFD7560E);
}

class _BackgroundSurface {
  const _BackgroundSurface._();
  Color get elevated => DSColor.gray600;
  Color get surface => DSColor.gray650;
  Color get scrim => DSColor.gray700_60;
  Color get ground => DSColor.gray700;
}

class _BackgroundFill {
  const _BackgroundFill._();
  Color get gray10 => DSColor.gray10;
  Color get gray10_50 => DSColor.gray10_50;
  Color get gray10_10 => DSColor.gray10_10;
  Color get gray10_7 => DSColor.gray10_7;
  Color get alert => DSColor.orange400_10;
}

class _Background {
  const _Background._();
  _BackgroundSurface get surface => const _BackgroundSurface._();
  _BackgroundFill get fill => const _BackgroundFill._();
}

class _StrokeSeparator {
  const _StrokeSeparator._();
  Color get transparent => DSColor.gray10_7;
}

class _StrokeInput {
  const _StrokeInput._();
  Color get base => DSColor.gray10_15;
  Color get strong => DSColor.gray10_50;
}

class _Stroke {
  const _Stroke._();
  _StrokeSeparator get separator => const _StrokeSeparator._();
  _StrokeInput get input => const _StrokeInput._();
}

class _Typography {
  const _Typography._();
  Color get accent => DSColor.blue300;
  Color get primary => DSColor.gray10;
  Color get secondary => DSColor.gray200;
  Color get tertiary => DSColor.gray300;
  Color get disabled => DSColor.gray300;
  Color get alert => DSColor.orange400;
}

class _FormInput {
  const _FormInput._();
  Color get placeholder => DSColor.gray300;
}

class _Form {
  const _Form._();
  _FormInput get input => const _FormInput._();
}

class _Button {
  const _Button._();
  Color get primary => DSColor.blue400;
  Color get primaryTransparent => DSColor.blue400_15;
  Color get secondary => DSColor.gray500;
  Color get disabled => DSColor.gray550;
  Color get primaryDisabled => DSColor.blue700;
}

/// Usage:
/// - Primitive: DSColor.gray600, DSColor.blue400_15
/// - Semantic: DSColor.background.surface.elevated, DSColor.button.disabled
class DSColor {
  static const blue300 = _BaseColor.blue300;
  static const blue400 = _BaseColor.blue400;
  static final blue400_10 = _BaseColor.blue400.withValues(alpha: 0.1);
  static final blue400_15 = _BaseColor.blue400.withValues(alpha: 0.15);
  static final blue400_25 = _BaseColor.blue400.withValues(alpha: 0.25);
  static final blue400_50 = _BaseColor.blue400.withValues(alpha: 0.5);
  static const blue500 = _BaseColor.blue500;
  static const blue600 = _BaseColor.blue600;
  static const blue700 = _BaseColor.blue700;
  static const blue800 = _BaseColor.blue800;

  static const gray10 = _BaseColor.gray10;
  static final gray10_7 = _BaseColor.gray10.withValues(alpha: 0.07);
  static final gray10_10 = _BaseColor.gray10.withValues(alpha: 0.1);
  static final gray10_15 = _BaseColor.gray10.withValues(alpha: 0.15);
  static final gray10_50 = _BaseColor.gray10.withValues(alpha: 0.5);
  static const gray200 = _BaseColor.gray200;
  static const gray300 = _BaseColor.gray300;
  static const gray400 = _BaseColor.gray400;
  static const gray500 = _BaseColor.gray500;
  static const gray550 = _BaseColor.gray550;
  static const gray600 = _BaseColor.gray600;
  static const gray650 = _BaseColor.gray650;
  static const gray700 = _BaseColor.gray700;
  static final gray700_50 = _BaseColor.gray700.withValues(alpha: 0.5);
  static final gray700_60 = _BaseColor.gray700.withValues(alpha: 0.6);
  static final gray700_80 = _BaseColor.gray700.withValues(alpha: 0.8);

  static const orange400 = _BaseColor.orange400;
  static final orange400_10 = _BaseColor.orange400.withValues(alpha: 0.1);
  static final orange400_25 = _BaseColor.orange400.withValues(alpha: 0.25);
  static const orange500 = _BaseColor.orange500;

  static const transparent = Color(0x00FFFFFF);

  static const background = _Background._();
  static const stroke = _Stroke._();
  static const typography = _Typography._();
  static const form = _Form._();
  static const button = _Button._();

  const DSColor._();
}
