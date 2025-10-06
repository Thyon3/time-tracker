import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:time_tracker/src/utils/file_utils.dart';
import 'package:time_tracker/src/utils/logger.dart';
import 'package:time_tracker/src/utils/error_utils.dart';

/// Service for handling backup operations
class BackupService {
  static final BackupService _instance = BackupService._internal();
  factory BackupService() => _instance;
  BackupService._internal();

  /// Create backup of all app data
  Future<BackupResult> createBackup({
    required String backupId,
    bool includeSettings = true,
    bool includeReports = true,
    bool includeAnalytics = true,
  }) async {
    try {
      Logger.info('Starting backup creation: $backupId');
      
      final backupData = await _collectBackupData(
        includeSettings: includeSettings,
        includeReports: includeReports,
        includeAnalytics: includeAnalytics,
      );

      final backupFile = await _saveBackupToFile(backupId, backupData);
      
      Logger.info('Backup created successfully: ${backupFile.path}');
      
      return BackupResult(
        success: true,
        backupId: backupId,
        filePath: backupFile.path,
        size: await backupFile.length(),
        createdAt: DateTime.now(),
      );
    } catch (e, stackTrace) {
      Logger.error('Backup creation failed', error: e, stackTrace: stackTrace);
      return BackupResult(
        success: false,
        backupId: backupId,
        error: e.toString(),
        createdAt: DateTime.now(),
      );
    }
  }

  /// Restore data from backup
  Future<RestoreResult> restoreFromBackup(String backupPath) async {
    try {
      Logger.info('Starting restore from: $backupPath');
      
      final backupData = await _loadBackupFromFile(backupPath);
      final validationResult = await _validateBackupData(backupData);
      
      if (!validationResult.isValid) {
        return RestoreResult(
          success: false,
          error: validationResult.errorMessage,
          restoredAt: DateTime.now(),
        );
      }

      await _restoreData(backupData);
      
      Logger.info('Restore completed successfully');
      
      return RestoreResult(
        success: true,
        restoredAt: DateTime.now(),
        itemsRestored: backupData['items']?.length ?? 0,
      );
    } catch (e, stackTrace) {
      Logger.error('Restore failed', error: e, stackTrace: stackTrace);
      return RestoreResult(
        success: false,
        error: e.toString(),
        restoredAt: DateTime.now(),
      );
    }
  }

  /// Get backup information
  Future<BackupInfo?> getBackupInfo(String backupPath) async {
    try {
      final file = File(backupPath);
      if (!await file.exists()) return null;
      
      final content = await file.readAsString();
      final data = json.decode(content) as Map<String, dynamic>;
      
      return BackupInfo(
        backupId: data['backupId'] ?? 'Unknown',
        createdAt: DateTime.parse(data['createdAt'] ?? DateTime.now().toIso8601String()),
        version: data['version'] ?? '1.0',
        size: await file.length(),
        itemCount: data['items']?.length ?? 0,
        includesSettings: data['includesSettings'] ?? false,
        includesReports: data['includesReports'] ?? false,
        includesAnalytics: data['includesAnalytics'] ?? false,
      );
    } catch (e) {
      Logger.error('Failed to get backup info', error: e);
      return null;
    }
  }

  /// List all local backups
  Future<List<BackupInfo>> listLocalBackups() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final backupDir = Directory('${directory.path}/backups');
      
      if (!await backupDir.exists()) {
        return [];
      }

      final backups = <BackupInfo>[];
      
      await for (final entity in backupDir.list()) {
        if (entity is File && entity.path.endsWith('.tbackup')) {
          final info = await getBackupInfo(entity.path);
          if (info != null) {
            backups.add(info);
          }
        }
      }

      // Sort by creation date (newest first)
      backups.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      
      return backups;
    } catch (e) {
      Logger.error('Failed to list local backups', error: e);
      return [];
    }
  }

  /// Delete backup
  Future<bool> deleteBackup(String backupPath) async {
    try {
      final file = File(backupPath);
      if (await file.exists()) {
        await file.delete();
        Logger.info('Backup deleted: $backupPath');
        return true;
      }
      return false;
    } catch (e) {
      Logger.error('Failed to delete backup', error: e);
      return false;
    }
  }

  /// Clean old backups (keep only specified number)
  Future<void> cleanOldBackups({int keepCount = 10}) async {
    try {
      final backups = await listLocalBackups();
      
      if (backups.length > keepCount) {
        final backupsToDelete = backups.skip(keepCount);
        
        for (final backup in backupsToDelete) {
          // Find the actual file path
          final directory = await getApplicationDocumentsDirectory();
          final backupFile = File('${directory.path}/backups/${backup.backupId}.tbackup');
          await deleteBackup(backupFile.path);
        }
        
        Logger.info('Cleaned ${backupsToDelete.length} old backups');
      }
    } catch (e) {
      Logger.error('Failed to clean old backups', error: e);
    }
  }

  /// Export backup to shareable format
  Future<String?> exportBackupForSharing(String backupPath) async {
    try {
      final info = await getBackupInfo(backupPath);
      if (info == null) return null;

      // Create a shareable version (could upload to cloud, etc.)
      final shareData = {
        'backupId': info.backupId,
        'createdAt': info.createdAt.toIso8601String(),
        'version': info.version,
        'size': info.size,
        'itemCount': info.itemCount,
        'exportedAt': DateTime.now().toIso8601String(),
      };

      return json.encode(shareData);
    } catch (e) {
      Logger.error('Failed to export backup for sharing', error: e);
      return null;
    }
  }

  /// Collect backup data
  Future<Map<String, dynamic>> _collectBackupData({
    required bool includeSettings,
    required bool includeReports,
    required bool includeAnalytics,
  }) async {
    final backupData = {
      'backupId': DateTime.now().millisecondsSinceEpoch.toString(),
      'createdAt': DateTime.now().toIso8601String(),
      'version': '2.1.0',
      'includesSettings': includeSettings,
      'includesReports': includeReports,
      'includesAnalytics': includeAnalytics,
      'items': <Map<String, dynamic>>[],
    };

    // TODO: Implement actual data collection
    // Mock data for now
    backupData['items'] = [
      {
        'type': 'job',
        'id': 'job1',
        'data': {'name': 'Web Development', 'rate': 50.0},
      },
      {
        'type': 'entry',
        'id': 'entry1',
        'data': {'jobId': 'job1', 'hours': 4.5, 'date': '2025-10-06'},
      },
    ];

    if (includeSettings) {
      backupData['settings'] = {
        'theme': 'light',
        'notifications': true,
        'autoBackup': true,
      };
    }

    return backupData;
  }

  /// Save backup to file
  Future<File> _saveBackupToFile(String backupId, Map<String, dynamic> data) async {
    final directory = await getApplicationDocumentsDirectory();
    final backupDir = Directory('${directory.path}/backups');
    await backupDir.create(recursive: true);

    final backupFile = File('${backupDir.path}/$backupId.tbackup');
    final jsonString = const JsonEncoder.withIndent('  ').convert(data);
    
    return await backupFile.writeAsString(jsonString);
  }

  /// Load backup from file
  Future<Map<String, dynamic>> _loadBackupFromFile(String backupPath) async {
    final file = File(backupPath);
    final content = await file.readAsString();
    return json.decode(content) as Map<String, dynamic>;
  }

  /// Validate backup data
  Future<BackupValidationResult> _validateBackupData(Map<String, dynamic> data) {
    // Check required fields
    if (!data.containsKey('backupId') || !data.containsKey('createdAt')) {
      return BackupValidationResult(
        isValid: false,
        errorMessage: 'Invalid backup format: missing required fields',
      );
    }

    // Check version compatibility
    final version = data['version'] as String? ?? '1.0';
    if (!_isVersionCompatible(version)) {
      return BackupValidationResult(
        isValid: false,
        errorMessage: 'Backup version $version is not compatible',
      );
    }

    // Validate items
    final items = data['items'] as List?;
    if (items == null || items.isEmpty) {
      return BackupValidationResult(
        isValid: false,
        errorMessage: 'Backup contains no data',
      );
    }

    return BackupValidationResult(isValid: true);
  }

  /// Check version compatibility
  bool _isVersionCompatible(String version) {
    // Simple version check - in real app, implement proper version comparison
    final supportedVersions = ['1.0', '2.0', '2.1'];
    return supportedVersions.contains(version);
  }

  /// Restore data from backup
  Future<void> _restoreData(Map<String, dynamic> data) async {
    final items = data['items'] as List?;
    if (items != null) {
      for (final item in items) {
        await _restoreItem(item as Map<String, dynamic>);
      }
    }

    // Restore settings if included
    if (data.containsKey('settings')) {
      await _restoreSettings(data['settings'] as Map<String, dynamic>);
    }
  }

  /// Restore individual item
  Future<void> _restoreItem(Map<String, dynamic> item) async {
    final type = item['type'] as String;
    final itemData = item['data'] as Map<String, dynamic>;

    switch (type) {
      case 'job':
        // TODO: Restore job
        Logger.debug('Restoring job: ${itemData['name']}');
        break;
      case 'entry':
        // TODO: Restore entry
        Logger.debug('Restoring entry: ${itemData['id']}');
        break;
      default:
        Logger.warning('Unknown item type: $type');
    }
  }

  /// Restore settings
  Future<void> _restoreSettings(Map<String, dynamic> settings) async {
    // TODO: Restore app settings
    Logger.debug('Restoring settings: ${settings.keys}');
  }
}

/// Backup result data class
class BackupResult {
  const BackupResult({
    required this.success,
    required this.backupId,
    this.filePath,
    this.size,
    required this.createdAt,
    this.error,
  });

  final bool success;
  final String backupId;
  final String? filePath;
  final int? size;
  final DateTime createdAt;
  final String? error;
}

/// Restore result data class
class RestoreResult {
  const RestoreResult({
    required this.success,
    required this.restoredAt,
    this.itemsRestored,
    this.error,
  });

  final bool success;
  final DateTime restoredAt;
  final int? itemsRestored;
  final String? error;
}

/// Backup information data class
class BackupInfo {
  const BackupInfo({
    required this.backupId,
    required this.createdAt,
    required this.version,
    required this.size,
    required this.itemCount,
    required this.includesSettings,
    required this.includesReports,
    required this.includesAnalytics,
  });

  final String backupId;
  final DateTime createdAt;
  final String version;
  final int size;
  final int itemCount;
  final bool includesSettings;
  final bool includesReports;
  final bool includesAnalytics;

  String get formattedSize => FileUtils.formatFileSize(size);
  String get formattedDate => '${createdAt.day}/${createdAt.month}/${createdAt.year}';
}

/// Backup validation result data class
class BackupValidationResult {
  const BackupValidationResult({
    required this.isValid,
    this.errorMessage,
  });

  final bool isValid;
  final String? errorMessage;
}
