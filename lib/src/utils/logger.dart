import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// Logging levels
enum LogLevel {
  debug,
  info,
  warning,
  error,
  fatal,
}

/// Utility class for logging
class Logger {
  static const String _defaultTag = 'TimeTracker';
  
  /// Log debug message
  static void debug(String message, {String? tag, Map<String, dynamic>? extra}) {
    _log(LogLevel.debug, message, tag: tag, extra: extra);
  }
  
  /// Log info message
  static void info(String message, {String? tag, Map<String, dynamic>? extra}) {
    _log(LogLevel.info, message, tag: tag, extra: extra);
  }
  
  /// Log warning message
  static void warning(String message, {String? tag, Map<String, dynamic>? extra}) {
    _log(LogLevel.warning, message, tag: tag, extra: extra);
  }
  
  /// Log error message
  static void error(String message, {String? tag, dynamic error, StackTrace? stackTrace, Map<String, dynamic>? extra}) {
    _log(LogLevel.error, message, tag: tag, error: error, stackTrace: stackTrace, extra: extra);
  }
  
  /// Log fatal message
  static void fatal(String message, {String? tag, dynamic error, StackTrace? stackTrace, Map<String, dynamic>? extra}) {
    _log(LogLevel.fatal, message, tag: tag, error: error, stackTrace: stackTrace, extra: extra);
  }
  
  /// Internal logging method
  static void _log(
    LogLevel level,
    String message, {
    String? tag,
    dynamic error,
    StackTrace? stackTrace,
    Map<String, dynamic>? extra,
  }) {
    if (!kDebugMode && level == LogLevel.debug) {
      return; // Skip debug logs in release mode
    }
    
    final logTag = tag ?? _defaultTag;
    final timestamp = DateTime.now().toIso8601String();
    final levelName = level.name.toUpperCase();
    
    final buffer = StringBuffer();
    buffer.writeln('[$timestamp] $levelName [$logTag]: $message');
    
    if (extra != null && extra.isNotEmpty) {
      buffer.writeln('Extra: $extra');
    }
    
    if (error != null) {
      buffer.writeln('Error: $error');
    }
    
    if (stackTrace != null) {
      buffer.writeln('Stack Trace:\n$stackTrace');
    }
    
    final logMessage = buffer.toString();
    
    // Use developer.log for proper logging
    developer.log(
      message,
      name: logTag,
      time: DateTime.now(),
      level: level.index * 100, // Map to appropriate log level
      error: error,
      stackTrace: stackTrace,
    );
    
    // Also print for easier debugging
    if (kDebugMode) {
      print(logMessage);
    }
  }
  
  /// Log method entry
  static void enter(String methodName, {Map<String, dynamic>? params}) {
    debug('Entering $methodName', tag: 'METHOD', extra: params);
  }
  
  /// Log method exit
  static void exit(String methodName, {dynamic result}) {
    debug('Exiting $methodName', tag: 'METHOD', extra: result != null ? {'result': result} : null);
  }
  
  /// Log performance metric
  static void performance(String operation, Duration duration, {Map<String, dynamic>? metadata}) {
    info('Performance: $operation took ${duration.inMilliseconds}ms', 
         tag: 'PERFORMANCE', 
         extra: {
           'operation': operation,
           'duration_ms': duration.inMilliseconds,
           ...?metadata,
         });
  }
  
  /// Log user action
  static void userAction(String action, {Map<String, dynamic>? context}) {
    info('User Action: $action', tag: 'USER_ACTION', extra: context);
  }
  
  /// Log network request
  static void networkRequest(String method, String url, {int? statusCode, Duration? duration}) {
    info('Network Request: $method $url', 
         tag: 'NETWORK', 
         extra: {
           'method': method,
           'url': url,
           'status_code': statusCode,
           'duration_ms': duration?.inMilliseconds,
         });
  }
  
  /// Log database operation
  static void databaseOperation(String operation, String collection, {Map<String, dynamic>? data}) {
    debug('DB Operation: $operation on $collection', tag: 'DATABASE', extra: data);
  }
  
  /// Log authentication event
  static void authEvent(String event, {String? userId, Map<String, dynamic>? context}) {
    info('Auth Event: $event', 
         tag: 'AUTH', 
         extra: {
           'event': event,
           'user_id': userId,
           ...?context,
         });
  }
  
  /// Create a performance logger
  static PerformanceLogger startPerformanceTimer(String operation) {
    return PerformanceLogger._(operation);
  }
}

/// Performance logger for measuring operation duration
class PerformanceLogger {
  PerformanceLogger._(this.operation) : _startTime = DateTime.now();
  
  final String operation;
  final DateTime _startTime;
  
  /// End the performance timer and log the result
  void end({Map<String, dynamic>? metadata}) {
    final duration = DateTime.now().difference(_startTime);
    Logger.performance(operation, duration, metadata: metadata);
  }
  
  /// Get elapsed time without logging
  Duration get elapsed => DateTime.now().difference(_startTime);
}
