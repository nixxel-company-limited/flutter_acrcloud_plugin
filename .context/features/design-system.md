# Design System & UI
> Read this file BEFORE modifying UI components, theming, forms, or demo text.

## How to use
Use this file to keep the example app minimal and consistent. This repo does not contain a reusable component library, so prefer simple stock Flutter widgets unless the example genuinely needs more complexity.

## Theming
- **Library:** Flutter Material
- **Config location:** `example/example.dart`
- **Theme setup:** `ThemeData(primarySwatch: Colors.blue)`
- **Dark mode:** none detected
- **Custom tokens:** none detected beyond the default Material blue swatch

## Component Inventory

### Demo Screen Components
| Component | File | Purpose | Notes |
|-----------|------|---------|-------|
| `MyApp` | `example/example.dart` | App bootstrap and theme setup | wraps the single demo screen in `MaterialApp` |
| `ExampleHomePage` | `example/example.dart` | Demo interaction surface | starts recognition and renders the result |
| `CircularProgressIndicator` | `example/example.dart` | Listening/loading feedback | only shown while `_isListening` is true |
| `ElevatedButton` | `example/example.dart` | Starts a recognition session | disabled while listening |
| `Text` | `example/example.dart` | Displays recognition result | shows track title or fallback message |

## Form / Input Patterns
- No forms, validators, or text input widgets detected.
- Credentials are hardcoded placeholders in the example setup method; they are not collected through UI.

## Localization
- No locale files or i18n framework detected.
- All demo strings are inline English strings in `example/example.dart`.

## Accessibility
- No explicit `Semantics` widgets or accessibility labels detected.
- Accessibility currently depends on default Material widget behavior.

## UI Conventions
- Keep the example intentionally small: one screen, one main action, one result area.
- If you add new UI text, keep it concise and consider whether the package needs localization support before expanding the demo.
- Avoid turning the example into production app scaffolding; it should remain a package demo first.

## Unmapped
- No shared widget library or token system detected.
- No form or localization layer exists today; this is expected, not dead code.
