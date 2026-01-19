# Design System Playground

A Flutter-based design system with Widgetbook for interactive component development and documentation.

## 📁 Project Structure

```
design-system-playground/
├── packages/
│   └── flutter/              # Flutter component library
│       ├── lib/
│       │   ├── src/
│       │   │   ├── components/  # Dsp components (DspButton, DspCard, etc.)
│       │   │   └── theme/       # DspTheme and DspThemeData
│       │   ├── tokens.dart      # DspTokens (colors, spacing, typography)
│       │   └── design_system_playground.dart
│       └── README.md
├── apps/
│   └── widgetbook/           # Widgetbook showcase app
│       ├── lib/
│       │   ├── design_system/
│       │   │   ├── foundation/  # Colors, Typography
│       │   │   └── components/  # Component showcases
│       │   └── main.dart
│       └── web/
└── .claude/                  # Claude Code configuration
    ├── commands/
    └── skills/
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.10.0 or higher
- Dart SDK 3.0.0 or higher
- Node.js 18.0.0 or higher
- Yarn 4.0.2

### Installation

1. Clone the repository:
```bash
cd design-system-playground
```

2. Install dependencies:
```bash
yarn install
cd packages/flutter && flutter pub get
cd ../../apps/widgetbook && flutter pub get
```

### Development

Run Widgetbook for interactive component development:

```bash
yarn widgetbook
```

This will start the Widgetbook app in Chrome at `http://localhost:XXXX`

## 🎨 Available Components

### Core Components

- **DspButton** - Button component with variants (primary, secondary, ghost) and sizes (sm, md, lg)
- **DspCard** - Card component with variants (elevated, outlined, filled)
- **DspText** - Text component with typography variants (h1-h4, body, caption)
- **DspBox** - Layout box with spacing and styling utilities

### Theme System

- **DspTheme** - Theme provider using InheritedWidget
- **DspThemeData** - Theme data with light and dark modes
- **DspTokens** - Design tokens for colors, spacing, typography, and radii

### Foundation

- **Colors** - Semantic color tokens (primary, background, text, border)
- **Typography** - Type scale and font families (Inter, Noto Sans KR)
- **Spacing** - Consistent spacing scale (4px increments)
- **Radius** - Border radius tokens

## 💻 Development Commands

### Widgetbook

```bash
# Run Widgetbook in Chrome
yarn widgetbook

# Or manually
cd apps/widgetbook && flutter run -d chrome
```

### Flutter Package

```bash
# Format code
yarn flutter:format

# Lint code
yarn flutter:lint

# Run tests
cd packages/flutter && flutter test
```

## 📖 Usage

### Basic Setup

```dart
import 'package:design_system_playground/design_system_playground.dart';

// Wrap your app with DspTheme
DspTheme(
  data: DspThemeData.light, // or DspThemeData.dark
  child: YourApp(),
)
```

### Using Components

```dart
// Button
DspButton(
  label: 'Click me',
  onPressed: () {},
  variant: DspButtonVariant.primary,
  size: DspButtonSize.md,
)

// Card
DspCard(
  variant: DspCardVariant.elevated,
  child: DspCardContent(
    child: Text('Card content'),
  ),
)

// Text
DspText(
  'Hello World',
  variant: DspTextVariant.h1,
  color: DspTextColor.primary,
)
```

### Accessing Theme

```dart
final theme = DspTheme.of(context);
final primaryColor = theme.colors.primary;
```

### Using Tokens

```dart
// Colors
DspTokens.colorPrimary500
DspTokens.semanticTextPrimary

// Spacing
DspTokens.spacing4  // 16px
DspTokens.spacing6  // 24px

// Typography
DspTokens.fontSizeTextMd
DspTokens.fontWeightMedium

// Radius
DspTokens.radiusBase  // 8px
```

## 🤖 AI-Powered Development

This project includes Claude Code integration for AI-assisted component development:

### `/implement-design` Command

Automatically implements Figma designs into Flutter components:

```bash
/implement-design <LINEAR-ID | FIGMA-URL> [--examples widgetbook|none]
```

**Features:**
- Fetches designs from Linear tickets or Figma URLs
- Generates production-ready Flutter code
- Creates Widgetbook showcases automatically
- Follows Effective Dart and Flutter best practices
- Uses Dsp naming conventions and design tokens

**Example:**
```bash
/implement-design KEPLR-1578 --examples widgetbook
```

## 🎯 Design Principles

### Naming Conventions

- **Components**: PascalCase with `Dsp` prefix (e.g., `DspButton`, `DspCard`)
- **Files**: snake_case with `dsp_` prefix (e.g., `dsp_button.dart`)
- **Enums**: PascalCase with `Dsp` prefix (e.g., `DspButtonVariant`)

### Code Standards

- Follow [Effective Dart](https://dart.dev/effective-dart) style guide
- Use `const` constructors wherever possible
- Prefer composition over inheritance
- Keep widgets small and focused (single responsibility)
- Use `DspTheme.of(context)` for theme access
- Use `DspTokens.*` for design tokens (never hardcode values)

### Performance

- Cache widgets in `final` state variables when subtrees don't change
- Use `const` widgets to improve rebuild performance
- Minimize nodes created by build method
- Extract mutable parts into child StatefulWidgets when possible

## 📚 Documentation

- [Flutter Package README](./packages/flutter/README.md)
- [Claude Code Skills](./.claude/skills/design-implementer/SKILL.md)
- [Flutter Patterns](./.claude/skills/design-implementer/references/flutter-patterns.md)

## 🛠️ Technology Stack

- **Flutter** - UI framework
- **Dart** - Programming language
- **Widgetbook** - Component development and documentation
- **Claude Code** - AI-assisted development

## 📄 License

This project is private and not licensed for public use.

---

**Design System Playground** - Built with Flutter 💙
