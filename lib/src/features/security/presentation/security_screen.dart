import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Security screen for app security settings
class SecurityScreen extends ConsumerStatefulWidget {
  const SecurityScreen({super.key});

  @override
  ConsumerState<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends ConsumerState<SecurityScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _biometricEnabled = true;
  bool _twoFactorEnabled = false;
  bool _autoLockEnabled = true;
  Duration _autoLockTimeout = const Duration(minutes: 5);
  bool _sessionTimeoutEnabled = true;
  Duration _sessionTimeout = const Duration(hours: 2);
  bool _encryptionEnabled = true;
  bool _secureBackup = true;
  bool _auditLogEnabled = true;
  int _retentionDays = 30;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
        title: const Text('Security'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Authentication'),
            Tab(text: 'Privacy'),
            Tab(text: 'Data'),
            Tab(text: 'Audit'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAuthenticationTab(),
          _buildPrivacyTab(),
          _buildDataTab(),
          _buildAuditTab(),
        ],
      ),
    );
  }

  Widget _buildAuthenticationTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAuthenticationStatus(),
          const SizedBox(height: 24),
          _buildBiometricSettings(),
          const SizedBox(height: 24),
          _buildTwoFactorSettings(),
          const SizedBox(height: 24),
          _buildPasswordSettings(),
          const SizedBox(height: 24),
          _buildSessionSettings(),
        ],
      ),
    );
  }

  Widget _buildPrivacyTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPrivacyOverview(),
          const SizedBox(height: 24),
          _buildDataCollectionSettings(),
          const SizedBox(height: 24),
          _buildLocationSettings(),
          const SizedBox(height: 24),
          _buildAnalyticsSettings(),
        ],
      ),
    );
  }

  Widget _buildDataTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDataSecurity(),
          const SizedBox(height: 24),
          _buildEncryptionSettings(),
          const SizedBox(height: 24),
          _buildBackupSettings(),
          const SizedBox(height: 24),
          _buildDataRetention(),
        ],
      ),
    );
  }

  Widget _buildAuditTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAuditLogSettings(),
          const SizedBox(height: 24),
          _buildSecurityEvents(),
          const SizedBox(height: 24),
          _buildAccessHistory(),
        ],
      ),
    );
  }

  Widget _buildAuthenticationStatus() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Authentication Status',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.security, color: Colors.green, size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Security Level: High',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'All security features are enabled',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _SecurityItem(
                  icon: Icons.fingerprint,
                  label: 'Biometric',
                  status: _biometricEnabled,
                ),
                const SizedBox(width: 16),
                _SecurityItem(
                  icon: Icons.lock,
                  label: '2FA',
                  status: _twoFactorEnabled,
                ),
                const SizedBox(width: 16),
                _SecurityItem(
                  icon: Icons.timer,
                  label: 'Auto Lock',
                  status: _autoLockEnabled,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBiometricSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Biometric Authentication',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Enable Biometric Login'),
              subtitle: const Text('Use fingerprint or Face ID to sign in'),
              value: _biometricEnabled,
              onChanged: (value) {
                setState(() {
                  _biometricEnabled = value;
                });
              },
            ),
            if (_biometricEnabled) ...[
              const SizedBox(height: 8),
              ListTile(
                title: const Text('Biometric Methods'),
                subtitle: Text(_getBiometricMethods()),
                leading: const Icon(Icons.fingerprint),
                trailing: const Icon(Icons.chevron_right),
                onTap: _configureBiometricMethods,
              ),
              const SizedBox(height: 8),
              ListTile(
                title: const Text('Test Biometric'),
                subtitle: const Text('Verify biometric authentication is working'),
                leading: const Icon(Icons.security_update_good),
                trailing: const Icon(Icons.chevron_right),
                onTap: _testBiometric,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTwoFactorSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Two-Factor Authentication',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Enable 2FA'),
              subtitle: const Text('Add an extra layer of security to your account'),
              value: _twoFactorEnabled,
              onChanged: (value) {
                setState(() {
                  _twoFactorEnabled = value;
                });
                if (value) {
                  _setupTwoFactor();
                }
              },
            ),
            if (_twoFactorEnabled) ...[
              const SizedBox(height: 8),
              ListTile(
                title: const Text('2FA Methods'),
                subtitle: const Text('Authenticator app, SMS, Email'),
                leading: const Icon(Icons.verified_user),
                trailing: const Icon(Icons.chevron_right),
                onTap: _configureTwoFactorMethods,
              ),
              const SizedBox(height: 8),
              ListTile(
                title: const Text('Backup Codes'),
                subtitle: const Text('Generate backup codes for account recovery'),
                leading: const Icon(Icons.backup),
                trailing: const Icon(Icons.chevron_right),
                onTap: _generateBackupCodes,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Password Settings',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Change Password'),
              subtitle: const Text('Update your account password'),
              leading: const Icon(Icons.lock),
              trailing: const Icon(Icons.chevron_right),
              onTap: _changePassword,
            ),
            const SizedBox(height: 8),
            ListTile(
              title: const Text('Password Requirements'),
              subtitle: const Text('Minimum 8 characters, uppercase, lowercase, numbers'),
              leading: const Icon(Icons.password),
              trailing: const Icon(Icons.chevron_right),
              onTap: _viewPasswordRequirements,
            ),
            const SizedBox(height: 8),
            ListTile(
              title: const Text('Password History'),
              subtitle: const Text('View recent password changes'),
              leading: const Icon(Icons.history),
              trailing: const Icon(Icons.chevron_right),
              onTap: _viewPasswordHistory,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Session Management',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Auto Lock'),
              subtitle: const Text('Automatically lock the app when inactive'),
              value: _autoLockEnabled,
              onChanged: (value) {
                setState(() {
                  _autoLockEnabled = value;
                });
              },
            ),
            if (_autoLockEnabled) ...[
              const SizedBox(height: 8),
              ListTile(
                title: const Text('Auto Lock Timeout'),
                subtitle: Text(_formatDuration(_autoLockTimeout)),
                leading: const Icon(Icons.timer),
                trailing: DropdownButton<Duration>(
                  value: _autoLockTimeout,
                  items: [
                    DropdownMenuItem(value: const Duration(minutes: 1), child: Text('1 minute')),
                    DropdownMenuItem(value: const Duration(minutes: 5), child: Text('5 minutes')),
                    DropdownMenuItem(value: const Duration(minutes: 15), child: Text('15 minutes')),
                    DropdownMenuItem(value: const Duration(minutes: 30), child: Text('30 minutes')),
                    DropdownMenuItem(value: const Duration(hours: 1), child: Text('1 hour')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _autoLockTimeout = value;
                      });
                    }
                  },
                ),
              ),
            ],
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Session Timeout'),
              subtitle: const Text('Automatically sign out after period of inactivity'),
              value: _sessionTimeoutEnabled,
              onChanged: (value) {
                setState(() {
                  _sessionTimeoutEnabled = value;
                });
              },
            ),
            if (_sessionTimeoutEnabled) ...[
              const SizedBox(height: 8),
              ListTile(
                title: const Text('Session Duration'),
                subtitle: Text(_formatDuration(_sessionTimeout)),
                leading: const Icon(Icons.schedule),
                trailing: DropdownButton<Duration>(
                  value: _sessionTimeout,
                  items: [
                    DropdownMenuItem(value: const Duration(hours: 1), child: Text('1 hour')),
                    DropdownMenuItem(value: const Duration(hours: 2), child: Text('2 hours')),
                    DropdownMenuItem(value: const Duration(hours: 4), child: Text('4 hours')),
                    DropdownMenuItem(value: const Duration(hours: 8), child: Text('8 hours')),
                    DropdownMenuItem(value: const Duration(hours: 24), child: Text('24 hours')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _sessionTimeout = value;
                      });
                    }
                  },
                ),
              ),
            ],
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Active Sessions'),
              subtitle: const Text('View and manage active sessions'),
              leading: const Icon(Icons.devices),
              trailing: const Icon(Icons.chevron_right),
              onTap: _viewActiveSessions,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrivacyOverview() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Privacy Overview',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.privacy_tip, color: Colors.blue, size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Privacy Level: Standard',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Your data is protected with industry-standard security',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _PrivacyItem(
                  icon: Icons.location_off,
                  label: 'Location',
                  status: false,
                ),
                const SizedBox(width: 16),
                _PrivacyItem(
                  icon: Icons.analytics_off,
                  label: 'Analytics',
                  status: false,
                ),
                const SizedBox(width: 16),
                _PrivacyItem(
                  icon: Icons.ads_click_off,
                  label: 'Ads',
                  status: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataCollectionSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Data Collection',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Usage Analytics'),
              subtitle: const Text('Help improve the app with anonymous usage data'),
              value: false,
              onChanged: (value) {
                // TODO: Implement analytics toggle
              },
            ),
            SwitchListTile(
              title: const Text('Crash Reports'),
              subtitle: const Text('Automatically send crash reports to help fix bugs'),
              value: true,
              onChanged: (value) {
                // TODO: Implement crash reports toggle
              },
            ),
            SwitchListTile(
              title: const Text('Performance Metrics'),
              subtitle: const Text('Share anonymous performance data'),
              value: false,
              onChanged: (value) {
                // TODO: Implement performance metrics toggle
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Location Services',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Location Tracking'),
              subtitle: const Text('Track location for work entries'),
              value: false,
              onChanged: (value) {
                // TODO: Implement location tracking toggle
              },
            ),
            SwitchListTile(
              title: const Text('Geofencing'),
              subtitle: const Text('Automatically track time at work locations'),
              value: false,
              onChanged: (value) {
                // TODO: Implement geofencing toggle
              },
            ),
            ListTile(
              title: const Text('Location History'),
              subtitle: const Text('View and manage location history'),
              leading: const Icon(Icons.history),
              trailing: const Icon(Icons.chevron_right),
              onTap: _viewLocationHistory,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyticsSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Analytics & Insights',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Personal Analytics'),
              subtitle: const Text('Generate insights from your usage patterns'),
              value: true,
              onChanged: (value) {
                // TODO: Implement personal analytics toggle
              },
            ),
            SwitchListTile(
              title: const Text('Trend Analysis'),
              subtitle: const Text('Analyze productivity trends over time'),
              value: true,
              onChanged: (value) {
                // TODO: Implement trend analysis toggle
              },
            ),
            ListTile(
              title: const Text('Data Export'),
              subtitle: const Text('Export your analytics data'),
              leading: const Icon(Icons.download),
              trailing: const Icon(Icons.chevron_right),
              onTap: _exportAnalyticsData,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataSecurity() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Data Security',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.enhanced_encryption, color: Colors.green, size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Encryption: Enabled',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Your data is encrypted at rest and in transit',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Security Certificate'),
              subtitle: const Text('View app security certificate details'),
              leading: const Icon(Icons.verified),
              trailing: const Icon(Icons.chevron_right),
              onTap: _viewSecurityCertificate,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEncryptionSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Encryption Settings',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('End-to-End Encryption'),
              subtitle: const Text('Encrypt data from device to cloud'),
              value: _encryptionEnabled,
              onChanged: (value) {
                setState(() {
                  _encryptionEnabled = value;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Local Encryption'),
              subtitle: const Text('Encrypt data stored on device'),
              value: true,
              onChanged: (value) {
                // TODO: Implement local encryption toggle
              },
            ),
            ListTile(
              title: const Text('Encryption Keys'),
              subtitle: const Text('Manage encryption keys and certificates'),
              leading: const Icon(Icons.vpn_key),
              trailing: const Icon(Icons.chevron_right),
              onTap: _manageEncryptionKeys,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackupSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Backup Security',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Secure Backups'),
              subtitle: const Text('Encrypt backup files with strong encryption'),
              value: _secureBackup,
              onChanged: (value) {
                setState(() {
                  _secureBackup = value;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Backup Verification'),
              subtitle: const Text('Verify backup integrity after creation'),
              value: true,
              onChanged: (value) {
                // TODO: Implement backup verification toggle
              },
            ),
            ListTile(
              title: const Text('Backup History'),
              subtitle: const Text('View and manage backup history'),
              leading: const Icon(Icons.history),
              trailing: const Icon(Icons.chevron_right),
              onTap: _viewBackupHistory,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRetention() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Data Retention',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Retention Period'),
              subtitle: Text('$_retentionDays days'),
              leading: const Icon(Icons.schedule),
              trailing: DropdownButton<int>(
                value: _retentionDays,
                items: [
                  DropdownMenuItem(value: 7, child: Text('7 days')),
                  DropdownMenuItem(value: 30, child: Text('30 days')),
                  DropdownMenuItem(value: 90, child: Text('90 days')),
                  DropdownMenuItem(value: 365, child: Text('1 year')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _retentionDays = value;
                    });
                  }
                },
              ),
            ),
            ListTile(
              title: const Text('Auto Cleanup'),
              subtitle: const Text('Automatically delete old data after retention period'),
              leading: const Icon(Icons.auto_delete),
              trailing: Switch(
                value: true,
                onChanged: (value) {
                  // TODO: Implement auto cleanup toggle
                },
              ),
            ),
            ListTile(
              title: const Text('Manual Cleanup'),
              subtitle: const Text('Manually delete old data'),
              leading: const Icon(Icons.delete_sweep),
              trailing: const Icon(Icons.chevron_right),
              onTap: _manualCleanup,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuditLogSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Audit Log Settings',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Enable Audit Logging'),
              subtitle: const Text('Log all security-related events'),
              value: _auditLogEnabled,
              onChanged: (value) {
                setState(() {
                  _auditLogEnabled = value;
                });
              },
            ),
            if (_auditLogEnabled) ...[
              const SizedBox(height: 8),
              ListTile(
                title: const Text('Log Level'),
                subtitle: const Text('Security'),
                leading: const Icon(Icons.list_alt),
                trailing: DropdownButton<String>(
                  value: 'Security',
                  items: [
                    DropdownMenuItem(value: 'All', child: Text('All Events')),
                    DropdownMenuItem(value: 'Security', child: Text('Security Only')),
                    DropdownMenuItem(value: 'Critical', child: Text('Critical Only')),
                  ],
                  onChanged: (value) {
                    // TODO: Implement log level change
                  },
                ),
              ),
            ],
            ListTile(
              title: const Text('Export Audit Log'),
              subtitle: const Text('Export audit log for analysis'),
              leading: const Icon(Icons.download),
              trailing: const Icon(Icons.chevron_right),
              onTap: _exportAuditLog,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityEvents() {
    final events = [
      SecurityEvent(
        id: '1',
        type: 'Login',
        description: 'Successful login from iPhone',
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        severity: 'low',
      ),
      SecurityEvent(
        id: '2',
        type: 'Password Change',
        description: 'Password changed successfully',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        severity: 'medium',
      ),
      SecurityEvent(
        id: '3',
        type: 'Failed Login',
        description: 'Failed login attempt from unknown device',
        timestamp: DateTime.now().subtract(const Duration(hours: 6)),
        severity: 'high',
      ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Security Events',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton(
                  onPressed: _viewAllEvents,
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...events.map((event) => _buildSecurityEventCard(event)),
          ],
        ),
      ),
    );
  }

  Widget _buildAccessHistory() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Access History',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('Access history chart will be displayed here'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityEventCard(SecurityEvent event) {
    Color color;
    switch (event.severity) {
      case 'low':
        color = Colors.green;
        break;
      case 'medium':
        color = Colors.orange;
        break;
      case 'high':
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(Icons.security, color: color),
        title: Text(event.type),
        subtitle: Text(event.description),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              event.severity.toUpperCase(),
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              _formatTimestamp(event.timestamp),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _SecurityItem({
    required IconData icon,
    required String label,
    required bool status,
  }) {
    return Column(
      children: [
        Icon(icon, color: status ? Colors.green : Colors.grey, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: status ? Colors.green : Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _PrivacyItem({
    required IconData icon,
    required String label,
    required bool status,
  }) {
    return Column(
      children: [
        Icon(icon, color: status ? Colors.red : Colors.green, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: status ? Colors.red : Colors.green,
          ),
        ),
      ],
    );
  }

  String _getBiometricMethods() {
    return 'Fingerprint, Face ID';
  }

  String _formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  void _configureBiometricMethods() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening biometric configuration...')),
    );
  }

  void _testBiometric() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Testing biometric authentication...')),
    );
  }

  void _setupTwoFactor() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Setting up two-factor authentication...')),
    );
  }

  void _configureTwoFactorMethods() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening 2FA methods...')),
    );
  }

  void _generateBackupCodes() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Generating backup codes...')),
    );
  }

  void _changePassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening password change...')),
    );
  }

  void _viewPasswordRequirements() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening password requirements...')),
    );
  }

  void _viewPasswordHistory() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening password history...')),
    );
  }

  void _viewActiveSessions() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening active sessions...')),
    );
  }

  void _viewLocationHistory() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening location history...')),
    );
  }

  void _exportAnalyticsData() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Exporting analytics data...')),
    );
  }

  void _viewSecurityCertificate() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening security certificate...')),
    );
  }

  void _manageEncryptionKeys() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening encryption key management...')),
    );
  }

  void _viewBackupHistory() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening backup history...')),
    );
  }

  void _manualCleanup() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening manual cleanup...')),
    );
  }

  void _exportAuditLog() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Exporting audit log...')),
    );
  }

  void _viewAllEvents() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening all security events...')),
    );
  }
}

// Data models
class SecurityEvent {
  const SecurityEvent({
    required this.id,
    required this.type,
    required this.description,
    required this.timestamp,
    required this.severity,
  });

  final String id;
  final String type;
  final String description;
  final DateTime timestamp;
  final String severity;
}
