# Time Tracker

A comprehensive time tracking application built with Flutter and Firebase for managing work hours and job billing.

## Features

- **Time Tracking**: Track work hours with start and end times
- **Job Management**: Create, edit, and delete jobs with hourly rates
- **Entry Management**: Add time entries to jobs with comments
- **Authentication**: Secure email/password authentication
- **Real-time Sync**: Data synchronization across devices
- **Reports**: Daily breakdown of hours worked and earnings
- **Multi-platform**: Works on Android, iOS, and Web

## Screenshots

![Time Tracker App](/.github/images/time-tracker-screenshots.png)

## Technologies

### Core Framework
- **Flutter**: Cross-platform UI framework
- **Dart**: Programming language

### State Management
- **Riverpod**: Reactive state management
- **Riverpod Generator**: Code generation for state management

### Backend & Database
- **Firebase Authentication**: User authentication
- **Cloud Firestore**: Real-time NoSQL database
- **Firebase UI Auth**: Pre-built authentication UI

### Navigation & Routing
- **GoRouter**: Declarative navigation
- **Deep Linking**: Custom URL scheme support

### UI & Utilities
- **Material Design 3**: Modern UI components
- **Firebase UI Firestore**: Paginated list views
- **RxDart**: Reactive programming extensions
- **Intl**: Internationalization and formatting
- **Equatable**: Value equality
- **Mocktail**: Testing framework

## Getting Started

### Prerequisites

- Flutter SDK 3.6.0 or higher
- Dart SDK compatible with Flutter version
- Firebase project (optional for local development)

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd time_tracker
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

### Firebase Setup

1. Create a Firebase project at https://console.firebase.google.com
2. Enable Authentication and Firestore
3. Configure Firebase for your platforms:

#### Using FlutterFire CLI (Recommended)
```bash
flutterfire configure
```

#### Manual Setup
- **Android**: Add `google-services.json` to `android/app/`
- **iOS**: Add `GoogleService-Info.plist` to `ios/Runner/`
- **Web**: Add Firebase config to your web app

## Project Structure

```
lib/
├── src/
│   ├── app.dart                 # Main app widget
│   ├── constants/              # App constants
│   ├── features/               # Feature modules
│   │   ├── authentication/     # Auth screens & logic
│   │   ├── entries/           # Time entries
│   │   └── jobs/              # Job management
│   ├── routing/               # Navigation configuration
│   ├── theme/                 # App theming
│   └── utils/                 # Utility functions
└── main.dart                 # App entry point
```

## Build & Deploy

### Web
```bash
flutter build web --web-renderer canvaskit
```

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Key Features Explained

### Job Management
- Create jobs with custom names and hourly rates
- Edit existing job details
- Delete jobs (only if no entries exist)
- View all jobs in a organized list

### Time Entry Tracking
- Start and stop timers for precise time tracking
- Add manual time entries
- Include comments for each entry
- Edit and delete existing entries

### Reporting
- Daily breakdown of work hours
- Calculate earnings based on job rates
- View totals across all jobs
- Export functionality (future feature)

### Authentication
- Email and password sign-up/in
- Secure session management
- Password reset functionality
- Anonymous sign-in option

## Architecture

This app follows a feature-first architecture with clean architecture principles:

- **Presentation Layer**: UI components and screens
- **Application Layer**: Business logic and use cases
- **Domain Layer**: Core business entities and rules
- **Data Layer**: Repositories and data sources

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE.md](LICENSE.md) file for details.

## Support

For support and questions:
- Create an issue in the GitHub repository
- Check the documentation
- Review existing issues and discussions

---

Built with ❤️ using Flutter and Firebase
