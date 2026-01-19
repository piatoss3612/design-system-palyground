import 'package:flutter/widgets.dart';
import 'dsp_theme_data.dart';

class DspTheme extends InheritedWidget {
  const DspTheme({
    super.key,
    required this.data,
    required super.child,
  });

  final DspThemeData data;

  static DspThemeData of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<DspTheme>();
    return theme?.data ?? DspThemeData.light;
  }

  static DspThemeData? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<DspTheme>()?.data;
  }

  @override
  bool updateShouldNotify(DspTheme oldWidget) {
    return data != oldWidget.data;
  }
}
