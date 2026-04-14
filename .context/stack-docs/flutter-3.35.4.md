# Flutter 3.35.4
> Read this file WHEN changing plugin package structure, platform channels, or release expectations.

## How to use
Treat this as the official Flutter guidance snapshot for how this plugin should stay organized and how Dart talks to native Android and iOS code.

## Source
- Official Flutter docs via Context7 on 2026-04-14
- Focus areas: plugin package development, platform channels, and package maintenance conventions

## Guidance Snapshot
- Use a plugin package when Dart code needs platform APIs that are not available in pure Dart.
- Keep the app-facing Dart API separate from platform-specific implementations, even in a non-federated package.
- Register native implementations with `FlutterPlugin` and use a stable `MethodChannel` name for Dart/native communication.
- Only send platform-channel-compatible values across the channel; keep payload formats stable across Android and iOS.
- iOS plugin code typically lives in `ios/Classes/` and Android plugin code in `android/src/main/...`.
- Flutter also documents a federated-plugin approach; consider it only if platform implementations or supported platforms grow enough to justify splitting packages.

## Notes For This Repo
- The current repository is a non-federated plugin package with one Dart surface and native Android/iOS implementations.
- The repo already matches the documented plugin pattern: Dart API at the package level, Kotlin and Swift platform code under their platform folders, and a shared method channel contract.
- If support expands beyond Android/iOS or platform logic diverges heavily, a federated split may become worthwhile.
