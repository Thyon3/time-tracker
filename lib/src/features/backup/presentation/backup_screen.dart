import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


/// Backup screen for data backup and restore
class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isAutoBackupEnabled = true;
  String _backupFrequency = 'Daily';
  String _lastBackupDate = '2025-10-05 14:30:00';
  double _backupProgress = 0.0;
  bool _isBackingUp = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
        title: const Text('Backup & Restore'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Backup'),
            Tab(text: 'Restore'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBackupTab(),
          _buildRestoreTab(),
        ],
      ),
    );
  }

  Widget _buildBackupTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBackupStatus(),
          const SizedBox(height: 24),
          _buildAutoBackupSettings(),
          const SizedBox(height: 24),
          _buildManualBackup(),
          const SizedBox(height: 24),
          _buildBackupHistory(),
        ],
      ),
    );
  }

  Widget _buildRestoreTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRestoreOptions(),
          const SizedBox(height: 24),
          _buildCloudBackups(),
          const SizedBox(height: 24),
          _buildLocalRestore(),
        ],
      ),
    );
  }

  Widget _buildBackupStatus() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Backup Status',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  Icons.cloud_done,
                  color: Colors.green,
                  size: 32,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Last Backup',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        _lastBackupDate,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (_isBackingUp) ...[
              const SizedBox(height: 16),
              LinearProgressIndicator(value: _backupProgress),
              const SizedBox(height: 8),
              Text(
                'Backing up... ${(_backupProgress * 100).toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAutoBackupSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Auto Backup Settings',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Enable Auto Backup'),
              subtitle: const Text('Automatically backup your data'),
              value: _isAutoBackupEnabled,
              onChanged: (value) {
                setState(() {
                  _isAutoBackupEnabled = value;
                });
              },
            ),
            if (_isAutoBackupEnabled) ...[
              ListTile(
                title: const Text('Backup Frequency'),
                subtitle: Text(_backupFrequency),
                trailing: DropdownButton<String>(
                  value: _backupFrequency,
                  items: ['Daily', 'Weekly', 'Monthly'].map((frequency) {
                    return DropdownMenuItem(
                      value: frequency,
                      child: Text(frequency),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _backupFrequency = value!;
                    });
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildManualBackup() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manual Backup',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isBackingUp ? null : _startBackup,
                    icon: _isBackingUp
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.backup),
                    label: Text(_isBackingUp ? 'Backing Up...' : 'Backup Now'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _isBackingUp ? null : _scheduleBackup,
                    icon: const Icon(Icons.schedule),
                    label: const Text('Schedule'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Backup includes:\n• Jobs and entries\n• Settings and preferences\n• Reports and analytics',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackupHistory() {
    final backupHistory = [
      BackupEntry(
        id: '1',
        date: '2025-10-05 14:30:00',
        size: '2.4 MB',
        type: 'Auto',
        status: 'Completed',
      ),
      BackupEntry(
        id: '2',
        date: '2025-10-04 14:30:00',
        size: '2.3 MB',
        type: 'Auto',
        status: 'Completed',
      ),
      BackupEntry(
        id: '3',
        date: '2025-10-03 15:45:00',
        size: '2.5 MB',
        type: 'Manual',
        status: 'Completed',
      ),
    ];

    return Card(
      child: Column(
        children: [
          ListTile(
            title: Text(
              'Backup History',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            trailing: TextButton(
              onPressed: _clearBackupHistory,
              child: const Text('Clear'),
            ),
          ),
          const Divider(),
          ...backupHistory.map((backup) => _buildBackupEntry(backup)),
        ],
      ),
    );
  }

  Widget _buildBackupEntry(BackupEntry backup) {
    return ListTile(
      leading: Icon(
        backup.status == 'Completed' ? Icons.check_circle : Icons.error,
        color: backup.status == 'Completed' ? Colors.green : Colors.red,
      ),
      title: Text(backup.date),
      subtitle: Text('${backup.type} • ${backup.size}'),
      trailing: PopupMenuButton(
        itemBuilder: (context) => [
          const PopupMenuItem(
            value: 'download',
            child: ListTile(
              leading: Icon(Icons.download),
              title: Text('Download'),
            ),
          ),
          const PopupMenuItem(
            value: 'delete',
            child: ListTile(
              leading: Icon(Icons.delete),
              title: Text('Delete'),
            ),
          ),
        ],
        onSelected: (value) {
          _handleBackupAction(backup.id, value);
        },
      ),
    );
  }

  Widget _buildRestoreOptions() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Restore Options',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _restoreFromCloud,
              icon: const Icon(Icons.cloud_download),
              label: const Text('Restore from Cloud'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _restoreFromLocal,
              icon: const Icon(Icons.folder_open),
              label: const Text('Restore from Local File'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '⚠️ Warning: Restore will overwrite current data',
              style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCloudBackups() {
    final cloudBackups = [
      CloudBackup(
        id: '1',
        date: '2025-10-05 14:30:00',
        size: '2.4 MB',
        device: 'iPhone 14',
        location: 'iCloud',
      ),
      CloudBackup(
        id: '2',
        date: '2025-10-03 15:45:00',
        size: '2.5 MB',
        device: 'MacBook Pro',
        location: 'Google Drive',
      ),
    ];

    return Card(
      child: Column(
        children: [
          ListTile(
            title: Text(
              'Cloud Backups',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            trailing: TextButton(
              onPressed: _syncCloudBackups,
              child: const Text('Sync'),
            ),
          ),
          const Divider(),
          ...cloudBackups.map((backup) => _buildCloudBackupEntry(backup)),
        ],
      ),
    );
  }

  Widget _buildCloudBackupEntry(CloudBackup backup) {
    return ListTile(
      leading: const Icon(Icons.cloud),
      title: Text(backup.date),
      subtitle: Text('${backup.device} • ${backup.location} • ${backup.size}'),
      trailing: ElevatedButton(
        onPressed: () => _restoreFromCloudBackup(backup.id),
        child: const Text('Restore'),
      ),
    );
  }

  Widget _buildLocalRestore() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Local Restore',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Container(
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.file_upload, size: 32, color: Colors.grey),
                    Text('Drop backup file here or click to browse'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Supported formats: .tbackup, .json',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  void _startBackup() async {
    setState(() {
      _isBackingUp = true;
      _backupProgress = 0.0;
    });

    // Simulate backup progress
    for (int i = 0; i <= 100; i += 5) {
      await Future.delayed(const Duration(milliseconds: 50));
      setState(() {
        _backupProgress = i / 100.0;
      });
    }

    setState(() {
      _isBackingUp = false;
      _lastBackupDate = DateTime.now().toString().substring(0, 19);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Backup completed successfully')),
    );
  }

  void _scheduleBackup() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Schedule Backup'),
        content: const Text('Configure backup schedule'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Backup scheduled')),
              );
            },
            child: const Text('Schedule'),
          ),
        ],
      ),
    );
  }

  void _clearBackupHistory() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Backup History'),
        content: const Text('Are you sure you want to clear all backup history?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Backup history cleared')),
              );
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _handleBackupAction(String backupId, String action) {
    switch (action) {
      case 'download':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Downloading backup...')),
        );
        break;
      case 'delete':
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete Backup'),
            content: const Text('Are you sure you want to delete this backup?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Backup deleted')),
                  );
                },
                child: const Text('Delete'),
              ),
            ],
          ),
        );
        break;
    }
  }

  void _restoreFromCloud() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Restoring from cloud...')),
    );
  }

  void _restoreFromLocal() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Select backup file...')),
    );
  }

  void _syncCloudBackups() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Syncing cloud backups...')),
    );
  }

  void _restoreFromCloudBackup(String backupId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Restore Backup'),
        content: const Text('This will overwrite your current data. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Restoring backup...')),
              );
            },
            child: const Text('Restore'),
          ),
        ],
      ),
    );
  }
}

/// Backup entry data class
class BackupEntry {
  const BackupEntry({
    required this.id,
    required this.date,
    required this.size,
    required this.type,
    required this.status,
  });

  final String id;
  final String date;
  final String size;
  final String type;
  final String status;
}

/// Cloud backup data class
class CloudBackup {
  const CloudBackup({
    required this.id,
    required this.date,
    required this.size,
    required this.device,
    required this.location,
  });

  final String id;
  final String date;
  final String size;
  final String device;
  final String location;
}
