# Architecture
> Read this file WHEN you need to understand project structure or file ownership.

## How to use
Use this as your map before touching code. Start here instead of exploring the repo from scratch.

## Directory Structure
`lib/`
- `flutter_acrcloud_plugin.dart` -> public package entrypoint that re-exports the supported Dart API.
- `src/` -> Dart implementation, response models, and generated serializers.

`android/`
- `build.gradle` -> Android library plugin config, Kotlin version, compile/min SDK, vendored libs wiring.
- `libs/` -> bundled ACRCloud Android SDK jar and native `.so` libraries.
- `src/main/` -> Android manifest plus Kotlin plugin implementation.

`ios/`
- `Classes/` -> Objective-C registrar shim, Swift plugin implementation, and ACRCloud headers.
- `Libs/` -> bundled `ACRCloudiOSSDK.xcframework`.
- `flutter_acrcloud_plugin.podspec` -> CocoaPods package metadata and linked system frameworks.

`example/`
- `example.dart` -> minimal manual demo app showing setup and recognition flow.

`test/`
- `acr_cloud_response_test.dart` -> JSON parsing coverage for music and custom file payloads.

`.github/workflows/`
- `dart.yml` -> CI workflow that installs dependencies, analyzes, and runs tests on `master` and `develop`.

`build.yaml`
- package-wide `json_serializable` builder configuration.

## Key Architecture Decisions
- Single method channel contract: Dart, Android, and iOS all communicate through the `flutter_acrcloud` channel and shared method names.
- One active recognition session: Dart holds a single static `ACRCloudSession`; starting a new session disposes the previous one.
- Code-generated response models: API payload parsing lives in `acrcloud_response.dart`, while serializer code is generated into `acrcloud_response.g.dart`.
- Vendored native SDKs: Android and iOS ACRCloud binaries are committed to the repo instead of being fetched dynamically.
- Native permission handling on setup: Android permission requests happen inside the plugin during `setUp`; iOS host-app permissions are documented for the consumer app.

## Key Files
- `lib/src/flutter_acrcloud_impl.dart` -> public Dart surface, session lifecycle, and method channel calls.
- `lib/src/acrcloud_response.dart` -> typed response models and JSON mapping annotations.
- `android/src/main/kotlin/com/nrubintech/flutter_acrcloud/FlutterAcrcloudPlugin.kt` -> Android permission flow, recognition start/stop, fingerprint helpers.
- `ios/Classes/SwiftFlutterAcrcloudPlugin.swift` -> iOS setup, recording lifecycle, and fingerprint helpers.
- `ios/Classes/FlutterAcrcloudPlugin.m` -> Objective-C bridge that registers the Swift implementation.
- `android/libs/acrcloud-universal-sdk-1.3.33.jar` -> bundled Android vendor SDK entrypoint.
- `ios/Libs/ACRCloudiOSSDK.xcframework` -> bundled iOS vendor SDK.
