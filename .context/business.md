# Business Context
> Read this file WHEN you need project purpose, domain terms, or host-app integration context.

## How to use
Use these terms when reasoning about API shape, user-facing docs, or integration changes. This is a package for Flutter developers, not an end-user app.

## What This Project Does
- Provides a third-party Flutter plugin for ACRCloud music recognition.
- Exposes a small Dart API that lets Flutter apps configure credentials, start a recognition session, watch volume updates, and parse recognition results.
- Supports Android and iOS through native SDK bridges bundled inside the repository.

## Users
- Primary users: Flutter developers integrating ACRCloud into their mobile apps.
- Secondary users: QA or maintainers validating native recognition behavior on real devices.

## Domain Terms
| Term | Meaning |
|------|---------|
| ACRCloud | External audio recognition service used by the plugin |
| Recognition session | One live recognition flow started with `ACRCloud.startSession()` and completed by result or cancel |
| Fingerprint | Binary signature created from PCM audio for later recognition |
| Metadata | Structured payload returned by ACRCloud with recognized tracks or custom files |
| `acrid` | ACRCloud identifier for a matched asset |
| Custom files | User-managed audio references indexed in ACRCloud outside the standard music catalog |

## Integration Notes
- Host apps must supply valid ACRCloud credentials.
- Host apps must request microphone permission on both Android and iOS.
- Successful manual validation requires a real device or simulator setup that can access microphone input.
