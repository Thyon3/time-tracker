import 'package:flutter/foundation.dart';

/// Custom app exception
class AppException implements Exception {
  const AppException(this.message, {this.code, this.stackTrace});
  
  final String message;
  final String? code;
  final StackTrace? stackTrace;
  
  @override
  String toString() => 'AppException: $message';
}

/// Network exception
class NetworkException extends AppException {
  const NetworkException(String message, {String? code, StackTrace? stackTrace})
      : super(message, code: code, stackTrace: stackTrace);
}

/// Validation exception
class ValidationException extends AppException {
  const ValidationException(String message, {String? code, StackTrace? stackTrace})
      : super(message, code: code, stackTrace: stackTrace);
}

/// Authentication exception
class AuthException extends AppException {
  const AuthException(String message, {String? code, StackTrace? stackTrace})
      : super(message, code: code, stackTrace: stackTrace);
}

/// Utility class for error handling
class ErrorUtils {
  /// Log error with context
  static void logError(
    dynamic error,
    StackTrace? stackTrace, {
    String? context,
    Map<String, dynamic>? additionalInfo,
  }) {
    if (kDebugMode) {
      final buffer = StringBuffer();
      
      if (context != null) {
        buffer.writeln('Context: $context');
      }
      
      buffer.writeln('Error: $error');
      
      if (additionalInfo != null) {
        buffer.writeln('Additional Info: $additionalInfo');
      }
      
      if (stackTrace != null) {
        buffer.writeln('Stack Trace: $stackTrace');
      }
      
      debugPrint(buffer.toString());
    }
  }

  /// Get user-friendly error message
  static String getUserFriendlyMessage(dynamic error) {
    if (error is AppException) {
      return error.message;
    }
    
    if (error is NetworkException) {
      return 'Network error. Please check your connection and try again.';
    }
    
    if (error is ValidationException) {
      return 'Invalid input. Please check your data and try again.';
    }
    
    if (error is AuthException) {
      return 'Authentication error. Please sign in again.';
    }
    
    // Handle common error types
    final errorString = error.toString().toLowerCase();
    
    if (errorString.contains('network') || errorString.contains('connection')) {
      return 'Network error. Please check your internet connection.';
    }
    
    if (errorString.contains('timeout')) {
      return 'Request timed out. Please try again.';
    }
    
    if (errorString.contains('permission') || errorString.contains('unauthorized')) {
      return 'Permission denied. Please check your access rights.';
    }
    
    if (errorString.contains('not found')) {
      return 'The requested resource was not found.';
    }
    
    if (errorString.contains('validation')) {
      return 'Invalid data provided. Please check your input.';
    }
    
    // Default message
    return 'An unexpected error occurred. Please try again.';
  }

  /// Check if error is recoverable
  static bool isRecoverable(dynamic error) {
    if (error is AppException) {
      return !isCritical(error);
    }
    
    final errorString = error.toString().toLowerCase();
    
    // Recoverable errors
    if (errorString.contains('network') ||
        errorString.contains('timeout') ||
        errorString.contains('connection')) {
      return true;
    }
    
    return false;
  }

  /// Check if error is critical
  static bool isCritical(dynamic error) {
    if (error is AppException) {
      return error.code == 'CRITICAL_ERROR';
    }
    
    final errorString = error.toString().toLowerCase();
    
    // Critical errors
    if (errorString.contains('corrupt') ||
        errorString.contains('critical') ||
        errorString.contains('fatal')) {
      return true;
    }
    
    return false;
  }

  /// Create app exception with context
  static AppException createException(
    String message, {
    String? code,
    dynamic originalError,
    StackTrace? stackTrace,
  }) {
    if (originalError is NetworkException) {
      return NetworkException(message, code: code, stackTrace: stackTrace);
    }
    
    if (originalError is ValidationException) {
      return ValidationException(message, code: code, stackTrace: stackTrace);
    }
    
    if (originalError is AuthException) {
      return AuthException(message, code: code, stackTrace: stackTrace);
    }
    
    return AppException(message, code: code, stackTrace: stackTrace);
  }

  /// Wrap function with error handling
  static Future<T> safeExecute<T>(
    Future<T> Function() function, {
    String? context,
    T? defaultValue,
    Function(dynamic error, StackTrace? stackTrace)? onError,
  }) async {
    try {
      return await function();
    } catch (error, stackTrace) {
      logError(error, stackTrace, context: context);
      
      if (onError != null) {
        onError(error, stackTrace);
      }
      
      if (defaultValue != null) {
        return defaultValue;
      }
      
      rethrow;
    }
  }

  /// Retry function with exponential backoff
  static Future<T> retry<T>(
    Future<T> Function() function, {
    int maxAttempts = 3,
    Duration delay = const Duration(seconds: 1),
    bool shouldRetry(dynamic error)?,
  }) async {
    var attempts = 0;
    var lastError = dynamic;

    while (attempts < maxAttempts) {
      try {
        return await function();
      } catch (error) {
        attempts++;
        lastError = error;
        
        if (attempts >= maxAttempts) {
          break;
        }
        
        if (shouldRetry != null && !shouldRetry(error)) {
          break;
        }
        
        // Exponential backoff
        final waitTime = delay * math.pow(2, attempts - 1);
        await Future.delayed(waitTime);
      }
    }
    
    throw lastError;
  }
}

import 'dart:math' as math;
