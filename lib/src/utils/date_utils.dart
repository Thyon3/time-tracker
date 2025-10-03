import 'package:intl/intl.dart';

/// Utility class for date operations
class DateUtils {
  static const String _defaultDateFormat = 'yyyy-MM-dd';
  static const String _defaultTimeFormat = 'HH:mm:ss';
  static const String _defaultDateTimeFormat = 'yyyy-MM-dd HH:mm:ss';

  /// Format date to string
  static String formatDate(DateTime date, {String? format}) {
    return DateFormat(format ?? _defaultDateFormat).format(date);
  }

  /// Format time to string
  static String formatTime(DateTime time, {String? format}) {
    return DateFormat(format ?? _defaultTimeFormat).format(time);
  }

  /// Format date and time to string
  static String formatDateTime(DateTime dateTime, {String? format}) {
    return DateFormat(format ?? _defaultDateTimeFormat).format(dateTime);
  }

  /// Parse date from string
  static DateTime? parseDate(String dateString, {String? format}) {
    try {
      return DateFormat(format ?? _defaultDateFormat).parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Get start of day
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Get end of day
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }

  /// Get start of week
  static DateTime startOfWeek(DateTime date) {
    final daysToSubtract = date.weekday - DateTime.monday;
    return startOfDay(date.subtract(Duration(days: daysToSubtract)));
  }

  /// Get end of week
  static DateTime endOfWeek(DateTime date) {
    final daysToAdd = DateTime.sunday - date.weekday;
    return endOfDay(date.add(Duration(days: daysToAdd)));
  }

  /// Get start of month
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  /// Get end of month
  static DateTime endOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0, 23, 59, 59);
  }

  /// Check if two dates are the same day
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
           date1.month == date2.month &&
           date1.day == date2.day;
  }

  /// Get days between two dates
  static int daysBetween(DateTime from, DateTime to) {
    return (to.difference(from).inHours / 24).round();
  }

  /// Get human readable duration
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }

  /// Get relative time string
  static String getRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }
}
