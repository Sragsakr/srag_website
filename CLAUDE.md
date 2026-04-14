# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**srag_website** is a Flutter application that builds to web, Android, and iOS. Currently in early stages with a basic counter app template as the starting point.

- **Technology Stack**: Flutter, Dart
- **Target Platforms**: Web (primary), Mobile (iOS/Android)
- **Architecture**: Standard Flutter app structure with Material Design
- **Minimum Dart SDK**: 3.10.7

## Development Commands

### Initial Setup
```bash
flutter pub get          # Install dependencies
flutter pub upgrade      # Update to latest compatible versions
```

### Running the App
```bash
flutter run              # Run on default device/simulator
flutter run -d chrome    # Run in Chrome (for web development)
flutter run -d web       # Run on web
```

### Hot Reload & Hot Restart
- **Hot reload** (r): Apply code changes without losing app state (use for quick iterations)
- **Hot restart** (R): Rebuild app from scratch and restart (use when state needs reset)
- **Quit** (q): Exit the running app

### Linting & Analysis
```bash
flutter analyze                      # Run Dart analyzer for errors/warnings
flutter analyze --no-fatal-infos     # Run analysis, don't fail on info-level issues
```

Linting is configured via `analysis_options.yaml` with `package:flutter_lints/flutter.yaml` as the base. To customize rules, uncomment and modify the `rules:` section in `analysis_options.yaml`.

### Testing
```bash
flutter test                         # Run all tests
flutter test test/widget_test.dart   # Run a specific test file
flutter test --coverage              # Run tests and generate coverage report
```

Tests are located in the `test/` directory. Currently includes a basic widget test for the counter functionality.

### Building
```bash
flutter build web                    # Build web release
flutter build apk                    # Build Android APK
flutter build ios                    # Build iOS app
```

Web artifacts are generated in `build/web/`. Index file is at `web/index.html`.

## Project Structure

```
lib/
  main.dart              # App entry point with MyApp (root) and MyHomePage (home widget)

test/
  widget_test.dart       # Widget tests for UI components

web/
  index.html             # Web app HTML shell
  manifest.json          # Web app manifest
  favicon.png, icons/    # Web assets

pubspec.yaml             # Package manifest and dependencies
analysis_options.yaml    # Dart linter configuration
```

## Architecture Notes

### Current State
- **Single file structure**: All code currently in `lib/main.dart`
- **State management**: Using `StatefulWidget` with `setState()` for local state
- **Theme**: Material Design with `ThemeData` (deep purple seed color)

### As the Project Grows
- Extract widgets to separate files in `lib/` once complexity increases
- Consider state management solutions (Provider, Riverpod, BLoC) if app grows beyond simple setState patterns
- Keep web-specific optimizations in the `web/` directory for custom HTML/CSS if needed

## Dependencies

**Runtime Dependencies:**
- `cupertino_icons`: iOS-style icons (already added, not actively used)

**Dev Dependencies:**
- `flutter_test`: Built-in widget testing framework
- `flutter_lints`: Recommended lint rules for Flutter apps

Dependencies are minimal by design. The `.pubspec.lock` file locks exact versions—delete it only if you need to force a fresh resolution.

## Common Tasks

**Check for issues without building:**
```bash
flutter analyze
```

**Verify app works locally:**
```bash
flutter run -d chrome  # Web is the primary platform
```

**Run tests before committing:**
```bash
flutter test
```

## Important Notes

1. **Hot Reload Limitation**: Hot reload maintains app state, which is useful for UI iteration but can hide state initialization bugs. Use hot restart (R) when you modify constructors or initialization logic.

2. **Web Development**: The app builds to web using flutter web. Chrome DevTools can debug the Dart code via the Dart DevTools extension or Chrome DevTools.

3. **Flutter Channel**: This project targets a specific Flutter version. Check `.metadata` file for the exact version and channel if you encounter unexpected behavior across environments.

4. **Asset Management**: Web assets (icons, images, fonts) should be added to `pubspec.yaml` and referenced with asset paths. Currently includes Material Icons by default.

5. **Linting**: All code should pass `flutter analyze` with no errors. Info-level lints can be ignored if justified with a comment (e.g., `// ignore: avoid_print`).
