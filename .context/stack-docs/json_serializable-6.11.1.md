# json_serializable 6.11.1
> Read this file WHEN editing response models, `build.yaml`, or generated serializer files.

## How to use
Use these rules when changing any annotated Dart model. Update source annotations first, then regenerate code.

## Source
- Official `json_serializable` docs via Context7 on 2026-04-14
- Focus areas: `@JsonSerializable`, `@JsonKey`, generated `part` files, `build_runner`, and `create_to_json`

## Guidance Snapshot
- Annotated model files should declare a `part '*.g.dart';` and connect generated functions from `fromJson` and `toJson`.
- Run `dart run build_runner build` after changing annotated fields, constructor shape, or JSON options.
- `@JsonKey(...)` handles renamed fields, default values, and custom conversion logic.
- Builder configuration in `build.yaml` applies package-wide defaults for generated code.
- `create_to_json: true` tells the builder to generate `toJson` helpers in addition to `fromJson`.

## Notes For This Repo
- `lib/src/acrcloud_response.dart` is the source of truth for all ACRCloud response models.
- `build.yaml` enables `create_to_json: true` package-wide.
- The package uses `@JsonKey(name: ...)` and `defaultValue` to map snake_case ACRCloud fields safely.
- Never hand-edit `lib/src/acrcloud_response.g.dart`; regenerate it instead.
