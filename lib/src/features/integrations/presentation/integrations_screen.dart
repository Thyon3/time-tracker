import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Integrations screen for third-party service connections
class IntegrationsScreen extends ConsumerStatefulWidget {
  const IntegrationsScreen({super.key});

  @override
  ConsumerState<IntegrationsScreen> createState() => _IntegrationsScreenState();
}

class _IntegrationsScreenState extends ConsumerState<IntegrationsScreen>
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
        title: const Text('Integrations'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Connected'),
            Tab(text: 'Available'),
            Tab(text: 'Settings'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildConnectedTab(),
          _buildAvailableTab(),
          _buildSettingsTab(),
        ],
      ),
    );
  }

  Widget _buildConnectedTab() {
    final connectedIntegrations = [
      Integration(
        id: '1',
        name: 'Google Calendar',
        description: 'Sync your work schedule with Google Calendar',
        category: IntegrationCategory.calendar,
        status: IntegrationStatus.connected,
        lastSync: DateTime.now().subtract(const Duration(hours: 2)),
        icon: 'assets/icons/google_calendar.png',
        features: ['Event sync', 'Time blocking', 'Meeting scheduling'],
      ),
      Integration(
        id: '2',
        name: 'Slack',
        description: 'Share work status and updates with your team',
        category: IntegrationCategory.communication,
        status: IntegrationStatus.connected,
        lastSync: DateTime.now().subtract(const Duration(minutes: 30)),
        icon: 'assets/icons/slack.png',
        features: ['Status updates', 'Work summaries', 'Team notifications'],
      ),
      Integration(
        id: '3',
        name: 'QuickBooks',
        description: 'Export time entries for invoicing',
        category: IntegrationCategory.accounting,
        status: IntegrationStatus.connected,
        lastSync: DateTime.now().subtract(const Duration(days: 1)),
        icon: 'assets/icons/quickbooks.png',
        features: ['Time entry export', 'Invoice generation', 'Expense tracking'],
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildSyncStatusCard(),
          const SizedBox(height: 24),
          ...connectedIntegrations.map((integration) => _buildIntegrationCard(integration)),
        ],
      ),
    );
  }

  Widget _buildAvailableTab() {
    final availableIntegrations = [
      Integration(
        id: '4',
        name: 'Trello',
        description: 'Connect time tracking with Trello tasks',
        category: IntegrationCategory.projectManagement,
        status: IntegrationStatus.available,
        icon: 'assets/icons/trello.png',
        features: ['Task time tracking', 'Project insights', 'Time reports'],
      ),
      Integration(
        id: '5',
        name: 'GitHub',
        description: 'Track time on coding projects',
        category: IntegrationCategory.development,
        status: IntegrationStatus.available,
        icon: 'assets/icons/github.png',
        features: ['Commit time tracking', 'Project analytics', 'Pull request time'],
      ),
      Integration(
        id: '6',
        name: 'Zoom',
        description: 'Track meeting time automatically',
        category: IntegrationCategory.communication,
        status: IntegrationStatus.available,
        icon: 'assets/icons/zoom.png',
        features: ['Meeting detection', 'Automatic time logging', 'Meeting reports'],
      ),
      Integration(
        id: '7',
        name: 'Notion',
        description: 'Sync with Notion databases and pages',
        category: IntegrationCategory.productivity,
        status: IntegrationStatus.available,
        icon: 'assets/icons/notion.png',
        features: ['Database sync', 'Page tracking', 'Content creation time'],
      ),
      Integration(
        id: '8',
        name: 'HubSpot',
        description: 'Track client work and CRM activities',
        category: IntegrationCategory.crm,
        status: IntegrationStatus.available,
        icon: 'assets/icons/hubspot.png',
        features: ['Client time tracking', 'Deal tracking', 'Activity logging'],
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: availableIntegrations.map((integration) => _buildIntegrationCard(integration)).toList(),
      ),
    );
  }

  Widget _buildSettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAutoSyncSettings(),
          const SizedBox(height: 24),
          _buildDataPrivacySettings(),
          const SizedBox(height: 24),
          _buildNotificationSettings(),
          const SizedBox(height: 24),
          _buildTroubleshootingCard(),
        ],
      ),
    );
  }

  Widget _buildSyncStatusCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sync Status',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.sync, color: Colors.green, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'All integrations synced',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Last sync: 2 minutes ago',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: _syncAllIntegrations,
                  child: const Text('Sync Now'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntegrationCard(Integration integration) {
    final isConnected = integration.status == IntegrationStatus.connected;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.extension,
                    color: Colors.grey[600],
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        integration.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        integration.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                _buildStatusBadge(integration.status),
              ],
            ),
            const SizedBox(height: 16),
            if (integration.features.isNotEmpty) ...[
              Text(
                'Features:',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: integration.features.map((feature) {
                  return Chip(
                    label: Text(
                      feature,
                      style: const TextStyle(fontSize: 12),
                    ),
                    backgroundColor: Colors.blue[50],
                    labelStyle: TextStyle(color: Colors.blue[800]),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
            ],
            if (isConnected) ...[
              Row(
                children: [
                  Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Last sync: ${_formatLastSync(integration.lastSync)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => _syncIntegration(integration.id),
                    child: const Text('Sync'),
                  ),
                  TextButton(
                    onPressed: () => _configureIntegration(integration.id),
                    child: const Text('Configure'),
                  ),
                  TextButton(
                    onPressed: () => _disconnectIntegration(integration.id),
                    child: const Text('Disconnect'),
                  ),
                ],
              ),
            ] else ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _connectIntegration(integration.id),
                  icon: const Icon(Icons.link),
                  label: const Text('Connect'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(IntegrationStatus status) {
    Color color;
    String text;
    IconData icon;

    switch (status) {
      case IntegrationStatus.connected:
        color = Colors.green;
        text = 'Connected';
        icon = Icons.check_circle;
        break;
      case IntegrationStatus.connecting:
        color = Colors.orange;
        text = 'Connecting';
        icon = Icons.sync;
        break;
      case IntegrationStatus.error:
        color = Colors.red;
        text = 'Error';
        icon = Icons.error;
        break;
      case IntegrationStatus.available:
        color = Colors.grey;
        text = 'Available';
        icon = Icons.add_circle;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutoSyncSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Auto Sync Settings',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Enable Auto Sync'),
              subtitle: const Text('Automatically sync data with connected services'),
              value: true,
              onChanged: (value) {
                // TODO: Implement auto sync toggle
              },
            ),
            ListTile(
              title: const Text('Sync Frequency'),
              subtitle: const Text('How often to sync data'),
              trailing: const DropdownButton<String>(
                value: 'Hourly',
                items: [
                  DropdownMenuItem(value: 'Every 15 minutes', child: Text('Every 15 minutes')),
                  DropdownMenuItem(value: 'Hourly', child: Text('Hourly')),
                  DropdownMenuItem(value: 'Daily', child: Text('Daily')),
                ],
                onChanged: null,
              ),
            ),
            SwitchListTile(
              title: const Text('Sync on WiFi Only'),
              subtitle: const Text('Only sync when connected to WiFi'),
              value: false,
              onChanged: (value) {
                // TODO: Implement WiFi only toggle
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataPrivacySettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Data Privacy',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Share Analytics'),
              subtitle: const Text('Share anonymous usage data to improve services'),
              value: false,
              onChanged: (value) {
                // TODO: Implement analytics sharing toggle
              },
            ),
            SwitchListTile(
              title: const Text('Enable Data Encryption'),
              subtitle: const Text('Encrypt data shared with third-party services'),
              value: true,
              onChanged: (value) {
                // TODO: Implement encryption toggle
              },
            ),
            ListTile(
              title: const Text('Data Retention'),
              subtitle: const Text('How long to keep shared data'),
              trailing: const DropdownButton<String>(
                value: '30 days',
                items: [
                  DropdownMenuItem(value: '7 days', child: Text('7 days')),
                  DropdownMenuItem(value: '30 days', child: Text('30 days')),
                  DropdownMenuItem(value: '90 days', child: Text('90 days')),
                ],
                onChanged: null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notifications',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Sync Notifications'),
              subtitle: const Text('Get notified when integrations sync'),
              value: true,
              onChanged: (value) {
                // TODO: Implement sync notifications toggle
              },
            ),
            SwitchListTile(
              title: const Text('Error Notifications'),
              subtitle: const Text('Get notified when sync fails'),
              value: true,
              onChanged: (value) {
                // TODO: Implement error notifications toggle
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTroubleshootingCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Troubleshooting',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.refresh),
              title: const Text('Reset All Integrations'),
              subtitle: const Text('Disconnect and reset all integrations'),
              onTap: _resetAllIntegrations,
            ),
            ListTile(
              leading: const Icon(Icons.help),
              title: const Text('Help Center'),
              subtitle: const Text('Get help with integrations'),
              onTap: _openHelpCenter,
            ),
            ListTile(
              leading: const Icon(Icons.bug_report),
              title: const Text('Report Issue'),
              subtitle: const Text('Report integration problems'),
              onTap: _reportIssue,
            ),
          ],
        ),
      ),
    );
  }

  String _formatLastSync(DateTime? lastSync) {
    if (lastSync == null) return 'Never';
    
    final now = DateTime.now();
    final difference = now.difference(lastSync);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }

  void _syncAllIntegrations() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Syncing all integrations...')),
    );
  }

  void _syncIntegration(String integrationId) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Syncing integration...')),
    );
  }

  void _configureIntegration(String integrationId) {
    Navigator.of(context).pushNamed('/integration/configure', arguments: integrationId);
  }

  void _disconnectIntegration(String integrationId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Disconnect Integration'),
        content: const Text('Are you sure you want to disconnect this integration?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Integration disconnected')),
              );
            },
            child: const Text('Disconnect'),
          ),
        ],
      ),
    );
  }

  void _connectIntegration(String integrationId) {
    Navigator.of(context).pushNamed('/integration/connect', arguments: integrationId);
  }

  void _resetAllIntegrations() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset All Integrations'),
        content: const Text('This will disconnect all integrations and clear their data. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All integrations reset')),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _openHelpCenter() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening help center...')),
    );
  }

  void _reportIssue() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening issue reporter...')),
    );
  }
}

/// Integration data class
class Integration {
  const Integration({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.status,
    required this.icon,
    this.lastSync,
    this.features = const [],
  });

  final String id;
  final String name;
  final String description;
  final IntegrationCategory category;
  final IntegrationStatus status;
  final String icon;
  final DateTime? lastSync;
  final List<String> features;
}

/// Integration category enum
enum IntegrationCategory {
  calendar,
  communication,
  accounting,
  projectManagement,
  development,
  productivity,
  crm,
}

/// Integration status enum
enum IntegrationStatus {
  available,
  connecting,
  connected,
  error,
}
