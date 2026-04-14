# /onboard-audit

Run the optional Phase 3 feature audit and generate `.context/features/*`.

## Steps
1. Scan only categories that have signals in this repo.
2. For this plugin repo, check first:
   - Pages & Routing -> `example/example.dart`
   - Design System & UI -> `example/example.dart`
   - Integrations & Infra -> `android/libs/`, `ios/Libs/`, native bridge files, CI
3. Skip categories with no signals and record skips in `.context/features/audit-meta.json`.
4. Generate:
   - `.context/features/_feature-map.md`
   - `.context/features/pages-routing.md`
   - `.context/features/design-system.md`
   - `.context/features/integrations-infra.md`
   - any additional category files only if signals are found
5. Update `CLAUDE.md` with feature-routing rules after the files exist.
6. Mark `audit_done: true` in `.context/onboard-meta.json`.

## Output
- Summarize which categories were generated and which were skipped.
- Call out orphaned or risky files, especially public API, native bridges, and vendored SDK assets.
