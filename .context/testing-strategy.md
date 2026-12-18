# Testing Strategy
> Read this file BEFORE writing or modifying any tests.

## How to use
Treat the current strategy as lightweight and package-focused. Add coverage when changing public API contracts, generated models, or native bridge behavior.

## Approach
- Inferred current practice: test-after, not strict TDD
- Existing automation is narrow and focuses on Dart-side behavior only

## Frameworks
- Unit/Integration: `flutter_test`
- E2E: none detected

## Coverage
- Target: not specified in repo docs
- Current: unknown by percentage; 1 test file focused on JSON parsing only

## What to Test
- Unit:
  - response parsing and default values
  - session lifecycle and setup guards
  - any new pure-Dart helper logic
- Integration:
  - method channel contract changes
  - Android/iOS result payload parity if mocks or harnesses are added
- Manual / device validation:
  - microphone permission flow
  - live recognition start/cancel behavior
  - fingerprint generation and recognition using real credentials

## Rules
- If you change `acrcloud_response.dart`, regenerate serializers before running tests.
- If you change method names or payload shapes, validate all three layers: Dart, Android, iOS.
- Native SDK or permission-flow changes should include a manual verification note even if automated coverage stays unchanged.
