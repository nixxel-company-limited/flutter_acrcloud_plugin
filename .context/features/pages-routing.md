# Pages & Routing
> Read this file BEFORE modifying or creating any page, screen, or route.

## How to use
This repo is a plugin package, so routing exists only in the demo app. Check this file before changing the example flow or adding new screens so you keep the demo aligned with the package API.

## Route Index

| Route / Screen | File | Auth | API Calls | Layout |
|----------------|------|------|-----------|--------|
| `/` -> `ExampleHomePage` | `example/example.dart` | none | none directly; calls plugin API `ACRCloud.setUp()` and `ACRCloud.startSession()` | `MaterialApp` root |

## Route Details

### `/` -> `ExampleHomePage`
- **File:** `example/example.dart`
- **Auth:** none
- **Data strategy:** local widget state with `setState`; no external state library
- **Plugin calls:** `ACRCloud.setUp`, `ACRCloud.startSession`, `session.volumeStream`, `session.result`
- **Key widgets:** `MaterialApp`, `Scaffold`, `AppBar`, `CircularProgressIndicator`, `ElevatedButton`
- **Route params:** none
- **Layout:** root `MaterialApp(home: ExampleHomePage())`

## Layout Hierarchy

`MaterialApp`
  -> `ExampleHomePage`
     -> centered `Column`
        -> loading indicator when listening
        -> text result when recognition completes
        -> primary action button to start recognition

## Navigation
- No named routes, `Navigator.push`, deep links, or router package usage detected.
- The example is a single-screen demo flow.

## Route Guards
- No route guards or auth gates detected.

## Unmapped
- No orphan screens detected beyond the single example home screen.
- The plugin library itself has no app routing surface; this is expected for a package repo.
