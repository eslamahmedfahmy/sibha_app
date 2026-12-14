# sibha_app

An electronic sibha (prayer beads) counter: a splash screen, then a large round counter you tap, with a reset
control and a running total.

| Splash | Counter |
| --- | --- |
| ![Splash](docs/screenshots/splash.png) | ![Counter](docs/screenshots/counter.png) |

The counter is local to the app; nothing is stored and no account is needed, so it runs with no key.

## Run it

```bash
flutter pub get
flutter run            # or: flutter run -d chrome
```

## Project layout

```
lib/main.dart                 app entry point and theme
lib/screens/splash_screen/    three-second splash, then the counter
lib/layout/                   the counter screen
lib/shared/components/        counter widget and shared UI pieces
lib/shared/constants/         colours and themes
test/                         widget test for the splash screen
web/                          web target, used for the screenshots above
```

## Verification

Checked on this branch:

| Check | Command | Result |
| --- | --- | --- |
| Static analysis | `flutter analyze` | No issues found (9 before) |
| Widget test | `flutter test` | 1 test passed |
| Web build | `flutter build web --release` | Built `build/web` |
| Screenshots | headless Chrome at 390x844 against that build | `docs/screenshots/splash.png`, `counter.png` |
| Android APK | `flutter build apk --debug` | Run by GitHub Actions on every push and pull request |

What the branch changed to get there:

- The Material import moved to `material_ui` in nine files, so the analyzer is clean.
- The default counter test tapped a counter this app does not have, so it could never pass. It is replaced by
  a widget test that opens the app on a phone-sized surface and checks the splash screen renders.
- A real bug fixed: the splash screen started a three-second `Timer` that nothing cancelled, so a pending
  callback could push a route on a dead context. It is now held in a field and cancelled in `dispose`.
- `font_awesome_flutter` 10.4.0 does not compile on this Dart SDK (`IconData` is final, so it cannot be
  extended), so it moved to 11.0.0. `flutter_screenutil` 5.7.0 failed the same way
  (`physicalGeometry` is gone from `FlutterView`) and moved to 5.9.3.
- `shared_preferences` moved from 2.1.0 to 2.5.x because `shared_preferences_android` 2.1.2 declares no Android
  namespace, which AGP 9 rejects, so the APK step failed with "Namespace not specified".
- `win32` is pinned to 5.15.0 in `dependency_overrides`: the 3.1.4 that `path_provider_windows` and
  `shared_preferences_windows` pull in uses `UnmodifiableUint8ListView`, which this Dart SDK removed, and the
  Android build compiles the Dart code, so it failed on a Windows-only package.
- Android was on the 2022 Gradle setup, which current Flutter refuses to build, so the APK step would have
  failed. Moved to Gradle 9.5.0 / AGP 9.3.1 / Kotlin 2.4.20 with the same applicationId and namespace.
- MIT LICENSE, the CI workflow and a `.gitignore` (the repo had none).

Not verified: the Android APK beyond what CI runs, and nothing was tested on a physical device.
