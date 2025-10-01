import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:time_tracker/src/utils/logger.dart';

/// Storage service for persistent data
class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;

  /// Initialize storage service
  Future<void> initialize() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      Logger.info('Storage service initialized');
    } catch (e) {
      Logger.error('Failed to initialize storage service', error: e);
      rethrow;
    }
  }

  /// Store string value
  Future<bool> setString(String key, String value) async {
    try {
      final result = await _prefs?.setString(key, value) ?? false;
      Logger.debug('Stored string: $key', tag: 'STORAGE');
      return result;
    } catch (e) {
      Logger.error('Failed to store string: $key', error: e, tag: 'STORAGE');
      return false;
    }
  }

  /// Get string value
  String? getString(String key) {
    try {
      final value = _prefs?.getString(key);
      Logger.debug('Retrieved string: $key = $value', tag: 'STORAGE');
      return value;
    } catch (e) {
      Logger.error('Failed to retrieve string: $key', error: e, tag: 'STORAGE');
      return null;
    }
  }

  /// Store integer value
  Future<bool> setInt(String key, int value) async {
    try {
      final result = await _prefs?.setInt(key, value) ?? false;
      Logger.debug('Stored int: $key = $value', tag: 'STORAGE');
      return result;
    } catch (e) {
      Logger.error('Failed to store int: $key', error: e, tag: 'STORAGE');
      return false;
    }
  }

  /// Get integer value
  int? getInt(String key) {
    try {
      final value = _prefs?.getInt(key);
      Logger.debug('Retrieved int: $key = $value', tag: 'STORAGE');
      return value;
    } catch (e) {
      Logger.error('Failed to retrieve int: $key', error: e, tag: 'STORAGE');
      return null;
    }
  }

  /// Store double value
  Future<bool> setDouble(String key, double value) async {
    try {
      final result = await _prefs?.setDouble(key, value) ?? false;
      Logger.debug('Stored double: $key = $value', tag: 'STORAGE');
      return result;
    } catch (e) {
      Logger.error('Failed to store double: $key', error: e, tag: 'STORAGE');
      return false;
    }
  }

  /// Get double value
  double? getDouble(String key) {
    try {
      final value = _prefs?.getDouble(key);
      Logger.debug('Retrieved double: $key = $value', tag: 'STORAGE');
      return value;
    } catch (e) {
      Logger.error('Failed to retrieve double: $key', error: e, tag: 'STORAGE');
      return null;
    }
  }

  /// Store boolean value
  Future<bool> setBool(String key, bool value) async {
    try {
      final result = await _prefs?.setBool(key, value) ?? false;
      Logger.debug('Stored bool: $key = $value', tag: 'STORAGE');
      return result;
    } catch (e) {
      Logger.error('Failed to store bool: $key', error: e, tag: 'STORAGE');
      return false;
    }
  }

  /// Get boolean value
  bool? getBool(String key) {
    try {
      final value = _prefs?.getBool(key);
      Logger.debug('Retrieved bool: $key = $value', tag: 'STORAGE');
      return value;
    } catch (e) {
      Logger.error('Failed to retrieve bool: $key', error: e, tag: 'STORAGE');
      return null;
    }
  }

  /// Store string list
  Future<bool> setStringList(String key, List<String> value) async {
    try {
      final result = await _prefs?.setStringList(key, value) ?? false;
      Logger.debug('Stored string list: $key = $value', tag: 'STORAGE');
      return result;
    } catch (e) {
      Logger.error('Failed to store string list: $key', error: e, tag: 'STORAGE');
      return false;
    }
  }

  /// Get string list
  List<String>? getStringList(String key) {
    try {
      final value = _prefs?.getStringList(key);
      Logger.debug('Retrieved string list: $key = $value', tag: 'STORAGE');
      return value;
    } catch (e) {
      Logger.error('Failed to retrieve string list: $key', error: e, tag: 'STORAGE');
      return null;
    }
  }

  /// Store JSON object
  Future<bool> setJson(String key, Map<String, dynamic> value) async {
    try {
      final jsonString = json.encode(value);
      return await setString(key, jsonString);
    } catch (e) {
      Logger.error('Failed to store JSON: $key', error: e, tag: 'STORAGE');
      return false;
    }
  }

  /// Get JSON object
  Map<String, dynamic>? getJson(String key) {
    try {
      final jsonString = getString(key);
      if (jsonString == null) return null;
      
      return json.decode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      Logger.error('Failed to retrieve JSON: $key', error: e, tag: 'STORAGE');
      return null;
    }
  }

  /// Check if key exists
  bool containsKey(String key) {
    try {
      final exists = _prefs?.containsKey(key) ?? false;
      Logger.debug('Key exists: $key = $exists', tag: 'STORAGE');
      return exists;
    } catch (e) {
      Logger.error('Failed to check key existence: $key', error: e, tag: 'STORAGE');
      return false;
    }
  }

  /// Remove value
  Future<bool> remove(String key) async {
    try {
      final result = await _prefs?.remove(key) ?? false;
      Logger.debug('Removed key: $key', tag: 'STORAGE');
      return result;
    } catch (e) {
      Logger.error('Failed to remove key: $key', error: e, tag: 'STORAGE');
      return false;
    }
  }

  /// Clear all data
  Future<bool> clear() async {
    try {
      final result = await _prefs?.clear() ?? false;
      Logger.info('Cleared all storage data', tag: 'STORAGE');
      return result;
    } catch (e) {
      Logger.error('Failed to clear storage', error: e, tag: 'STORAGE');
      return false;
    }
  }

  /// Get all keys
  Set<String>? getKeys() {
    try {
      final keys = _prefs?.getKeys();
      Logger.debug('Retrieved all keys: $keys', tag: 'STORAGE');
      return keys;
    } catch (e) {
      Logger.error('Failed to retrieve keys', error: e, tag: 'STORAGE');
      return null;
    }
  }

  /// Reload preferences
  Future<void> reload() async {
    try {
      await _prefs?.reload();
      Logger.info('Reloaded storage preferences', tag: 'STORAGE');
    } catch (e) {
      Logger.error('Failed to reload preferences', error: e, tag: 'STORAGE');
    }
  }

  /// Get storage size (approximate)
  Future<int> getStorageSize() async {
    try {
      final keys = getKeys();
      if (keys == null) return 0;
      
      int totalSize = 0;
      for (final key in keys) {
        final value = getString(key);
        if (value != null) {
          totalSize += value.length;
        }
      }
      
      Logger.debug('Storage size: $totalSize bytes', tag: 'STORAGE');
      return totalSize;
    } catch (e) {
      Logger.error('Failed to calculate storage size', error: e, tag: 'STORAGE');
      return 0;
    }
  }

  /// Export all data to JSON
  Map<String, dynamic> exportData() {
    try {
      final keys = getKeys();
      if (keys == null) return {};
      
      final data = <String, dynamic>{};
      for (final key in keys) {
        final value = getString(key);
        if (value != null) {
          data[key] = value;
        }
      }
      
      Logger.info('Exported ${data.length} storage entries', tag: 'STORAGE');
      return data;
    } catch (e) {
      Logger.error('Failed to export storage data', error: e, tag: 'STORAGE');
      return {};
    }
  }

  /// Import data from JSON
  Future<bool> importData(Map<String, dynamic> data) async {
    try {
      int successCount = 0;
      for (final entry in data.entries) {
        if (await setString(entry.key, entry.value.toString())) {
          successCount++;
        }
      }
      
      Logger.info('Imported $successCount/${data.length} storage entries', tag: 'STORAGE');
      return successCount == data.length;
    } catch (e) {
      Logger.error('Failed to import storage data', error: e, tag: 'STORAGE');
      return false;
    }
  }
}
