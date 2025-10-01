import 'package:flutter/material.dart';

/// Icon manager for centralized icon management
class IconManager {
  // App icons
  static const IconData timeTracking = Icons.access_time;
  static const IconData jobs = Icons.work;
  static const IconData entries = Icons.list;
  static const IconData account = Icons.person;
  static const IconData add = Icons.add;
  static const IconData edit = Icons.edit;
  static const IconData delete = Icons.delete;
  static const IconData save = Icons.save;
  static const IconData cancel = Icons.cancel;
  static const IconData logout = Icons.logout;
  static const IconData settings = Icons.settings;
  static const IconData home = Icons.home;
  static const IconData back = Icons.arrow_back;
  static const IconData next = Icons.arrow_forward;
  static const IconData search = Icons.search;
  static const IconData filter = Icons.filter_list;
  static const IconData sort = Icons.sort;
  static const IconData calendar = Icons.calendar_today;
  static const IconData clock = Icons.schedule;
  static const IconData money = Icons.attach_money;
  static const IconData chart = Icons.bar_chart;
  static const IconData report = Icons.assessment;
  static const IconData notification = Icons.notifications;
  static const IconData help = Icons.help;
  static const IconData info = Icons.info;
  static const IconData warning = Icons.warning;
  static const IconData error = Icons.error;
  static const IconData success = Icons.check_circle;
  static const IconData loading = Icons.hourglass_empty;
  
  // Get icon with custom size and color
  static Icon getIcon(
    IconData iconData, {
    double? size,
    Color? color,
  }) {
    return Icon(
      iconData,
      size: size ?? 24.0,
      color: color,
    );
  }
  
  // Get themed icon
  static Icon getThemedIcon(
    IconData iconData, {
    double? size,
    BuildContext? context,
  }) {
    Color? iconColor;
    if (context != null) {
      iconColor = Theme.of(context).iconTheme.color;
    }
    
    return Icon(
      iconData,
      size: size ?? 24.0,
      color: iconColor,
    );
  }
  
  // Icon data sets for specific features
  static Map<String, IconData> get jobIcons => {
        'create': add,
        'edit': edit,
        'delete': delete,
        'view': visibility,
      };
  
  static Map<String, IconData> get entryIcons => {
        'create': add,
        'edit': edit,
        'delete': delete,
        'view': visibility,
        'time': clock,
        'duration': schedule,
      };
  
  static Map<String, IconData> get navigationIcons => {
        'jobs': jobs,
        'entries': entries,
        'account': account,
        'home': home,
        'back': back,
      };
}

/// Icon constants for easy access
class AppIcons {
  static const IconData timeTracking = IconManager.timeTracking;
  static const IconData jobs = IconManager.jobs;
  static const IconData entries = IconManager.entries;
  static const IconData account = IconManager.account;
  static const IconData add = IconManager.add;
  static const IconData edit = IconManager.edit;
  static const IconData delete = IconManager.delete;
  static const IconData save = IconManager.save;
  static const IconData cancel = IconManager.cancel;
  static const IconData logout = IconManager.logout;
}
