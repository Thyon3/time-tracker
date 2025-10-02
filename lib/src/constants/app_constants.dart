/// Application-wide constants
class AppConstants {
  // App Information
  static const String appName = 'Time Tracker';
  static const String appVersion = '2.1.0';
  static const String appDescription = 'A comprehensive time tracking application';
  
  // API and Firebase
  static const String defaultFirebaseProject = 'time-tracker-demo';
  static const int apiTimeoutSeconds = 30;
  static const int maxRetryAttempts = 3;
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxJobNameLength = 50;
  static const int maxCommentLength = 500;
  static const double maxHourlyRate = 9999.0;
  static const double minHourlyRate = 0.0;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Time and Date
  static const int maxWorkHoursPerDay = 24;
  static const int maxWorkDaysPerWeek = 7;
  static const Duration defaultSessionTimeout = Duration(hours: 2);
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 8.0;
  static const double largeBorderRadius = 16.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Storage Keys
  static const String userPreferencesKey = 'user_preferences';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';
  static const String firstLaunchKey = 'first_launch';
  
  // Error Messages
  static const String genericErrorMessage = 'An error occurred. Please try again.';
  static const String networkErrorMessage = 'No internet connection. Please check your network.';
  static const String authErrorMessage = 'Authentication failed. Please try again.';
  static const String validationErrorMessage = 'Please check your input and try again.';
  
  // Success Messages
  static const String saveSuccessMessage = 'Saved successfully';
  static const String deleteSuccessMessage = 'Deleted successfully';
  static const String updateSuccessMessage = 'Updated successfully';
  static const String createSuccessMessage = 'Created successfully';
  
  // Navigation Routes
  static const String splashRoute = '/splash';
  static const String onboardingRoute = '/onboarding';
  static const String signInRoute = '/sign-in';
  static const String signUpRoute = '/sign-up';
  static const String dashboardRoute = '/dashboard';
  static const String jobsRoute = '/jobs';
  static const String entriesRoute = '/entries';
  static const String accountRoute = '/account';
  static const String settingsRoute = '/settings';
  
  // Deep Linking
  static const String deepLinkScheme = 'timetracker';
  static const String deepLinkHost = 'app';
  
  // Currency
  static const String defaultCurrency = 'USD';
  static const List<String> supportedCurrencies = [
    'USD', 'EUR', 'GBP', 'JPY', 'CAD', 'AUD', 'CHF', 'CNY', 'INR', 'BRL'
  ];
  
  // File Formats
  static const String jsonFormat = 'json';
  static const String csvFormat = 'csv';
  static const List<String> supportedExportFormats = [jsonFormat, csvFormat];
  
  // Regular Expressions
  static const String emailRegex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String phoneRegex = r'^\+?[\d\s\-\(\)]+$';
  static const String nameRegex = r'^[a-zA-Z\s]+$';
  
  // Feature Flags
  static const bool enableAnalytics = true;
  static const bool enableNotifications = true;
  static const bool enableDarkMode = true;
  static const bool enableExport = true;
  static const bool enableSearch = true;
  
  // Limits
  static const int maxFileUploadSize = 10 * 1024 * 1024; // 10MB
  static const int maxConcurrentOperations = 5;
  static const int maxCachedItems = 1000;
  
  // Development
  static const bool isDebugMode = true; // This should be set based on build configuration
  static const String apiBaseUrl = 'https://api.timetracker.example.com';
  
  // Private constructor to prevent instantiation
  AppConstants._();
}
