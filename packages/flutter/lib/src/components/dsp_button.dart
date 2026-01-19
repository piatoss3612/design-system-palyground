import 'package:flutter/widgets.dart';
import '../../tokens.dart';
import '../theme/dsp_theme.dart';
import '../theme/dsp_theme_data.dart';

enum DspButtonVariant { primary, secondary, ghost }

enum DspButtonSize { sm, md, lg }

class DspButton extends StatefulWidget {
  const DspButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = DspButtonVariant.primary,
    this.size = DspButtonSize.md,
    this.isLoading = false,
    this.fullWidth = false,
    this.leading,
    this.trailing,
  });

  final String label;
  final VoidCallback? onPressed;
  final DspButtonVariant variant;
  final DspButtonSize size;
  final bool isLoading;
  final bool fullWidth;
  final Widget? leading;
  final Widget? trailing;

  @override
  State<DspButton> createState() => _DspButtonState();
}

class _DspButtonState extends State<DspButton> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = DspTheme.of(context);
    final isDisabled = widget.onPressed == null || widget.isLoading;

    final colors = _getColors(theme, isDisabled);
    final padding = _getPadding();
    final fontSize = _getFontSize();
    final minHeight = _getMinHeight();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor:
          isDisabled ? SystemMouseCursors.forbidden : SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: isDisabled ? null : (_) => setState(() => _isPressed = true),
        onTapUp: isDisabled ? null : (_) => setState(() => _isPressed = false),
        onTapCancel:
            isDisabled ? null : () => setState(() => _isPressed = false),
        onTap: isDisabled ? null : widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          constraints: BoxConstraints(
            minHeight: minHeight,
            minWidth: widget.fullWidth ? double.infinity : 0,
          ),
          padding: padding,
          decoration: BoxDecoration(
            color: _getBackgroundColor(colors, isDisabled),
            borderRadius: BorderRadius.circular(DspTokens.radiusBase),
            border: widget.variant == DspButtonVariant.secondary
                ? Border.all(color: theme.colors.borderDefault)
                : null,
          ),
          child: Opacity(
            opacity: isDisabled ? 0.5 : 1.0,
            child: Row(
              mainAxisSize:
                  widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.leading != null) ...[
                  widget.leading!,
                  const SizedBox(width: DspTokens.spacing2),
                ],
                if (widget.isLoading)
                  const Text('Loading...')
                else
                  Text(
                    widget.label,
                    style: TextStyle(
                      fontFamily: DspTokens.fontFamilyInter,
                      fontSize: fontSize,
                      fontWeight: DspTokens.fontWeightMedium,
                      color: colors.text,
                      height: DspTokens.fontLineHeightDefault,
                    ),
                  ),
                if (widget.trailing != null) ...[
                  const SizedBox(width: DspTokens.spacing2),
                  widget.trailing!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  _ButtonColors _getColors(DspThemeData theme, bool isDisabled) {
    switch (widget.variant) {
      case DspButtonVariant.primary:
        return _ButtonColors(
          background: theme.colors.primary,
          backgroundHover: theme.colors.primaryHover,
          backgroundActive: theme.colors.primaryActive,
          text: theme.colors.textInverse,
        );
      case DspButtonVariant.secondary:
        return _ButtonColors(
          background: theme.colors.backgroundTertiary,
          backgroundHover: theme.colors.borderDefault,
          backgroundActive: theme.colors.borderStrong,
          text: theme.colors.textPrimary,
        );
      case DspButtonVariant.ghost:
        return _ButtonColors(
          background: const Color(0x00000000),
          backgroundHover: theme.colors.backgroundTertiary,
          backgroundActive: theme.colors.borderDefault,
          text: theme.colors.textPrimary,
        );
    }
  }

  Color _getBackgroundColor(_ButtonColors colors, bool isDisabled) {
    if (isDisabled) return colors.background;
    if (_isPressed) return colors.backgroundActive;
    if (_isHovered) return colors.backgroundHover;
    return colors.background;
  }

  EdgeInsets _getPadding() {
    switch (widget.size) {
      case DspButtonSize.sm:
        return const EdgeInsets.symmetric(
          horizontal: DspTokens.spacing3,
          vertical: DspTokens.spacing1,
        );
      case DspButtonSize.md:
        return const EdgeInsets.symmetric(
          horizontal: DspTokens.spacing4,
          vertical: DspTokens.spacing2,
        );
      case DspButtonSize.lg:
        return const EdgeInsets.symmetric(
          horizontal: DspTokens.spacing6,
          vertical: DspTokens.spacing3,
        );
    }
  }

  double _getFontSize() {
    switch (widget.size) {
      case DspButtonSize.sm:
        return DspTokens.fontSizeTextXs;
      case DspButtonSize.md:
        return DspTokens.fontSizeTextMd;
      case DspButtonSize.lg:
        return DspTokens.fontSizeTextLg;
    }
  }

  double _getMinHeight() {
    switch (widget.size) {
      case DspButtonSize.sm:
        return 32;
      case DspButtonSize.md:
        return 40;
      case DspButtonSize.lg:
        return 48;
    }
  }
}

class _ButtonColors {
  const _ButtonColors({
    required this.background,
    required this.backgroundHover,
    required this.backgroundActive,
    required this.text,
  });

  final Color background;
  final Color backgroundHover;
  final Color backgroundActive;
  final Color text;
}
