# Quickstart Guide - Serag Eldin Sabry Portfolio

This guide will help you get started with local development on the portfolio website built with Flutter and Dart.

## Prerequisites

- **Flutter SDK**: Version 3.10.7 or higher
  - [Install Flutter](https://flutter.dev/docs/get-started/install)
  - Verify installation: `flutter --version`

- **Dart SDK**: Included with Flutter (v3.10.7+)
  - Verify: `dart --version`

- **Git**: For version control
  - [Install Git](https://git-scm.com/downloads)

- **Code Editor**: VS Code, Android Studio, or IntelliJ IDEA
  - Install Flutter and Dart plugins for IDE support

## Setup

### 1. Clone the Repository

```bash
git clone https://github.com/SeragSakr/srag-website.git
cd srag-website
```

### 2. Install Dependencies

```bash
flutter pub get
```

This installs all required packages listed in `pubspec.yaml`.

### 3. Verify Installation

```bash
flutter analyze
```

You should see: **No issues found!**

## Development Workflow

### Start Development Server

For web development (recommended for portfolio):

```bash
flutter run -d chrome
```

This opens the app in Chrome with hot reload enabled.

### Alternative: Run on Other Devices

```bash
flutter run -d web              # Web in default browser
flutter run -d macos            # macOS app
flutter run -d windows          # Windows app
flutter run -d android          # Android emulator (requires setup)
flutter run -d ios              # iOS simulator (macOS only)
```

### Hot Reload & Hot Restart

While the app is running, press:
- **r**: Hot reload (preserves app state, reloads code)
- **R**: Hot restart (rebuilds app from scratch)
- **w**: Toggle web DevTools
- **q**: Quit the app

### Code Analysis

Check for lint issues and errors:

```bash
flutter analyze                    # Report all issues
flutter analyze --no-fatal-infos   # Ignore info-level issues
```

### Format Code

Automatically format all Dart files:

```bash
dart format lib test
```

Or format a specific file:

```bash
dart format lib/screens/home_screen.dart
```

## Project Structure

```
lib/
├── main.dart                  # App entry point
├── theme/                     # Theme configuration
│   ├── app_theme.dart        # Material theme setup
│   └── colors.dart           # Color constants
├── screens/                   # Full-page widgets
│   ├── home_screen.dart      # Home/landing page
│   ├── portfolio_screen.dart # Portfolio showcase
│   ├── skills_screen.dart    # Technical skills
│   └── contact_screen.dart   # Contact form
├── widgets/                   # Reusable UI components
│   ├── project_card.dart
│   ├── skill_badge.dart
│   ├── contact_form.dart
│   └── form_messages.dart
├── models/                    # Data models
│   ├── project.dart
│   ├── skill.dart
│   ├── profile.dart
│   └── experience.dart
├── services/                  # Business logic
│   ├── data_loader.dart      # Load JSON data
│   ├── filter_service.dart   # Project filtering
│   ├── skill_filter_service.dart
│   ├── form_service.dart     # Form submission (Formspree)
│   ├── analytics_service.dart # Google Analytics
│   ├── seo_service.dart      # SEO utilities
│   ├── sitemap_service.dart  # Sitemap generation
│   └── rate_limit_service.dart # Rate limiting
└── data/                      # Static JSON data
    ├── projects.json
    ├── skills.json
    ├── profile.json
    └── experience.json

test/
├── unit/                      # Unit tests
│   ├── services/
│   │   ├── data_loader_test.dart
│   │   └── validators_test.dart
│   └── widgets/
│       ├── project_card_test.dart
│       ├── skill_badge_test.dart
│       └── contact_form_test.dart
└── integration/               # Integration tests
    └── form_submission_test.dart

web/
├── index.html                 # Web app HTML shell
├── manifest.json             # PWA manifest
├── robots.txt                # SEO crawlers
└── icons/                    # App icons
```

## Testing

### Run All Tests

```bash
flutter test
```

### Run Specific Test File

```bash
flutter test test/unit/services/validators_test.dart
flutter test test/integration/form_submission_test.dart
```

### Generate Coverage Report

```bash
flutter test --coverage
```

Coverage report is saved in `coverage/lcov.info`.

## Building

### Web Build (Production)

```bash
flutter build web --release
```

Output: `build/web/` directory with optimized assets.

### Debug Build

```bash
flutter build web
```

### Other Platforms

```bash
flutter build apk                 # Android
flutter build ios                 # iOS
flutter build windows             # Windows
flutter build macos              # macOS
```

## Environment Configuration

### Local Development Variables

Create `.env` file (not committed to git):

```env
FORMSPREE_ID=your_formspree_id
GA_ID=G-YOUR_GA4_ID
```

### Updating Data

Portfolio data is stored in `lib/data/` as JSON files:

- **projects.json**: Add/edit projects with store links
- **skills.json**: Add/edit technical skills
- **profile.json**: Update contact info and social links
- **experience.json**: Add work experience entries

Changes reload automatically with hot reload.

## Debugging

### Flutter DevTools

Open DevTools while app is running:

```bash
flutter pub global activate devtools
devtools
```

Then in VS Code:
- Press `F5` to attach debugger
- Set breakpoints by clicking line numbers
- Inspect variables in Debug panel

### Chrome DevTools

For web development, Chrome DevTools is built-in:
- Open Chrome DevTools (F12)
- Use Console, Network, and Elements tabs
- Debug Dart code with the Dart extension

### Print Debugging

```dart
print('Debug message');  // Appears in terminal
debugPrint('Debug message');  // Only in debug mode
```

## Common Issues & Solutions

### "flutter: command not found"

Add Flutter to PATH:

```bash
export PATH="$PATH:~/path/to/flutter/bin"
```

### Dependency Conflicts

Clear and reinstall dependencies:

```bash
flutter pub clean
rm pubspec.lock
flutter pub get
```

### Build Cache Issues

```bash
flutter clean
flutter pub get
flutter run
```

### Port Already in Use

If port 8080 (web) is in use:

```bash
flutter run -d web --web-port=8081
```

## Performance Tips

1. **Use const Constructors**: Reduces rebuilds
   ```dart
   const Text('Title')  // Better
   Text('Title')        // Rebuilds every time
   ```

2. **Lazy Load Images**: Use `Image.network` with caching
   ```dart
   Image.network(url, fit: BoxFit.cover)
   ```

3. **Profile Performance**:
   ```bash
   flutter run --profile  # Run in profile mode
   ```

4. **Monitor Frame Rate**: Use DevTools Performance tab to monitor 60 fps target

## Deployment

### Firebase Hosting

```bash
npm install -g firebase-tools
firebase login
firebase init hosting
flutter build web
firebase deploy
```

### Vercel

```bash
npm install -g vercel
vercel --prod
```

### Netlify

```bash
npm install -g netlify-cli
netlify deploy --prod --dir=build/web
```

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Flutter Web Guide](https://flutter.dev/docs/get-started/web)
- [Material Design](https://material.io/design)
- [Flutter Community](https://flutter.dev/community)

## Getting Help

1. Check existing issues: `flutter doctor`
2. Search [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
3. Ask in [Flutter Discord](https://discord.gg/flutter)
4. File issues on [GitHub](https://github.com/flutter/flutter/issues)

## Next Steps

1. **Explore the Code**: Start with `lib/main.dart`
2. **Modify Data**: Update `lib/data/*.json` with your content
3. **Customize Theme**: Edit `lib/theme/app_theme.dart`
4. **Add Features**: Create new widgets in `lib/widgets/`
5. **Deploy**: Follow deployment section above

Happy coding! 🚀
