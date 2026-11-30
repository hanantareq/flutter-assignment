# Three Pages Flutter App

A simple Flutter assignment with three screens: Home, About, and Contact.

Repository: <https://github.com/hanantareq/flutter-assignment>

## Features

- Three screens, each showing its name: Home, About, and Contact.
- Named-route navigation: Home → About → Contact, with a button back to Home.
- A local image on the Home page.
- Icons, `Scaffold`, `AppBar`, and scrollable layouts that fit small screens.
- A custom Material 3 theme (optional bonus).

## Project structure

```text
lib/
  main.dart                 App entry point, theme, and routes
  screens/
    home_page.dart
    about_page.dart
    contact_page.dart
assets/images/              Home page illustration
test/widget_test.dart       Widget tests for content, navigation, and layout
android/ ios/ web/ windows/ linux/ macos/   Platform projects
```

## Requirements

- [Flutter](https://docs.flutter.dev/get-started/install) (stable channel). The
  project was checked with Flutter 3.47.7 and Dart 3.13.5.
- The tools for your target platform. Run `flutter doctor` to see what is
  missing:
  - Web: Google Chrome or Microsoft Edge.
  - Android: Android Studio with the Android SDK, plus an emulator or device.
  - Windows: Visual Studio with the "Desktop development with C++" workload.
  - iOS and macOS: a Mac with Xcode.
  - Linux: the packages listed in the Flutter Linux setup guide.

## Run the project

```bash
git clone https://github.com/hanantareq/flutter-assignment.git
cd flutter-assignment
flutter pub get
flutter run -d chrome
```

To run on another target, list the available devices and pick one:

```bash
flutter devices
flutter run -d <device-id>
```

## Check the project

```bash
flutter analyze
flutter test
```
