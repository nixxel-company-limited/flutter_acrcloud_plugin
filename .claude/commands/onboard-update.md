# /onboard-update

Refresh the generated onboarding context incrementally instead of re-scanning everything.

## Steps
1. Read `.context/onboard-meta.json`.
2. Diff from the recorded commit to the current HEAD:
   - `git diff {git_commit}..HEAD --name-only`
3. Update only the affected context files:
   - `pubspec.yaml`, `pubspec.lock`, `build.yaml`, platform build files -> stack detection, conventions, workflow, stack docs
   - `lib/**` -> architecture, conventions, warnings, testing strategy
   - `android/**`, `ios/**` -> architecture, warnings, workflow
   - `.github/workflows/**` -> workflow
   - `README.md`, `CHANGELOG.md` -> business, workflow, warnings
4. Refresh stack docs if versions changed or cached docs are older than 7 days.
5. Preserve interview answers and any existing `.context/features/*` audit files.
6. Update `.context/onboard-meta.json` with the new timestamp and commit hash.

## Output
- Summarize what changed.
- Note whether stack docs were refreshed.
- Ask whether the user also wants `/onboard-audit --update`.
