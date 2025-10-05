import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Service for exporting app data
class ExportService {
  static final ExportService _instance = ExportService._internal();
  factory ExportService() => _instance;
  ExportService._internal();

  /// Export all data to JSON
  Future<void> exportAllData() async {
    try {
      final exportData = {
        'exportDate': DateTime.now().toIso8601String(),
        'version': '2.1.0',
        'jobs': await _exportJobs(),
        'entries': await _exportEntries(),
        'settings': await _exportSettings(),
      };

      final jsonString = const JsonEncoder.withIndent('  ').convert(exportData);
      final file = await _saveToFile(jsonString, 'time_tracker_export.json');
      
      await Share.shareXFiles([XFile(file.path)], text: 'Time Tracker Data Export');
    } catch (e) {
      throw Exception('Failed to export data: $e');
    }
  }

  /// Export jobs data
  Future<List<Map<String, dynamic>>> _exportJobs() async {
    // TODO: Implement actual jobs data fetching
    return [
      {
        'id': 'job1',
        'name': 'Sample Job',
        'rate': 25.0,
        'createdAt': DateTime.now().toIso8601String(),
      }
    ];
  }

  /// Export entries data
  Future<List<Map<String, dynamic>>> _exportEntries() async {
    // TODO: Implement actual entries data fetching
    return [
      {
        'id': 'entry1',
        'jobId': 'job1',
        'start': DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
        'end': DateTime.now().toIso8601String(),
        'duration': 2.0,
        'comment': 'Sample entry',
        'createdAt': DateTime.now().toIso8601String(),
      }
    ];
  }

  /// Export settings data
  Future<Map<String, dynamic>> _exportSettings() async {
    // TODO: Implement actual settings data fetching
    return {
      'notificationsEnabled': true,
      'darkMode': false,
      'autoBackup': true,
      'defaultCurrency': 'USD',
    };
  }

  /// Save data to file
  Future<File> _saveToFile(String content, String filename) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$filename');
    return await file.writeAsString(content);
  }

  /// Export data to CSV format
  Future<void> exportToCSV() async {
    try {
      final csvData = await _generateCSV();
      final file = await _saveToFile(csvData, 'time_tracker_export.csv');
      
      await Share.shareXFiles([XFile(file.path)], text: 'Time Tracker CSV Export');
    } catch (e) {
      throw Exception('Failed to export CSV: $e');
    }
  }

  /// Generate CSV data
  Future<String> _generateCSV() async {
    final buffer = StringBuffer();
    
    // CSV Header
    buffer.writeln('Date,Job Name,Start Time,End Time,Duration (hours),Rate,Total,Comment');
    
    // TODO: Add actual entries data
    buffer.writeln('${DateTime.now().toIso8601String()},Sample Job,09:00,11:00,2.0,25.0,50.0,Sample entry');
    
    return buffer.toString();
  }

  /// Import data from JSON
  Future<bool> importDataFromJSON(String jsonString) async {
    try {
      final data = json.decode(jsonString) as Map<String, dynamic>;
      
      // Validate data structure
      if (!_validateImportData(data)) {
        return false;
      }
      
      // TODO: Implement actual data import
      // await _importJobs(data['jobs'] as List);
      // await _importEntries(data['entries'] as List);
      // await _importSettings(data['settings'] as Map<String, dynamic>);
      
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Validate imported data
  bool _validateImportData(Map<String, dynamic> data) {
    final requiredKeys = ['jobs', 'entries', 'settings'];
    
    for (final key in requiredKeys) {
      if (!data.containsKey(key)) {
        return false;
      }
    }
    
    return true;
  }
}
