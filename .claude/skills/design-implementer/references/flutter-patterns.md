# Flutter Implementation Patterns

Reference patterns from existing Button component in `/packages/flutter/lib/src/components/dsp_button.dart`

## Community Standards

This implementation follows official Flutter/Dart best practices.

### Official Style Guide: Effective Dart
- **Source**: [dart.dev/effective-dart](https://dart.dev/effective-dart)
- **Key Principles**:
  - Use `dart format` for consistent code formatting
  - Follow Dart naming conventions (PascalCase for classes, camelCase for variables)
  - Prefer `const` constructors wherever possible
  - Use `final` for values that won't change after initialization

### Widget Composition Best Practices
- **Source**: [Flutter Widget Composition Guide](https://apexive.com/post/guide-to-widget-composition-in-flutter)
- **Key Principles**:
  - Prefer composition over inheritance
  - Keep widgets small and focused (single responsibility)
  - Extract reusable parts into separate widgets
  - Use `const` widgets to improve rebuild performance

### StatefulWidget Performance Patterns
- **Source**: [StatefulWidget API Documentation](https://api.flutter.dev/flutter/widgets/StatefulWidget-class.html)
- **Key Principles**:
  - Minimize nodes created by build method
  - Cache widgets in `final` state variables when subtrees don't change
  - Use `const` constructors for immutable widgets
  - Extract mutable parts into child StatefulWidgets when possible

## File Structure

```
packages/flutter/lib/src/components/
  └── dsp_component_name.dart
```

## Component Template

```dart
import 'package:flutter/widgets.dart';
import '../../tokens.dart';
import '../theme/dsp_theme.dart';
import '../theme/dsp_theme_data.dart';

// 1. Define variant enum
enum DspDspComponentVariant { variant1, variant2, variant3 }

// 2. Define size enum
enum DspDspComponentSize { sm, md, lg }

// 3. Create StatefulWidget
class DspComponentName extends StatefulWidget {
  const DspComponentName({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = DspDspComponentVariant.variant1,
    this.size = DspDspComponentSize.md,
    // Add other component-specific properties
  });

  final String label;
  final VoidCallback? onPressed;
  final DspDspComponentVariant variant;
  final DspDspComponentSize size;

  @override
  State<DspComponentName> createState() => _DspComponentNameState();
}

// 4. Create State class with hover/press tracking
class _DspComponentNameState extends State<DspComponentName> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = DspTheme.of(context);
    final isDisabled = widget.onPressed == null;

    final colors = _getColors(theme, isDisabled);
    final padding = _getPadding();
    final fontSize = _getFontSize();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: isDisabled ? SystemMouseCursors.forbidden : SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: isDisabled ? null : (_) => setState(() => _isPressed = true),
        onTapUp: isDisabled ? null : (_) => setState(() => _isPressed = false),
        onTapCancel: isDisabled ? null : () => setState(() => _isPressed = false),
        onTap: isDisabled ? null : widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: padding,
          decoration: BoxDecoration(
            color: _getBackgroundColor(colors, isDisabled),
            borderRadius: BorderRadius.circular(DspTokens.radiusBase),
            border: widget.variant == DspComponentVariant.variant2
                ? Border.all(color: theme.colors.borderDefault)
                : null,
          ),
          child: Opacity(
            opacity: isDisabled ? 0.5 : 1.0,
            child: Text(
              widget.label,
              style: TextStyle(
                fontFamily: DspTokens.fontFamilyInter,
                fontSize: fontSize,
                fontWeight: DspTokens.fontWeightMedium,
                color: colors.text,
                height: DspTokens.fontLineHeightDefault,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 5. Color helper method
  _ComponentColors _getColors(DspThemeData theme, bool isDisabled) {
    switch (widget.variant) {
      case DspComponentVariant.variant1:
        return _ComponentColors(
          background: theme.colors.primary,
          backgroundHover: theme.colors.primaryHover,
          backgroundActive: theme.colors.primaryActive,
          text: theme.colors.textInverse,
        );
      case DspComponentVariant.variant2:
        return _ComponentColors(
          background: theme.colors.backgroundTertiary,
          backgroundHover: theme.colors.borderDefault,
          backgroundActive: theme.colors.borderStrong,
          text: theme.colors.textPrimary,
        );
      case DspComponentVariant.variant3:
        return _ComponentColors(
          background: const Color(0x00000000), // Transparent
          backgroundHover: theme.colors.backgroundTertiary,
          backgroundActive: theme.colors.borderDefault,
          text: theme.colors.textPrimary,
        );
    }
  }

  // 6. State-based background color
  Color _getBackgroundColor(_ComponentColors colors, bool isDisabled) {
    if (isDisabled) return colors.background;
    if (_isPressed) return colors.backgroundActive;
    if (_isHovered) return colors.backgroundHover;
    return colors.background;
  }

  // 7. Size-based padding
  EdgeInsets _getPadding() {
    switch (widget.size) {
      case DspComponentSize.sm:
        return const EdgeInsets.symmetric(
          horizontal: DspTokens.spacing3,
          vertical: DspTokens.spacing1,
        );
      case DspComponentSize.md:
        return const EdgeInsets.symmetric(
          horizontal: DspTokens.spacing4,
          vertical: DspTokens.spacing2,
        );
      case DspComponentSize.lg:
        return const EdgeInsets.symmetric(
          horizontal: DspTokens.spacing6,
          vertical: DspTokens.spacing3,
        );
    }
  }

  // 8. Size-based font size
  double _getFontSize() {
    switch (widget.size) {
      case DspComponentSize.sm:
        return DspTokens.fontSizeTextXs;
      case DspComponentSize.md:
        return DspTokens.fontSizeTextMd;
      case DspComponentSize.lg:
        return DspTokens.fontSizeTextLg;
    }
  }
}

// 9. Private color data class
class _ComponentColors {
  const _ComponentColors({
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
```

## Key Patterns

### 1. **StatefulWidget for Interactivity**
- Use `StatefulWidget` for components with hover/press states
- Track `_isHovered` and `_isPressed` in state
- Update state in `MouseRegion` and `GestureDetector` callbacks

### 2. **Theme Integration**
- Import and use `DspTheme.of(context)` to access theme
- Import design tokens from `../../tokens.dart`
- Never hardcode values - always use tokens or theme

### 3. **Variant and Size Management**
- Define enums for variants and sizes (e.g., `DspComponentVariant`)
- Use switch statements in helper methods to return appropriate values

### 4. **Interactive States**
- Wrap component in `MouseRegion` for hover detection
- Wrap in `GestureDetector` for press/tap handling
- Use `AnimatedContainer` for smooth transitions (150ms)

### 5. **Disabled State**
- Check if `onPressed == null` to determine disabled state
- Apply 0.5 opacity via `Opacity` widget
- Change cursor to `SystemMouseCursors.forbidden`

### 6. **Color State Management**
- Create private `_ComponentColors` class to hold color states
- Implement `_getBackgroundColor` method with priority: disabled > pressed > hovered > default

### 7. **Naming Convention**
- Use PascalCase for component classes with Dsp prefix (e.g., `DspButton`, `DspCheckbox`)
- Use snake_case for file names with dsp_ prefix (e.g., `dsp_button.dart`, `dsp_checkbox.dart`)

## Export to Package

After creating component, add to `/packages/flutter/lib/design_system_playground.dart`:

```dart
export 'src/components/dsp_component_name.dart';
```

## Available Theme Tokens

### Colors (from theme)
- `theme.colors.primary` / `primaryHover` / `primaryActive`
- `theme.colors.backgroundPrimary` / `backgroundSecondary` / `backgroundTertiary`
- `theme.colors.textPrimary` / `textSecondary` / `textInverse`
- `theme.colors.borderDefault` / `borderStrong`

### Spacing (from DspTokens)
- `DspTokens.spacing1` through `DspTokens.spacing8` (4px increments)

### Typography (from DspTokens)
- `DspTokens.fontSizeTextXs|Sm|Md|Lg|Xl`
- `DspTokens.fontFamilyInter`
- `DspTokens.fontWeightRegular|Medium|Semibold|Bold`
- `DspTokens.fontLineHeightDefault|Tight|Relaxed`

### Border Radius (from DspTokens)
- `DspTokens.radiusBase|Sm|Lg|Full`

## Common Patterns

### Full Width Component
```dart
final bool fullWidth;

constraints: BoxConstraints(
  minWidth: widget.fullWidth ? double.infinity : 0,
),
```

### Loading State
```dart
final bool isLoading;

if (widget.isLoading)
  const Text('Loading...')
else
  Text(widget.label, ...)
```

### Leading/Trailing Widgets
```dart
final Widget? leading;
final Widget? trailing;

Row(
  children: [
    if (widget.leading != null) ...[
      widget.leading!,
      const SizedBox(width: DspTokens.spacing2),
    ],
    Text(widget.label),
    if (widget.trailing != null) ...[
      const SizedBox(width: DspTokens.spacing2),
      widget.trailing!,
    ],
  ],
)
```

### Conditional Border
```dart
decoration: BoxDecoration(
  border: widget.variant == DspComponentVariant.secondary
      ? Border.all(color: theme.colors.borderDefault)
      : null,
),
```

### Transparent Color
```dart
// Use for ghost/transparent variants
background: const Color(0x00000000),
```

## Widgetbook Integration

See existing pattern in `/apps/widgetbook/lib/` for creating component showcases.
