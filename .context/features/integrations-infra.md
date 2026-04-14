# Integrations & Infrastructure
> Read this file BEFORE modifying external SDKs, platform channels, permissions, CI, or release metadata.

## How to use
Use this file as the dependency and risk map for everything outside the pure Dart package surface. Changes here often span multiple files and platforms.

## External Integrations

### ACRCloud Recognition Service
- **Purpose:** remote music recognition and fingerprint matching
- **Dart touchpoints:** `lib/src/flutter_acrcloud_impl.dart`
- **Android touchpoints:** `android/src/main/kotlin/com/nrubintech/flutter_acrcloud/FlutterAcrcloudPlugin.kt`, `android/libs/acrcloud-universal-sdk-1.3.26.jar`, `android/libs/**/*.so`
- **iOS touchpoints:** `ios/Classes/SwiftFlutterAcrcloudPlugin.swift`, `ios/Libs/ACRCloudSDK.xcframework`
- **Inputs:** `accessKey`, `accessSecret`, `host`, PCM bytes, fingerprint bytes
- **Outputs:** result JSON string, live volume callbacks

### Flutter Platform Channel
- **Channel name:** `flutter_acrcloud`
- **Inbound methods from Dart:** `setUp`, `listen`, `cancel`, `createFingerprint`, `recognizeFingerprint`
- **Outbound callbacks to Dart:** `volume`, `result`
- **Risk:** any method rename or payload mismatch breaks runtime behavior across all platforms

## Platform / Runtime Requirements

### Android
- **Plugin class:** `FlutterAcrcloudPlugin`
- **Permission flow:** requests `Manifest.permission.RECORD_AUDIO` during `setUp`
- **Build config:** AGP `8.1.0`, Kotlin `1.8.22`, `compileSdk 36`, `minSdk 21`
- **Native assets:** ACRCloud jar plus multiple ABI `.so` files under `android/libs/`
- **Manifest status:** plugin manifest is empty; README instructs consuming apps to add `RECORD_AUDIO`

### iOS
- **Plugin class:** `SwiftFlutterAcrcloudPlugin` via Objective-C registrar shim
- **Runtime frameworks:** `AudioToolbox`, `AVFoundation`, `Security`
- **Vendored asset:** `ios/Libs/ACRCloudSDK.xcframework`
- **Host-app requirement:** consuming app must define `NSMicrophoneUsageDescription`
- **Podspec risk:** metadata still shows version `0.0.1`, placeholder homepage, and placeholder author info

## CI / Release Infrastructure
- **Workflow:** `.github/workflows/dart.yml`
- **Triggers:** push and pull request on `master`
- **Checks:** `dart pub get`, `dart analyze`, `flutter test`
- **Release automation:** none detected
- **Publish path:** appears manual via pub.dev tooling

## Package Metadata Surface
- `pubspec.yaml` -> package version `0.0.4`, homepage, plugin registration
- `CHANGELOG.md` -> release history through `0.0.4`
- `ios/flutter_acrcloud_plugin.podspec` -> outdated relative to `pubspec.yaml`

## Operational Risks
- Vendored SDK upgrades require platform validation and may change ABI/platform support.
- Microphone permissions are documented in README but not enforced by package metadata alone.
- The example app does not exercise `createFingerprint` or `recognizeFingerprint`, so those paths depend on manual verification.
- CI does not currently prove native runtime behavior, only Dart analysis and tests.

## Unmapped
- No webhook integrations, cloud infrastructure configs, or service health endpoints detected.
- No automated release pipeline detected; manual publishing remains an external operational step.
