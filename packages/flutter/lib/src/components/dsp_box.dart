import 'package:flutter/widgets.dart';
import '../theme/dsp_theme.dart';
import '../theme/dsp_theme_data.dart';

enum DspBackground { primary, secondary, tertiary, inverse }

enum DspBorderStyle { none, defaultBorder, strong }

class DspBox extends StatelessWidget {
  const DspBox({
    super.key,
    this.child,
    this.padding,
    this.paddingHorizontal,
    this.paddingVertical,
    this.paddingTop,
    this.paddingBottom,
    this.paddingLeft,
    this.paddingRight,
    this.margin,
    this.marginHorizontal,
    this.marginVertical,
    this.marginTop,
    this.marginBottom,
    this.marginLeft,
    this.marginRight,
    this.borderRadius,
    this.background,
    this.border = DspBorderStyle.none,
    this.width,
    this.height,
    this.constraints,
  });

  final Widget? child;
  final double? padding;
  final double? paddingHorizontal;
  final double? paddingVertical;
  final double? paddingTop;
  final double? paddingBottom;
  final double? paddingLeft;
  final double? paddingRight;
  final double? margin;
  final double? marginHorizontal;
  final double? marginVertical;
  final double? marginTop;
  final double? marginBottom;
  final double? marginLeft;
  final double? marginRight;
  final double? borderRadius;
  final DspBackground? background;
  final DspBorderStyle border;
  final double? width;
  final double? height;
  final BoxConstraints? constraints;

  @override
  Widget build(BuildContext context) {
    final theme = DspTheme.of(context);

    return Container(
      width: width,
      height: height,
      constraints: constraints,
      padding: _buildPadding(),
      margin: _buildMargin(),
      decoration: BoxDecoration(
        color: _getBackgroundColor(theme),
        borderRadius:
            borderRadius != null ? BorderRadius.circular(borderRadius!) : null,
        border: _getBorder(theme),
      ),
      child: child,
    );
  }

  EdgeInsets? _buildPadding() {
    if (padding != null) {
      return EdgeInsets.all(padding!);
    }

    final top = paddingTop ?? paddingVertical ?? 0;
    final bottom = paddingBottom ?? paddingVertical ?? 0;
    final left = paddingLeft ?? paddingHorizontal ?? 0;
    final right = paddingRight ?? paddingHorizontal ?? 0;

    if (top == 0 && bottom == 0 && left == 0 && right == 0) {
      return null;
    }

    return EdgeInsets.only(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
    );
  }

  EdgeInsets? _buildMargin() {
    if (margin != null) {
      return EdgeInsets.all(margin!);
    }

    final top = marginTop ?? marginVertical ?? 0;
    final bottom = marginBottom ?? marginVertical ?? 0;
    final left = marginLeft ?? marginHorizontal ?? 0;
    final right = marginRight ?? marginHorizontal ?? 0;

    if (top == 0 && bottom == 0 && left == 0 && right == 0) {
      return null;
    }

    return EdgeInsets.only(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
    );
  }

  Color? _getBackgroundColor(DspThemeData theme) {
    if (background == null) return null;

    switch (background!) {
      case DspBackground.primary:
        return theme.colors.backgroundPrimary;
      case DspBackground.secondary:
        return theme.colors.backgroundSecondary;
      case DspBackground.tertiary:
        return theme.colors.backgroundTertiary;
      case DspBackground.inverse:
        return theme.colors.backgroundInverse;
    }
  }

  Border? _getBorder(DspThemeData theme) {
    switch (border) {
      case DspBorderStyle.none:
        return null;
      case DspBorderStyle.defaultBorder:
        return Border.all(color: theme.colors.borderDefault);
      case DspBorderStyle.strong:
        return Border.all(color: theme.colors.borderStrong);
    }
  }
}
