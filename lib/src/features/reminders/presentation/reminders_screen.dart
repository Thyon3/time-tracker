import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Reminders screen for managing time tracking reminders
class RemindersScreen extends ConsumerStatefulWidget {
  const RemindersScreen({super.key});

  @override
  ConsumerState<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends ConsumerState<RemindersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Scheduled'),
            Tab(text: 'Templates'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _createReminder,
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildActiveRemindersTab(),
          _buildScheduledRemindersTab(),
          _buildTemplatesTab(),
        ],
      ),
    );
  }

  Widget _buildActiveRemindersTab() {
    final activeReminders = [
      Reminder(
        id: '1',
        title: 'Start Work Timer',
        description: 'Don\'t forget to start your work timer',
        type: ReminderType.daily,
        time: const TimeOfDay(hour: 9, minute: 0),
        days: [1, 2, 3, 4, 5], // Monday to Friday
        isActive: true,
        sound: true,
        vibration: true,
      ),
      Reminder(
        id: '2',
        title: 'Take a Break',
        description: 'Time for a 15-minute break',
        type: ReminderType.hourly,
        time: const TimeOfDay(hour: 12, minute: 0),
        days: [1, 2, 3, 4, 5],
        isActive: true,
        sound: true,
        vibration: false,
      ),
      Reminder(
        id: '3',
        title: 'End of Day Review',
        description: 'Review your work and stop timer',
        type: ReminderType.daily,
        time: const TimeOfDay(hour: 17, minute: 30),
        days: [1, 2, 3, 4, 5],
        isActive: true,
        sound: false,
        vibration: true,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: activeReminders.map((reminder) => _buildReminderCard(reminder)).toList(),
      ),
    );
  }

  Widget _buildScheduledRemindersTab() {
    final scheduledReminders = [
      ScheduledReminder(
        id: '1',
        title: 'Weekly Report Reminder',
        description: 'Complete your weekly report',
        scheduledTime: DateTime.now().add(const Duration(days: 1, hours: 10)),
        isActive: true,
        isRecurring: true,
        recurrence: RecurrenceType.weekly,
      ),
      ScheduledReminder(
        id: '2',
        title: 'Monthly Goal Review',
        description: 'Review your monthly goals progress',
        scheduledTime: DateTime.now().add(const Duration(days: 7, hours: 14)),
        isActive: true,
        isRecurring: true,
        recurrence: RecurrenceType.monthly,
      ),
      ScheduledReminder(
        id: '3',
        title: 'Backup Data',
        description: 'Backup your time tracking data',
        scheduledTime: DateTime.now().add(const Duration(days: 30, hours: 16)),
        isActive: false,
        isRecurring: true,
        recurrence: RecurrenceType.monthly,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: scheduledReminders.map((reminder) => _buildScheduledReminderCard(reminder)).toList(),
      ),
    );
  }

  Widget _buildTemplatesTab() {
    final templates = [
      ReminderTemplate(
        id: '1',
        title: 'Work Day Start',
        description: 'Reminder to start work timer at the beginning of work day',
        type: ReminderType.daily,
        defaultTime: const TimeOfDay(hour: 9, minute: 0),
        defaultDays: [1, 2, 3, 4, 5],
        category: ReminderCategory.work,
      ),
      ReminderTemplate(
        id: '2',
        title: 'Break Reminder',
        description: 'Regular break reminder to maintain productivity',
        type: ReminderType.hourly,
        defaultTime: const TimeOfDay(hour: 12, minute: 0),
        defaultDays: [1, 2, 3, 4, 5],
        category: ReminderCategory.health,
      ),
      ReminderTemplate(
        id: '3',
        title: 'End of Day',
        description: 'Reminder to stop timer and review work',
        type: ReminderType.daily,
        defaultTime: const TimeOfDay(hour: 17, minute: 30),
        defaultDays: [1, 2, 3, 4, 5],
        category: ReminderCategory.work,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: templates.map((template) => _buildTemplateCard(template)).toList(),
      ),
    );
  }

  Widget _buildReminderCard(Reminder reminder) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reminder.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        reminder.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: reminder.isActive,
                  onChanged: (value) => _toggleReminder(reminder.id, value),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  '${reminder.time.format(context)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 16),
                Icon(Icons.repeat, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  _getReminderTypeText(reminder.type),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                if (reminder.sound) ...[
                  Icon(Icons.volume_up, size: 16, color: Colors.blue),
                  const SizedBox(width: 4),
                ],
                if (reminder.vibration) ...[
                  Icon(Icons.vibration, size: 16, color: Colors.green),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 4,
              children: _getDaysOfWeek().map((day) {
                final isSelected = reminder.days.contains(day['value']);
                return Chip(
                  label: Text(day['label']),
                  backgroundColor: isSelected ? Colors.blue[100] : Colors.grey[200],
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.blue[800] : Colors.grey[600],
                    fontSize: 12,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () => _editReminder(reminder),
                  icon: const Icon(Icons.edit, size: 16),
                  label: const Text('Edit'),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () => _deleteReminder(reminder),
                  icon: const Icon(Icons.delete, size: 16),
                  label: const Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduledReminderCard(ScheduledReminder reminder) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reminder.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        reminder.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: reminder.isActive,
                  onChanged: (value) => _toggleScheduledReminder(reminder.id, value),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.event, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  '${reminder.scheduledTime.day}/${reminder.scheduledTime.month}/${reminder.scheduledTime.year}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 16),
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  '${reminder.scheduledTime.hour.toString().padLeft(2, '0')}:${reminder.scheduledTime.minute.toString().padLeft(2, '0')}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                if (reminder.isRecurring) ...[
                  Icon(Icons.repeat, size: 16, color: Colors.blue),
                  const SizedBox(width: 4),
                  Text(
                    _getRecurrenceText(reminder.recurrence),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () => _editScheduledReminder(reminder),
                  icon: const Icon(Icons.edit, size: 16),
                  label: const Text('Edit'),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () => _deleteScheduledReminder(reminder),
                  icon: const Icon(Icons.delete, size: 16),
                  label: const Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTemplateCard(ReminderTemplate template) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        template.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        template.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                _buildCategoryIcon(template.category),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  template.defaultTime.format(context),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 16),
                Icon(Icons.repeat, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  _getReminderTypeText(template.type),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _useTemplate(template),
                icon: const Icon(Icons.add),
                label: const Text('Use Template'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryIcon(ReminderCategory category) {
    IconData icon;
    Color color;

    switch (category) {
      case ReminderCategory.work:
        icon = Icons.work;
        color = Colors.blue;
        break;
      case ReminderCategory.health:
        icon = Icons.favorite;
        color = Colors.red;
        break;
      case ReminderCategory.personal:
        icon = Icons.person;
        color = Colors.purple;
        break;
      case ReminderCategory.productivity:
        icon = Icons.trending_up;
        color = Colors.green;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  String _getReminderTypeText(ReminderType type) {
    switch (type) {
      case ReminderType.daily:
        return 'Daily';
      case ReminderType.hourly:
        return 'Hourly';
      case ReminderType.weekly:
        return 'Weekly';
      case ReminderType.monthly:
        return 'Monthly';
      case ReminderType.custom:
        return 'Custom';
    }
  }

  String _getRecurrenceText(RecurrenceType recurrence) {
    switch (recurrence) {
      case RecurrenceType.daily:
        return 'Daily';
      case RecurrenceType.weekly:
        return 'Weekly';
      case RecurrenceType.monthly:
        return 'Monthly';
      case RecurrenceType.yearly:
        return 'Yearly';
    }
  }

  List<Map<String, dynamic>> _getDaysOfWeek() {
    return [
      {'label': 'Mon', 'value': 1},
      {'label': 'Tue', 'value': 2},
      {'label': 'Wed', 'value': 3},
      {'label': 'Thu', 'value': 4},
      {'label': 'Fri', 'value': 5},
      {'label': 'Sat', 'value': 6},
      {'label': 'Sun', 'value': 7},
    ];
  }

  void _createReminder() {
    Navigator.of(context).pushNamed('/reminder/create');
  }

  void _toggleReminder(String reminderId, bool value) {
    // TODO: Implement toggle reminder
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Reminder ${value ? 'enabled' : 'disabled'}')),
    );
  }

  void _toggleScheduledReminder(String reminderId, bool value) {
    // TODO: Implement toggle scheduled reminder
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Scheduled reminder ${value ? 'enabled' : 'disabled'}')),
    );
  }

  void _editReminder(Reminder reminder) {
    Navigator.of(context).pushNamed('/reminder/edit', arguments: reminder.id);
  }

  void _editScheduledReminder(ScheduledReminder reminder) {
    Navigator.of(context).pushNamed('/reminder/scheduled/edit', arguments: reminder.id);
  }

  void _deleteReminder(Reminder reminder) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Reminder'),
        content: Text('Are you sure you want to delete "${reminder.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Reminder deleted')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _deleteScheduledReminder(ScheduledReminder reminder) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Scheduled Reminder'),
        content: Text('Are you sure you want to delete "${reminder.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Scheduled reminder deleted')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _useTemplate(ReminderTemplate template) {
    Navigator.of(context).pushNamed('/reminder/create', arguments: template);
  }
}

/// Reminder data class
class Reminder {
  const Reminder({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.time,
    required this.days,
    required this.isActive,
    required this.sound,
    required this.vibration,
  });

  final String id;
  final String title;
  final String description;
  final ReminderType type;
  final TimeOfDay time;
  final List<int> days;
  final bool isActive;
  final bool sound;
  final bool vibration;
}

/// Scheduled reminder data class
class ScheduledReminder {
  const ScheduledReminder({
    required this.id,
    required this.title,
    required this.description,
    required this.scheduledTime,
    required this.isActive,
    required this.isRecurring,
    required this.recurrence,
  });

  final String id;
  final String title;
  final String description;
  final DateTime scheduledTime;
  final bool isActive;
  final bool isRecurring;
  final RecurrenceType recurrence;
}

/// Reminder template data class
class ReminderTemplate {
  const ReminderTemplate({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.defaultTime,
    required this.defaultDays,
    required this.category,
  });

  final String id;
  final String title;
  final String description;
  final ReminderType type;
  final TimeOfDay defaultTime;
  final List<int> defaultDays;
  final ReminderCategory category;
}

/// Reminder type enum
enum ReminderType {
  daily,
  hourly,
  weekly,
  monthly,
  custom,
}

/// Reminder category enum
enum ReminderCategory {
  work,
  health,
  personal,
  productivity,
}

/// Recurrence type enum
enum RecurrenceType {
  daily,
  weekly,
  monthly,
  yearly,
}
