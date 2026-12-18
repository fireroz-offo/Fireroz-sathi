# Android host project

This is the Android host project for the Flutter app (not a request to generate it manually). It contains Gradle configuration, wrapper bootstrap, the Android manifest/styles, and Kotlin `MainActivity`. From `frontend/`, run `flutter pub get` and then `flutter build apk --release` with Flutter and the Android SDK installed. Flutter tooling writes the machine-specific `local.properties` file locally; it is intentionally not committed.
