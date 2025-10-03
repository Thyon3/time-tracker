# iOS Configuration

This directory contains the iOS-specific configuration for the Time Tracker app.

## Firebase Configuration

To enable Firebase functionality:

1. Create a Firebase project at https://console.firebase.google.com
2. Add an iOS app to your Firebase project
3. Download the `GoogleService-Info.plist` file from your Firebase project
4. Place `GoogleService-Info.plist` in the `ios/Runner/` directory
5. The file is already configured in `.gitignore` to keep your credentials secure

## Bundle Identifier

The app uses the bundle identifier: `com.example.time_tracker`

## Build Configuration

The iOS app is configured with:
- **Minimum iOS Version**: iOS 11.0
- **Target iOS Version**: Latest stable
- **Swift Version**: 5.0
- **Xcode Version**: Latest stable

## Key Features

- Firebase Authentication
- Cloud Firestore
- Firebase UI Auth
- Material Design 3
- Deep linking support
- Background fetch
- Push notifications

## Permissions

The app requests the following permissions:
- Internet access (for Firebase)
- Background fetch (for data synchronization)
- Push notifications (for updates)

## Deep Linking

The app supports deep linking with the URL scheme: `timetracker://`

Example deep links:
- `timetracker://jobs` - Opens jobs screen
- `timetracker://entries` - Opens entries screen
- `timetracker://job?id=123` - Opens specific job
- `timetracker://entry?jobId=123&entryId=456` - Opens specific entry

## Build Commands

```bash
# Debug build
flutter build ios --debug

# Release build
flutter build ios --release

# Run on device
flutter run -d ios

# Run on simulator
flutter run -d "iPhone 15 Pro"
```

## App Store Configuration

When preparing for App Store submission:

1. Update bundle identifier to your own
2. Add app icons and launch screens
3. Configure app signing certificates
4. Add privacy policy URL
5. Add support URL
6. Review App Store guidelines

## Troubleshooting

If you encounter build issues:

1. Clean the project: `flutter clean`
2. Get dependencies: `flutter pub get`
3. Clean iOS build: `cd ios && xcodebuild clean`
4. Rebuild: `flutter build ios`
5. Update pods: `cd ios && pod install`

## Configuration Files

- `Info.plist` - App configuration and permissions
- `GoogleService-Info.plist` - Firebase configuration (add manually)
- `Runner.xcodeproj` - Xcode project file
- `Podfile` - CocoaPods dependencies
