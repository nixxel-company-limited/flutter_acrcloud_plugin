# Warnings
> Read this file WHEN planning any significant change.

## How to use
Check these risks before editing files. If a change touches vendor binaries, public package API, or native setup behavior, confirm scope first.

## Do Not Modify Without Asking
- `android/libs/`: bundled vendor jar and native libraries; replacements can change SDK behavior, ABI support, or licensing implications.
- `ios/Libs/ACRCloudSDK.xcframework`: bundled vendor framework; upgrades should be deliberate and validated on-device.
- `lib/src/acrcloud_response.g.dart`: generated file; regenerate from source annotations instead of editing by hand.

## Common Pitfalls
- Method channel strings must match exactly across Dart, Kotlin, and Swift or calls will fail silently or throw at runtime.
- `ACRCloud.startSession()` assumes `ACRCloud.setUp()` has already succeeded; changing setup timing affects all consumers.
- Android permission flow uses `currentActivity!!` during `setUp`; activity lifecycle or background-engine changes can crash if not handled carefully.
- `ios/flutter_acrcloud_plugin.podspec` still reports version `0.0.1` and placeholder homepage/author data while `pubspec.yaml` is `0.0.4`.
- The example app is a single `example/example.dart` file rather than a standard Flutter example app structure, so manual verification may need extra setup.

## Breaking Change Risk
- Public Dart API in `lib/src/flutter_acrcloud_impl.dart`: package consumer surface
- Native method channel contract: cross-platform runtime integration
- Bundled ACRCloud SDK binaries: platform compatibility and recognition behavior
- Package metadata files (`pubspec.yaml`, podspec): release and publish health
