# Workflow
> Read this file WHEN working with CI, publishing, or repo-level process changes.

## How to use
Check this before changing automation or release metadata. The repo has light process automation, so most release steps are still manual.

## Branch Strategy
- Default branch detected: `master`
- Work goes into `develop` through pull requests.
- Use normal Git safety practices and assume feature-branch workflow unless the user says otherwise.

## CI/CD Pipeline
- Provider: GitHub Actions
- Workflow file: `.github/workflows/dart.yml`
- Triggers: pushes to `master` and `develop`, pull requests targeting either
- Steps:
  - checkout
  - setup Flutter 3.35.4 via `subosito/flutter-action`
  - `flutter pub get`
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
- Release metadata spans both `pubspec.yaml` and `ios/flutter_acrcloud_plugin.podspec`; keep them aligned.
