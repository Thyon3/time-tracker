# Android Configuration

This directory contains the Android-specific configuration for the Time Tracker app.

## Firebase Configuration

To enable Firebase functionality:

1. Create a Firebase project at https://console.firebase.google.com
2. Download the `google-services.json` file from your Firebase project
3. Place `google-services.json` in the `android/app/` directory
4. The file is already configured in `.gitignore` to keep your credentials secure

## Build Configuration

The Android app is configured with:
- **Minimum SDK**: 24 (Android 7.0)
- **Target SDK**: 34 (Android 14)
- **Compile SDK**: Latest stable
- **Java Version**: 17
- **Kotlin Version**: 1.8.22
- **Gradle Version**: 8.7.2

## Key Features

- Firebase Authentication
- Cloud Firestore
- Firebase UI Auth
- Material Design 3
- Deep linking support

## Permissions

The app requests the following permissions:
- Internet access (for Firebase)
- Network access (for data synchronization)

## Build Commands

```bash
# Debug build
flutter build apk --debug

# Release build
flutter build apk --release

# Run on device
flutter run
```

## Troubleshooting

If you encounter build issues:

1. Clean the project: `flutter clean`
2. Get dependencies: `flutter pub get`
3. Update Gradle: `cd android && ./gradlew clean`
4. Rebuild: `flutter build apk`
