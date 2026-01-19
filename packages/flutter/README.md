# Design System Playground

Flutter components for Design System Playground.

## Installation

Add this package to your `pubspec.yaml`:

```yaml
dependencies:
  design_system_playground:
    path: ../../packages/flutter
```

## Usage

Import the package:

```dart
import 'package:design_system_playground/design_system_playground.dart';
```

### Theme Setup

Wrap your app with `DspTheme`:

```dart
DspTheme(
  data: DspThemeData.light, // or DspThemeData.dark
  child: YourApp(),
)
```

### Components

#### Button

```dart
DspButton(
  label: 'Click me',
  onPressed: () {},
  variant: DspButtonVariant.primary, // primary, secondary, ghost
  size: DspButtonSize.md, // sm, md, lg
)
```

#### Card

```dart
DspCard(
  variant: DspCardVariant.elevated, // elevated, outlined, filled
  child: DspCardContent(
    child: Text('Card content'),
  ),
)
```

#### Text

```dart
DspText(
  'Hello World',
  variant: DspTextVariant.h1, // h1, h2, h3, h4, body1, body2, caption, overline
  color: DspTextColor.primary, // primary, secondary, tertiary, inverse, brand, error, success
)
```

#### Box

```dart
DspBox(
  padding: 16,
  background: DspBackground.primary,
  borderRadius: 8,
  child: Text('Box content'),
)
```

## Available Components

- `DspButton` - Button component with variants and sizes
- `DspCard` - Card component with variants and optional header/footer
- `DspText` - Text component with typography variants
- `DspBox` - Layout box with spacing and styling utilities
- `DspTheme` - Theme provider for design tokens
- `DspTokens` - Design tokens (colors, spacing, typography, etc.)

## Development

Run linting:

```bash
yarn flutter:lint
```

Format code:

```bash
yarn flutter:format
```
