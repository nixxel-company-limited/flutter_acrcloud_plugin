# Conventions
> Read this file WHEN writing new code or changing the Dart/native contract.

## How to use
Follow these patterns for all new work. If you change a contract between layers, update every layer in the same pass.

## Code Style
- No repo-local `analysis_options.yaml`, lint config, or formatter overrides were detected.
- Follow standard Dart and Flutter formatting with `dart format`.
- Prefer package imports for cross-file Dart references inside the package.

## Naming
- Dart files: `snake_case.dart`
- Dart classes and enums: `PascalCase`
- Dart methods, fields, and variables: `camelCase`
- Kotlin classes: `PascalCase`; methods/fields: `camelCase`
- Swift types: `PascalCase`; properties/functions: `camelCase`
- Channel and method names: keep exact string parity across Dart, Kotlin, and Swift

## Patterns
- Public API surface lives in `lib/flutter_acrcloud_plugin.dart`; keep internal details under `lib/src/`.
- Method channel calls must stay synchronized across all layers:
  Example: `setUp`, `listen`, `cancel`, `createFingerprint`, `recognizeFingerprint`, `volume`, `result`
- JSON models use `@JsonSerializable()` plus `@JsonKey(...)` for remote field names and defaults.
  Example: `@JsonKey(name: 'custom_files', defaultValue: <ACRCloudResponseCustomFileItem>[])`
- Generated files are outputs, not sources of truth.
  Example: update `acrcloud_response.dart`, then run `dart run build_runner build`
- Keep native bridge behavior thin; package-facing behavior should stay understandable from the Dart API first.

## Import Order
- Dart SDK imports first, then package imports.
- Keep generated `part` statements directly below imports in annotated model files.

## Contract Rules
- Do not rename `MethodChannel('flutter_acrcloud')` without updating every platform implementation.
- Do not hand-edit `lib/src/acrcloud_response.g.dart`; regenerate it.
- If you add a new native method, document it in Dart and mirror it on Android and iOS before release.
