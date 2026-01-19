import 'package:flutter/material.dart';
import '../../foundation/color/color.dart';
import '../../foundation/typography/typography.dart';
import 'button_types.dart';

class ButtonStyleHelper {
  static EdgeInsets getPadding(ButtonSize size) {
    switch (size) {
      case ButtonSize.sm:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 10);
      case ButtonSize.md:
        return const EdgeInsets.symmetric(horizontal: 20, vertical: 16);
    }
  }

  static ButtonStyle buildButtonStyle(ButtonSize size) {
    return ButtonStyle(
      backgroundColor: WidgetStateProperty.all(DSColor.button.primary),
      foregroundColor: WidgetStateProperty.all(DSColor.typography.primary),
      padding: WidgetStateProperty.all(getPadding(size)),
      textStyle: WidgetStateProperty.all(
        DSTypography.textMd.medium(DSColor.typography.primary),
      ),
      shape: WidgetStateProperty.all(
        const StadiumBorder(),
      ),
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      elevation: WidgetStateProperty.all(0),
    );
  }
}
