## 0.0.5

* Android: the microphone no longer stays open after `setUp`. Each `setUp` left one more recorder running.
  `startSession` no longer has the 3 seconds of sound from before it was called, and calling `setUp` while it listens
  drops the result of that session.
* iOS: `createFingerPrint` and `recognizeFingerprint` no longer block the main thread
* Add `sampleRate` and `channels` to `createFingerPrint`
* Update the ACRCloud SDKs: 1.3.33 on Android, 1.7.0 on iOS
* Correct the README, the pod metadata and the CI workflow

## 0.0.4

* Update dependencies in pubspec.lock
* Upgrade Android Gradle plugin and dependencies
* Update build configuration for better compatibility

## 0.0.3

* Fix Bug

## 0.0.2

* Fix import paths
* Add iOS podspec file for iOS integration
* Bug fixes and improvements

## 0.0.1

* Initial release
* Basic ACRCloud music recognition functionality
* Support for Android and iOS platforms
