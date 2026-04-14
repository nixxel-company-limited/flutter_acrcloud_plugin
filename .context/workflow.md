# Workflow
> Read this file WHEN working with CI, publishing, or repo-level process changes.

## How to use
Check this before changing automation or release metadata. The repo has light process automation, so most release steps are still manual.

## Branch Strategy
- Default branch detected: `master`
- No explicit branching policy or contribution guide was found in the repo.
- Use normal Git safety practices and assume feature-branch workflow unless the user says otherwise.

## CI/CD Pipeline
- Provider: GitHub Actions
- Workflow file: `.github/workflows/dart.yml`
- Triggers: pushes to `master`, pull requests targeting `master`
- Steps:
  - checkout
  - setup Dart via pinned `dart-lang/setup-dart` commit
  - `dart pub get`
  - `dart analyze`
  - `flutter test`

## Deploy / Publish
- No automated publish or release workflow was detected.
- Expected package-maintenance commands are manual:
  - dependency install: `flutter pub get`
  - analysis: `dart analyze`
  - tests: `flutter test`
  - package validation: `flutter pub publish --dry-run`

## Git Hooks
- No `.husky/`, pre-commit, or other local Git hook config was detected.

## Notes
- CI installs Dart explicitly but does not show an explicit Flutter setup step; verify runner compatibility before relying on CI changes.
- Release metadata spans both `pubspec.yaml` and `ios/flutter_acrcloud_plugin.podspec`; keep them aligned.
