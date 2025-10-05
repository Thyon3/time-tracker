import 'dart:async';
import 'package:flutter/foundation.dart';

/// Service for managing app notifications
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final StreamController<NotificationMessage> _notificationController = 
      StreamController<NotificationMessage>.broadcast();
  
  Stream<NotificationMessage> get notifications => _notificationController.stream;

  /// Show a notification message
  void showNotification({
    required String title,
    required String body,
    NotificationType type = NotificationType.info,
    Duration? duration,
  }) {
    final notification = NotificationMessage(
      title: title,
      body: body,
      type: type,
      timestamp: DateTime.now(),
    );

    _notificationController.add(notification);

    if (duration != null) {
      Timer(duration, () {
        _notificationController.add(
          NotificationMessage(
            title: '',
            body: '',
            type: NotificationType.clear,
            timestamp: DateTime.now(),
          ),
        );
      });
    }

    if (kDebugMode) {
      print('Notification: $title - $body');
    }
  }

  /// Show success notification
  void showSuccess(String message, {Duration? duration}) {
    showNotification(
      title: 'Success',
      body: message,
      type: NotificationType.success,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  /// Show error notification
  void showError(String message, {Duration? duration}) {
    showNotification(
      title: 'Error',
      body: message,
      type: NotificationType.error,
      duration: duration ?? const Duration(seconds: 5),
    );
  }

  /// Show warning notification
  void showWarning(String message, {Duration? duration}) {
    showNotification(
      title: 'Warning',
      body: message,
      type: NotificationType.warning,
      duration: duration ?? const Duration(seconds: 4),
    );
  }

  /// Show info notification
  void showInfo(String message, {Duration? duration}) {
    showNotification(
      title: 'Info',
      body: message,
      type: NotificationType.info,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  /// Clear all notifications
  void clearNotifications() {
    _notificationController.add(
      const NotificationMessage(
        title: '',
        body: '',
        type: NotificationType.clear,
        timestamp: null,
      ),
    );
  }

  /// Dispose the service
  void dispose() {
    _notificationController.close();
  }
}

/// Notification message data class
class NotificationMessage {
  const NotificationMessage({
    required this.title,
    required this.body,
    required this.type,
    required this.timestamp,
  });

  final String title;
  final String body;
  final NotificationType type;
  final DateTime? timestamp;

  bool get isClear => type == NotificationType.clear;
}

/// Notification types enum
enum NotificationType {
  success,
  error,
  warning,
  info,
  clear,
}
