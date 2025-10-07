import 'dart:async';
import 'dart:isolate';
import 'package:flutter/foundation.dart';
import 'package:time_tracker/src/utils/logger.dart';
import 'package:time_tracker/src/utils/error_utils.dart';

/// Service for managing reminders and notifications
class ReminderService {
  static final ReminderService _instance = ReminderService._internal();
  factory ReminderService() => _instance;
  ReminderService._internal();

  final Map<String, Timer> _activeTimers = {};
  final StreamController<ReminderEvent> _eventController = 
      StreamController<ReminderEvent>.broadcast();
  
  Stream<ReminderEvent> get events => _eventController.stream;

  /// Initialize reminder service
  Future<void> initialize() async {
    try {
      Logger.info('Initializing reminder service');
      
      // TODO: Initialize notification plugin
      // TODO: Load saved reminders from storage
      // TODO: Schedule pending reminders
      
      Logger.info('Reminder service initialized');
    } catch (e) {
      Logger.error('Failed to initialize reminder service', error: e);
      rethrow;
    }
  }

  /// Schedule a reminder
  Future<bool> scheduleReminder({
    required String id,
    required String title,
    required String description,
    required DateTime scheduledTime,
    bool isRecurring = false,
    RecurrenceType? recurrence,
    bool sound = true,
    bool vibration = true,
  }) async {
    try {
      Logger.info('Scheduling reminder: $title at $scheduledTime');
      
      // Cancel existing timer if any
      _cancelTimer(id);
      
      // Calculate initial delay
      final now = DateTime.now();
      final initialDelay = scheduledTime.isAfter(now) 
          ? scheduledTime.difference(now)
          : Duration.zero;
      
      if (initialDelay == Duration.zero) {
        // Trigger immediately if time is in the past
        _triggerReminder(id, title, description, sound: sound, vibration: vibration);
      } else {
        // Schedule timer
        final timer = Timer(initialDelay, () {
          _triggerReminder(id, title, description, sound: sound, vibration: vibration);
          
          // Handle recurring reminders
          if (isRecurring && recurrence != null) {
            _scheduleNextRecurrence(id, title, description, scheduledTime, recurrence, sound, vibration);
          }
        });
        
        _activeTimers[id] = timer;
      }
      
      // TODO: Save to persistent storage
      // TODO: Schedule system notification
      
      Logger.info('Reminder scheduled successfully: $id');
      return true;
    } catch (e) {
      Logger.error('Failed to schedule reminder', error: e);
      return false;
    }
  }

  /// Schedule daily reminder
  Future<bool> scheduleDailyReminder({
    required String id,
    required String title,
    required String description,
    required TimeOfDay time,
    required List<int> daysOfWeek,
    bool sound = true,
    bool vibration = true,
  }) async {
    try {
      Logger.info('Scheduling daily reminder: $title at ${time.format(DateTime.now())}');
      
      // Cancel existing timer
      _cancelTimer(id);
      
      // Schedule for each specified day
      for (final day in daysOfWeek) {
        final scheduledTime = _getNextOccurrence(time, day);
        final reminderId = '${id}_$day';
        
        await scheduleReminder(
          id: reminderId,
          title: title,
          description: description,
          scheduledTime: scheduledTime,
          sound: sound,
          vibration: vibration,
        );
      }
      
      return true;
    } catch (e) {
      Logger.error('Failed to schedule daily reminder', error: e);
      return false;
    }
  }

  /// Schedule hourly reminder
  Future<bool> scheduleHourlyReminder({
    required String id,
    required String title,
    required String description,
    required TimeOfDay startTime,
    required TimeOfDay endTime,
    bool sound = true,
    bool vibration = true,
  }) async {
    try {
      Logger.info('Scheduling hourly reminder: $title');
      
      // Cancel existing timer
      _cancelTimer(id);
      
      final now = DateTime.now();
      final startDateTime = DateTime(now.year, now.month, now.day, startTime.hour, startTime.minute);
      final endDateTime = DateTime(now.year, now.month, now.day, endTime.hour, endTime.minute);
      
      // Schedule recurring hourly timer
      final timer = Timer.periodic(const Duration(hours: 1), (timer) {
        final current = DateTime.now();
        
        // Check if within time range
        if (current.isAfter(startDateTime) && current.isBefore(endDateTime)) {
          _triggerReminder(id, title, description, sound: sound, vibration: vibration);
        }
        
        // Stop if past end time
        if (current.isAfter(endDateTime)) {
          _cancelTimer(id);
        }
      });
      
      _activeTimers[id] = timer;
      return true;
    } catch (e) {
      Logger.error('Failed to schedule hourly reminder', error: e);
      return false;
    }
  }

  /// Cancel a reminder
  Future<bool> cancelReminder(String id) async {
    try {
      Logger.info('Cancelling reminder: $id');
      
      _cancelTimer(id);
      
      // TODO: Cancel system notification
      // TODO: Remove from persistent storage
      
      Logger.info('Reminder cancelled: $id');
      return true;
    } catch (e) {
      Logger.error('Failed to cancel reminder', error: e);
      return false;
    }
  }

  /// Cancel all reminders
  Future<void> cancelAllReminders() async {
    try {
      Logger.info('Cancelling all reminders');
      
      for (final id in _activeTimers.keys.toList()) {
        await cancelReminder(id);
      }
      
      Logger.info('All reminders cancelled');
    } catch (e) {
      Logger.error('Failed to cancel all reminders', error: e);
    }
  }

  /// Get active reminders count
  int get activeRemindersCount => _activeTimers.length;

  /// Check if reminder is active
  bool isReminderActive(String id) => _activeTimers.containsKey(id);

  /// Get next scheduled time for a reminder
  DateTime? getNextScheduledTime(String id) {
    // TODO: Implement getting next scheduled time from storage
    return null;
  }

  /// Test reminder notification
  Future<void> testReminder({
    required String title,
    required String description,
    bool sound = true,
    bool vibration = true,
  }) async {
    try {
      Logger.info('Testing reminder: $title');
      
      await _triggerReminder(
        'test',
        title,
        description,
        sound: sound,
        vibration: vibration,
      );
      
      Logger.info('Test reminder triggered');
    } catch (e) {
      Logger.error('Failed to test reminder', error: e);
    }
  }

  /// Get reminder statistics
  ReminderStatistics getStatistics() {
    return ReminderStatistics(
      totalActiveReminders: _activeTimers.length,
      dailyReminders: _activeTimers.keys.where((id) => id.contains('daily')).length,
      hourlyReminders: _activeTimers.keys.where((id) => id.contains('hourly')).length,
      scheduledReminders: _activeTimers.keys.where((id) => id.contains('scheduled')).length,
    );
  }

  /// Cancel timer for reminder
  void _cancelTimer(String id) {
    final timer = _activeTimers.remove(id);
    timer?.cancel();
  }

  /// Trigger reminder
  Future<void> _triggerReminder(
    String id,
    String title,
    String description, {
    bool sound = true,
    bool vibration = true,
  }) async {
    Logger.info('Triggering reminder: $title');
    
    try {
      // TODO: Show system notification
      // TODO: Play sound if enabled
      // TODO: Vibrate if enabled
      
      // Emit event
      _eventController.add(ReminderEvent(
        id: id,
        title: title,
        description: description,
        triggeredAt: DateTime.now(),
        type: ReminderEventType.triggered,
      ));
      
      Logger.info('Reminder triggered successfully: $id');
    } catch (e) {
      Logger.error('Failed to trigger reminder', error: e);
      
      // Emit error event
      _eventController.add(ReminderEvent(
        id: id,
        title: title,
        description: description,
        triggeredAt: DateTime.now(),
        type: ReminderEventType.error,
        error: e.toString(),
      ));
    }
  }

  /// Schedule next occurrence for recurring reminders
  void _scheduleNextRecurrence(
    String id,
    String title,
    String description,
    DateTime lastTime,
    RecurrenceType recurrence,
    bool sound,
    bool vibration,
  ) {
    DateTime nextTime;
    
    switch (recurrence) {
      case RecurrenceType.daily:
        nextTime = lastTime.add(const Duration(days: 1));
        break;
      case RecurrenceType.weekly:
        nextTime = lastTime.add(const Duration(days: 7));
        break;
      case RecurrenceType.monthly:
        nextTime = DateTime(lastTime.year, lastTime.month + 1, lastTime.day);
        break;
      case RecurrenceType.yearly:
        nextTime = DateTime(lastTime.year + 1, lastTime.month, lastTime.day);
        break;
    }
    
    scheduleReminder(
      id: id,
      title: title,
      description: description,
      scheduledTime: nextTime,
      isRecurring: true,
      recurrence: recurrence,
      sound: sound,
      vibration: vibration,
    );
  }

  /// Get next occurrence of a time for a specific day
  DateTime _getNextOccurrence(TimeOfDay time, int dayOfWeek) {
    final now = DateTime.now();
    var nextDate = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    
    // Find the next occurrence of the specified day
    while (nextDate.weekday != dayOfWeek) {
      nextDate = nextDate.add(const Duration(days: 1));
    }
    
    // If the time has passed today, move to next week
    if (nextDate.isBefore(now)) {
      nextDate = nextDate.add(const Duration(days: 7));
    }
    
    return nextDate;
  }

  /// Dispose reminder service
  void dispose() {
    Logger.info('Disposing reminder service');
    
    cancelAllReminders();
    _eventController.close();
    
    Logger.info('Reminder service disposed');
  }
}

/// Reminder event data class
class ReminderEvent {
  const ReminderEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.triggeredAt,
    required this.type,
    this.error,
  });

  final String id;
  final String title;
  final String description;
  final DateTime triggeredAt;
  final ReminderEventType type;
  final String? error;
}

/// Reminder event type enum
enum ReminderEventType {
  triggered,
  cancelled,
  error,
}

/// Reminder statistics data class
class ReminderStatistics {
  const ReminderStatistics({
    required this.totalActiveReminders,
    required this.dailyReminders,
    required this.hourlyReminders,
    required this.scheduledReminders,
  });

  final int totalActiveReminders;
  final int dailyReminders;
  final int hourlyReminders;
  final int scheduledReminders;
}

/// Recurrence type enum
enum RecurrenceType {
  daily,
  weekly,
  monthly,
  yearly,
}
