# Admin Math App

A complete offline Flutter application for Android, iOS, Web, Linux, macOS, and Windows. It uses a single Flutter codebase, Material Design 3, static admin credentials, and `SharedPreferences` for local login session persistence.

## Flutter SDK

Generated and verified with:

- Flutter `3.44.4` stable
- Dart `3.12.2`

## Login

Static credentials:

```text
Username: admin
Password: password
```

The login session is saved locally with `SharedPreferences`. When a saved session exists, the app opens directly on the Home screen.

## Project Structure

```text
lib/
 ├── main.dart
 ├── app.dart
 ├── models/
 │   └── math_question.dart
 ├── screens/
 │   ├── auth_gate.dart
 │   ├── home_screen.dart
 │   └── login_screen.dart
 ├── services/
 │   ├── auth_service.dart
 │   ├── question_generator.dart
 │   └── session_service.dart
 ├── theme/
 │   └── app_theme.dart
 ├── utils/
 │   └── breakpoints.dart
 └── widgets/
     ├── app_card.dart
     └── responsive_page.dart
```

## Installation

Install Flutter stable from the official Flutter documentation, then confirm your setup:

```bash
flutter doctor
flutter --version
```

From the project root:

```bash
flutter pub get
```

## Running Locally

Run on the default connected device:

```bash
flutter run
```

Run on a specific device:

```bash
flutter devices
flutter run -d <device-id>
```

## Android

Build a debug or release APK:

```bash
flutter build apk
```

Build an Android App Bundle for Play Store distribution:

```bash
flutter build appbundle
```

Generated artifacts are written under:

```text
build/app/outputs/
```

## iOS

Build the iOS project:

```bash
flutter build ios
```

For App Store distribution, open the iOS project in Xcode, configure signing and provisioning, then archive:

```bash
open ios/Runner.xcworkspace
```

## Web

Run in Chrome:

```bash
flutter run -d chrome
```

Build the deployable web output:

```bash
flutter build web
```

The generated folder is:

```text
build/web
```

Deploy `build/web` to any static host, including GitHub Pages, Netlify, Vercel, Firebase Hosting, Cloudflare Pages, or a standard web server.

## Desktop

Desktop platform folders are included:

- `linux/`
- `macos/`
- `windows/`

Run or build with the matching Flutter desktop target after enabling platform support on your development machine.

## Quality Checks

Run static analysis:

```bash
flutter analyze
```

Run tests:

```bash
flutter test
```

## Offline Behavior

The app has no backend, database, Firebase integration, REST API, or external authentication. All login and quiz behavior works offline.
