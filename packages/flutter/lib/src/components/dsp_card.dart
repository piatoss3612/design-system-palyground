import 'package:flutter/widgets.dart';
import '../../tokens.dart';
import '../theme/dsp_theme.dart';
import '../theme/dsp_theme_data.dart';

enum DspCardVariant { elevated, outlined, filled }

enum DspCardSize { compact, defaultSize, large }

class DspCard extends StatefulWidget {
  const DspCard({
    super.key,
    this.variant = DspCardVariant.elevated,
    this.size = DspCardSize.defaultSize,
    this.clickable = false,
    this.disabled = false,
    this.selected = false,
    this.onTap,
    required this.child,
  });

  final DspCardVariant variant;
  final DspCardSize size;
  final bool clickable;
  final bool disabled;
  final bool selected;
  final VoidCallback? onTap;
  final Widget child;

  @override
  State<DspCard> createState() => _DspCardState();
}

class _DspCardState extends State<DspCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = DspTheme.of(context);
    final isInteractive = widget.clickable || widget.onTap != null;
    final isDisabled = widget.disabled;

    final decoration = _getDecoration(theme, isDisabled);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: isInteractive && !isDisabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: isInteractive && !isDisabled ? widget.onTap : null,
        child: Semantics(
          button: isInteractive,
          enabled: !isDisabled,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            decoration: decoration,
            child: Opacity(
              opacity: isDisabled ? 0.5 : 1.0,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _getDecoration(DspThemeData theme, bool isDisabled) {
    Color backgroundColor;
    BoxBorder? border;
    List<BoxShadow>? boxShadow;

    switch (widget.variant) {
      case DspCardVariant.elevated:
        backgroundColor = theme.colors.backgroundPrimary;
        border = null;
        boxShadow = _isHovered && !isDisabled
            ? [
                const BoxShadow(
                  color: Color(0x1A000000),
                  blurRadius: 15,
                  offset: Offset(0, 10),
                  spreadRadius: -3,
                ),
                const BoxShadow(
                  color: Color(0x0F000000),
                  blurRadius: 6,
                  offset: Offset(0, 4),
                  spreadRadius: -2,
                ),
              ]
            : [
                const BoxShadow(
                  color: Color(0x1A000000),
                  blurRadius: 3,
                  offset: Offset(0, 1),
                ),
                const BoxShadow(
                  color: Color(0x0F000000),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ];
        break;
      case DspCardVariant.outlined:
        backgroundColor = theme.colors.backgroundPrimary;
        border = Border.all(
          color: widget.selected
              ? theme.colors.borderFocus
              : theme.colors.borderDefault,
          width: widget.selected ? 2 : 1,
        );
        boxShadow = null;
        break;
      case DspCardVariant.filled:
        backgroundColor = theme.colors.backgroundSecondary;
        border = null;
        boxShadow = null;
        break;
    }

    if (widget.selected && widget.variant == DspCardVariant.elevated) {
      border = Border.all(
        color: theme.colors.borderFocus,
        width: 2,
      );
    }

    return BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(DspRadius.lg),
      border: border,
      boxShadow: boxShadow,
    );
  }
}

class DspCardHeader extends StatelessWidget {
  const DspCardHeader({
    super.key,
    required this.title,
    this.action,
    this.size = DspCardSize.defaultSize,
  });

  final String title;
  final Widget? action;
  final DspCardSize size;

  @override
  Widget build(BuildContext context) {
    final theme = DspTheme.of(context);
    final padding = _getPadding();

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: theme.colors.borderDefault,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: DspTokens.fontFamilyInter,
              fontSize: DspTokens.fontSizeTextLg,
              fontWeight: DspTokens.fontWeightSemibold,
              color: theme.colors.textPrimary,
            ),
          ),
          if (action != null) action!,
        ],
      ),
    );
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case DspCardSize.compact:
        return const EdgeInsets.all(DspTokens.spacing3);
      case DspCardSize.defaultSize:
        return const EdgeInsets.all(DspTokens.spacing4);
      case DspCardSize.large:
        return const EdgeInsets.all(DspTokens.spacing6);
    }
  }
}

class DspCardContent extends StatelessWidget {
  const DspCardContent({
    super.key,
    required this.child,
    this.size = DspCardSize.defaultSize,
  });

  final Widget child;
  final DspCardSize size;

  @override
  Widget build(BuildContext context) {
    final padding = _getPadding();

    return Padding(
      padding: padding,
      child: child,
    );
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case DspCardSize.compact:
        return const EdgeInsets.all(DspTokens.spacing3);
      case DspCardSize.defaultSize:
        return const EdgeInsets.all(DspTokens.spacing4);
      case DspCardSize.large:
        return const EdgeInsets.all(DspTokens.spacing6);
    }
  }
}

class DspCardFooter extends StatelessWidget {
  const DspCardFooter({
    super.key,
    required this.child,
    this.size = DspCardSize.defaultSize,
  });

  final Widget child;
  final DspCardSize size;

  @override
  Widget build(BuildContext context) {
    final theme = DspTheme.of(context);
    final padding = _getPadding();

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: theme.colors.borderDefault,
            width: 1,
          ),
        ),
      ),
      child: child,
    );
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case DspCardSize.compact:
        return const EdgeInsets.all(DspTokens.spacing3);
      case DspCardSize.defaultSize:
        return const EdgeInsets.all(DspTokens.spacing4);
      case DspCardSize.large:
        return const EdgeInsets.all(DspTokens.spacing6);
    }
  }
}
