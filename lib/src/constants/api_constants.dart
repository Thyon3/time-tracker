/// API-related constants
class ApiConstants {
  // Base URLs
  static const String productionBaseUrl = 'https://api.timetracker.com';
  static const String stagingBaseUrl = 'https://staging-api.timetracker.com';
  static const String developmentBaseUrl = 'https://dev-api.timetracker.com';
  
  // Current environment (should be set based on build configuration)
  static const String currentBaseUrl = developmentBaseUrl;
  
  // API Endpoints
  static const String authEndpoint = '/auth';
  static const String usersEndpoint = '/users';
  static const String jobsEndpoint = '/jobs';
  static const String entriesEndpoint = '/entries';
  static const String reportsEndpoint = '/reports';
  static const String exportEndpoint = '/export';
  static const String importEndpoint = '/import';
  
  // Authentication endpoints
  static const String signInEndpoint = '$authEndpoint/signin';
  static const String signUpEndpoint = '$authEndpoint/signup';
  static const String signOutEndpoint = '$authEndpoint/signout';
  static const String refreshTokenEndpoint = '$authEndpoint/refresh';
  static const String resetPasswordEndpoint = '$authEndpoint/reset-password';
  static const String changePasswordEndpoint = '$authEndpoint/change-password';
  
  // User endpoints
  static const String getUserEndpoint = '$usersEndpoint/me';
  static const String updateUserEndpoint = '$usersEndpoint/me';
  static const String deleteUserEndpoint = '$usersEndpoint/me';
  
  // Job endpoints
  static const String getJobsEndpoint = jobsEndpoint;
  static const String createJobEndpoint = jobsEndpoint;
  static const String updateJobEndpoint = '$jobsEndpoint/{id}';
  static const String deleteJobEndpoint = '$jobsEndpoint/{id}';
  static const String getJobEndpoint = '$jobsEndpoint/{id}';
  
  // Entry endpoints
  static const String getEntriesEndpoint = entriesEndpoint;
  static const String createEntryEndpoint = entriesEndpoint;
  static const String updateEntryEndpoint = '$entriesEndpoint/{id}';
  static const String deleteEntryEndpoint = '$entriesEndpoint/{id}';
  static const String getEntryEndpoint = '$entriesEndpoint/{id}';
  static const String getEntriesByJobEndpoint = '$jobsEndpoint/{jobId}/entries';
  
  // Report endpoints
  static const String getDailyReportEndpoint = '$reportsEndpoint/daily';
  static const String getWeeklyReportEndpoint = '$reportsEndpoint/weekly';
  static const String getMonthlyReportEndpoint = '$reportsEndpoint/monthly';
  static const String getCustomReportEndpoint = '$reportsEndpoint/custom';
  
  // Export endpoints
  static const String exportJsonEndpoint = '$exportEndpoint/json';
  static const String exportCsvEndpoint = '$exportEndpoint/csv';
  static const String exportPdfEndpoint = '$exportEndpoint/pdf';
  
  // Import endpoints
  static const String importJsonEndpoint = '$importEndpoint/json';
  static const String importCsvEndpoint = '$importEndpoint/csv';
  
  // HTTP Headers
  static const String contentTypeHeader = 'Content-Type';
  static const String authorizationHeader = 'Authorization';
  static const String acceptHeader = 'Accept';
  static const String userAgentHeader = 'User-Agent';
  
  // Content Types
  static const String jsonContentType = 'application/json';
  static const String csvContentType = 'text/csv';
  static const String pdfContentType = 'application/pdf';
  static const String formDataContentType = 'multipart/form-data';
  
  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
  
  // Retry Configuration
  static const int maxRetries = 3;
  static const Duration initialRetryDelay = Duration(seconds: 1);
  static const double retryDelayMultiplier = 2.0;
  
  // Pagination
  static const String pageParam = 'page';
  static const String limitParam = 'limit';
  static const String sortByParam = 'sortBy';
  static const String sortOrderParam = 'sortOrder';
  static const String searchParam = 'search';
  static const String filterParam = 'filter';
  
  // Default pagination values
  static const int defaultPage = 1;
  static const int defaultLimit = 20;
  static const int maxLimit = 100;
  
  // Sort orders
  static const String ascendingOrder = 'asc';
  static const String descendingOrder = 'desc';
  
  // Common query parameters
  static const String fromDateParam = 'fromDate';
  static const String toDateParam = 'toDate';
  static const String jobIdParam = 'jobId';
  static const String userIdParam = 'userId';
  
  // Response codes
  static const int successCode = 200;
  static const int createdCode = 201;
  static const int noContentCode = 204;
  static const int badRequestCode = 400;
  static const int unauthorizedCode = 401;
  static const int forbiddenCode = 403;
  static const int notFoundCode = 404;
  static const int conflictCode = 409;
  static const int unprocessableEntityCode = 422;
  static const int tooManyRequestsCode = 429;
  static const int internalServerErrorCode = 500;
  static const int serviceUnavailableCode = 503;
  
  // Rate limiting
  static const int maxRequestsPerMinute = 60;
  static const int maxRequestsPerHour = 1000;
  static const int maxRequestsPerDay = 10000;
  
  // File upload
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedFileTypes = ['json', 'csv', 'pdf'];
  
  // API version
  static const String apiVersion = 'v1';
  static const String apiVersionHeader = 'API-Version';
  
  // Cache control
  static const String cacheControlHeader = 'Cache-Control';
  static const String noCacheValue = 'no-cache';
  static const String cacheValue = 'max-age=3600';
  
  // User agent
  static const String userAgent = 'TimeTracker/2.1.0 (Flutter)';
  
  // Private constructor to prevent instantiation
  ApiConstants._();
}
