# Feature Map
> Read this file WHEN you need to understand how a feature works end-to-end.
> Read the specific feature section you are changing instead of scanning the whole repo.

## How to use
This repo has only a few concrete features. Use this map to trace a change across the demo app, Dart API, native bridges, and packaged SDK assets.

## Features

### Live Recognition Session

**Frontend / Demo:**
- Pages/Screens: `/` -> `ExampleHomePage` in `example/example.dart`
- State: local `_isListening` and `_result` fields managed with `setState`
- Components: `Scaffold`, `CircularProgressIndicator`, `ElevatedButton`, result `Text`

**Plugin API:**
- Dart: `ACRCloud.setUp`, `ACRCloud.startSession`, `ACRCloudSession.volumeStream`, `ACRCloudSession.result`, `ACRCloudSession.cancel`
- Channel callbacks: `volume`, `result`

**Platform / Infra:**
- Android: microphone permission request, `client.startRecognize()`, `client.stopRecordToRecognize()`
- iOS: `startRecordRec()`, `stopRecordRec()`, result and volume blocks
- Integrations: ACRCloud remote recognition service, bundled Android jar/ABI libs, bundled iOS xcframework

**Data:**
- No local database or persistent state
- Result payload is parsed into `ACRCloudResponse` and related model classes

**Auth / Security:**
- No user auth
- Requires host-app microphone permission and valid ACRCloud credentials

---

### Fingerprint Utility Flow

**Frontend / Demo:**
- No example UI currently exercises this feature

**Plugin API:**
- Dart: `ACRCloud.createFingerPrint`, `ACRCloud.recognizeFingerprint`
- Android: `ACRCloudClient.createClientFingerprint`, `client.recognizeFingerprint(...)`
- iOS: `ACRCloudRecognition.get_fingerprint`, `_client!.recognize_fp(...)`

**Platform / Infra:**
- Depends on the same `flutter_acrcloud` method channel contract
- Uses raw byte payloads across the Dart/native boundary

**Data:**
- Input: PCM byte array or fingerprint byte array
- Output: fingerprint bytes or parsed `ACRCloudResponse`

**Auth / Security:**
- `recognizeFingerprint` still requires prior `setUp` with credentials

---

### Response Model Parsing

**Frontend / Demo:**
- No UI-specific route; used by package consumers and tests

**Plugin API:**
- Source models: `lib/src/acrcloud_response.dart`
- Generated serializers: `lib/src/acrcloud_response.g.dart`
- Tests: `test/acr_cloud_response_test.dart`

**Platform / Infra:**
- Upstream result payloads arrive as JSON strings from Android/iOS callbacks
- Code generation is controlled by `build.yaml` and `json_serializable`

**Data:**
- Models cover `status`, `metadata.music`, and `metadata.customFiles`
- Defaults are important for absent arrays like `music` and `custom_files`

## Unmapped

### Orphan Pages / Screens
- None beyond the single demo screen; the repo is a plugin package rather than a multi-screen app.

### Orphan State
- No dedicated store/provider layer detected.

### Orphan Endpoints
- No HTTP endpoints or middleware detected.

### Orphan Jobs
- No jobs, workers, or scheduled tasks detected.

### Unused Data Layer
- No database, migrations, or cache layer detected.

### Feature Gaps
- Fingerprint utility methods are implemented in Dart, Android, and iOS but are not exercised by the example app.
- Native runtime behavior is not covered by automated tests; only response parsing is tested today.
