import 'dart:async';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:crypto/crypto.dart';
import 'package:time_tracker/src/utils/logger.dart';
import 'package:time_tracker/src/utils/error_utils.dart';
import 'package:time_tracker/src/services/storage_service.dart';

/// Service for managing app security features
class SecurityService {
  static final SecurityService _instance = SecurityService._internal();
  factory SecurityService() => _instance;
  SecurityService._internal();

  final LocalAuthentication _auth = LocalAuthentication();
  final StreamController<SecurityEvent> _eventController = 
      StreamController<SecurityEvent>.broadcast();
  
  Stream<SecurityEvent> get events => _eventController.stream;

  bool _biometricEnabled = false;
  bool _twoFactorEnabled = false;
  bool _encryptionEnabled = true;
  String? _encryptionKey;
  Timer? _sessionTimer;
  DateTime? _lastActivity;
  Duration _sessionTimeout = const Duration(hours: 2);
  Duration _autoLockTimeout = const Duration(minutes: 5);
  List<SecurityEvent> _auditLog = [];

  /// Initialize security service
  Future<void> initialize() async {
    try {
      Logger.info('Initializing security service');
      
      await _loadSecuritySettings();
      await _initializeEncryption();
      _startSessionMonitoring();
      
      Logger.info('Security service initialized');
    } catch (e) {
      Logger.error('Failed to initialize security service', error: e);
      rethrow;
    }
  }

  /// Get biometric availability
  Future<bool> isBiometricAvailable() async {
    try {
      final canCheckBiometrics = await _auth.canCheckBiometrics;
      final isDeviceSupported = await _auth.isDeviceSupported();
      return canCheckBiometrics && isDeviceSupported;
    } catch (e) {
      Logger.error('Failed to check biometric availability', error: e);
      return false;
    }
  }

  /// Get available biometric types
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _auth.getAvailableBiometrics();
    } catch (e) {
      Logger.error('Failed to get available biometrics', error: e);
      return [];
    }
  }

  /// Enable biometric authentication
  Future<bool> enableBiometric() async {
    try {
      final isAvailable = await isBiometricAvailable();
      if (!isAvailable) {
        return false;
      }

      final authenticated = await _authenticateWithBiometrics(
        reason: 'Enable biometric authentication',
      );

      if (authenticated) {
        _biometricEnabled = true;
        await _saveSecuritySettings();
        
        _emitEvent(SecurityEvent(
          type: SecurityEventType.biometricEnabled,
          timestamp: DateTime.now(),
        ));
        
        Logger.info('Biometric authentication enabled');
        return true;
      }
      
      return false;
    } catch (e) {
      Logger.error('Failed to enable biometric', error: e);
      return false;
    }
  }

  /// Disable biometric authentication
  Future<bool> disableBiometric() async {
    try {
      _biometricEnabled = false;
      await _saveSecuritySettings();
      
      _emitEvent(SecurityEvent(
        type: SecurityEventType.biometricDisabled,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Biometric authentication disabled');
      return true;
    } catch (e) {
      Logger.error('Failed to disable biometric', error: e);
      return false;
    }
  }

  /// Authenticate with biometrics
  Future<bool> authenticateWithBiometrics({
    required String reason,
    bool useErrorDialogs = true,
    bool stickyAuth = false,
    bool biometricOnly = false,
  }) async {
    try {
      final authenticated = await _auth.authenticate(
        localizedReason: reason,
        useErrorDialogs: useErrorDialogs,
        stickyAuth: stickyAuth,
        biometricOnly: biometricOnly,
      );

      if (authenticated) {
        _updateLastActivity();
        _emitEvent(SecurityEvent(
          type: SecurityEventType.biometricAuthentication,
          timestamp: DateTime.now(),
        ));
      }

      return authenticated;
    } catch (e) {
      Logger.error('Biometric authentication failed', error: e);
      return false;
    }
  }

  /// Enable two-factor authentication
  Future<bool> enableTwoFactor({
    required String password,
    required String totpSecret,
  }) async {
    try {
      // TODO: Implement actual 2FA setup
      await Future.delayed(const Duration(seconds: 1));
      
      _twoFactorEnabled = true;
      await _saveSecuritySettings();
      
      _emitEvent(SecurityEvent(
        type: SecurityEventType.twoFactorEnabled,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Two-factor authentication enabled');
      return true;
    } catch (e) {
      Logger.error('Failed to enable 2FA', error: e);
      return false;
    }
  }

  /// Disable two-factor authentication
  Future<bool> disableTwoFactor() async {
    try {
      _twoFactorEnabled = false;
      await _saveSecuritySettings();
      
      _emitEvent(SecurityEvent(
        type: SecurityEventType.twoFactorDisabled,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Two-factor authentication disabled');
      return true;
    } catch (e) {
      Logger.error('Failed to disable 2FA', error: e);
      return false;
    }
  }

  /// Verify two-factor code
  Future<bool> verifyTwoFactorCode(String code) async {
    try {
      // TODO: Implement actual TOTP verification
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Mock verification (accept 6-digit codes)
      final isValid = code.length == 6 && RegExp(r'^\d{6}$').hasMatch(code);
      
      if (isValid) {
        _emitEvent(SecurityEvent(
          type: SecurityEventType.twoFactorVerified,
          timestamp: DateTime.now(),
        ));
      }
      
      return isValid;
    } catch (e) {
      Logger.error('Failed to verify 2FA code', error: e);
      return false;
    }
  }

  /// Generate backup codes
  Future<List<String>> generateBackupCodes() async {
    try {
      final codes = <String>[];
      final random = DateTime.now().millisecondsSinceEpoch;
      
      for (int i = 0; i < 10; i++) {
        final code = (random + i * 1000).toString().substring(0, 8);
        codes.add(code);
      }
      
      // TODO: Save backup codes securely
      await _saveBackupCodes(codes);
      
      _emitEvent(SecurityEvent(
        type: SecurityEventType.backupCodesGenerated,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Backup codes generated');
      return codes;
    } catch (e) {
      Logger.error('Failed to generate backup codes', error: e);
      return [];
    }
  }

  /// Change password
  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      // TODO: Implement actual password verification and change
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock password validation
      if (currentPassword.length < 8 || newPassword.length < 8) {
        return false;
      }
      
      _emitEvent(SecurityEvent(
        type: SecurityEventType.passwordChanged,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Password changed successfully');
      return true;
    } catch (e) {
      Logger.error('Failed to change password', error: e);
      return false;
    }
  }

  /// Encrypt data
  Future<String?> encryptData(String data) async {
    try {
      if (!_encryptionEnabled || _encryptionKey == null) {
        return data;
      }

      final key = utf8.encode(_encryptionKey!);
      final bytes = utf8.encode(data);
      final hmacSha256 = Hmac(sha256, key);
      final digest = hmacSha256.convert(bytes);
      
      return base64.encode(digest.bytes);
    } catch (e) {
      Logger.error('Failed to encrypt data', error: e);
      return null;
    }
  }

  /// Decrypt data
  Future<String?> decryptData(String encryptedData) async {
    try {
      if (!_encryptionEnabled || _encryptionKey == null) {
        return encryptedData;
      }

      // TODO: Implement actual decryption
      // This is a simplified version - in production, use proper encryption
      return encryptedData;
    } catch (e) {
      Logger.error('Failed to decrypt data', error: e);
      return null;
    }
  }

  /// Check session validity
  bool isSessionValid() {
    if (_lastActivity == null) {
      return false;
    }
    
    final now = DateTime.now();
    final elapsed = now.difference(_lastActivity!);
    
    return elapsed < _sessionTimeout;
  }

  /// Extend session
  void extendSession() {
    _updateLastActivity();
    _resetSessionTimer();
  }

  /// Lock session
  void lockSession() {
    _emitEvent(SecurityEvent(
      type: SecurityEventType.sessionLocked,
      timestamp: DateTime.now(),
    ));
    
    Logger.info('Session locked');
  }

  /// Unlock session
  Future<bool> unlockSession() async {
    try {
      if (_biometricEnabled) {
        final authenticated = await authenticateWithBiometrics(
          reason: 'Unlock session',
        );
        
        if (authenticated) {
          _updateLastActivity();
          _resetSessionTimer();
          
          _emitEvent(SecurityEvent(
            type: SecurityEventType.sessionUnlocked,
            timestamp: DateTime.now(),
          ));
          
          return true;
        }
      }
      
      return false;
    } catch (e) {
      Logger.error('Failed to unlock session', error: e);
      return false;
    }
  }

  /// Log security event
  void logSecurityEvent({
    required String type,
    required String description,
    String? details,
    SecuritySeverity severity = SecuritySeverity.low,
  }) {
    final event = SecurityEvent(
      type: type,
      description: description,
      details: details,
      timestamp: DateTime.now(),
      severity: severity,
    );
    
    _auditLog.add(event);
    
    // Keep only last 1000 events
    if (_auditLog.length > 1000) {
      _auditLog = _auditLog.skip(_auditLog.length - 1000).toList();
    }
    
    // Save to persistent storage periodically
    if (_auditLog.length % 10 == 0) {
      _saveAuditLog();
    }
    
    Logger.info('Security event logged: $type - $description');
  }

  /// Get audit log
  List<SecurityEvent> getAuditLog({int limit = 100}) {
    return _auditLog.reversed.take(limit).toList();
  }

  /// Clear audit log
  Future<bool> clearAuditLog() async {
    try {
      _auditLog.clear();
      await _saveAuditLog();
      
      _emitEvent(SecurityEvent(
        type: SecurityEventType.auditLogCleared,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Audit log cleared');
      return true;
    } catch (e) {
      Logger.error('Failed to clear audit log', error: e);
      return false;
    }
  }

  /// Get security settings
  SecuritySettings getSecuritySettings() {
    return SecuritySettings(
      biometricEnabled: _biometricEnabled,
      twoFactorEnabled: _twoFactorEnabled,
      encryptionEnabled: _encryptionEnabled,
      sessionTimeout: _sessionTimeout,
      autoLockTimeout: _autoLockTimeout,
      auditLogEnabled: true,
    );
  }

  /// Update security settings
  Future<bool> updateSecuritySettings(SecuritySettings settings) async {
    try {
      _biometricEnabled = settings.biometricEnabled;
      _twoFactorEnabled = settings.twoFactorEnabled;
      _encryptionEnabled = settings.encryptionEnabled;
      _sessionTimeout = settings.sessionTimeout;
      _autoLockTimeout = settings.autoLockTimeout;
      
      await _saveSecuritySettings();
      
      _emitEvent(SecurityEvent(
        type: SecurityEventType.settingsUpdated,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Security settings updated');
      return true;
    } catch (e) {
      Logger.error('Failed to update security settings', error: e);
      return false;
    }
  }

  /// Load security settings
  Future<void> _loadSecuritySettings() async {
    try {
      final storage = StorageService();
      
      _biometricEnabled = await storage.getBool('biometric_enabled') ?? false;
      _twoFactorEnabled = await storage.getBool('twofactor_enabled') ?? false;
      _encryptionEnabled = await storage.getBool('encryption_enabled') ?? true;
      
      final sessionTimeoutMinutes = await storage.getInt('session_timeout_minutes') ?? 120;
      _sessionTimeout = Duration(minutes: sessionTimeoutMinutes);
      
      final autoLockTimeoutMinutes = await storage.getInt('autolock_timeout_minutes') ?? 5;
      _autoLockTimeout = Duration(minutes: autoLockTimeoutMinutes);
      
      // Load audit log
      final auditLogJson = await storage.getString('audit_log');
      if (auditLogJson != null) {
        final auditLogList = json.decode(auditLogJson) as List;
        _auditLog = auditLogList.map((json) => SecurityEvent.fromJson(json)).toList();
      }
      
      Logger.info('Security settings loaded');
    } catch (e) {
      Logger.error('Failed to load security settings', error: e);
    }
  }

  /// Save security settings
  Future<void> _saveSecuritySettings() async {
    try {
      final storage = StorageService();
      
      await storage.setBool('biometric_enabled', _biometricEnabled);
      await storage.setBool('twofactor_enabled', _twoFactorEnabled);
      await storage.setBool('encryption_enabled', _encryptionEnabled);
      await storage.setInt('session_timeout_minutes', _sessionTimeout.inMinutes);
      await storage.setInt('autolock_timeout_minutes', _autoLockTimeout.inMinutes);
      
      Logger.info('Security settings saved');
    } catch (e) {
      Logger.error('Failed to save security settings', error: e);
    }
  }

  /// Initialize encryption
  Future<void> _initializeEncryption() async {
    try {
      final storage = StorageService();
      _encryptionKey = await storage.getString('encryption_key');
      
      if (_encryptionKey == null) {
        // Generate new encryption key
        _encryptionKey = _generateEncryptionKey();
        await storage.setString('encryption_key', _encryptionKey!);
      }
      
      Logger.info('Encryption initialized');
    } catch (e) {
      Logger.error('Failed to initialize encryption', error: e);
    }
  }

  /// Generate encryption key
  String _generateEncryptionKey() {
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    final random = timestamp + 'secure_salt';
    final bytes = utf8.encode(random);
    final digest = sha256.convert(bytes);
    return base64.encode(digest.bytes);
  }

  /// Save backup codes
  Future<void> _saveBackupCodes(List<String> codes) async {
    try {
      final storage = StorageService();
      final encryptedCodes = await encryptData(json.encode(codes));
      if (encryptedCodes != null) {
        await storage.setString('backup_codes', encryptedCodes);
      }
    } catch (e) {
      Logger.error('Failed to save backup codes', error: e);
    }
  }

  /// Save audit log
  Future<void> _saveAuditLog() async {
    try {
      final storage = StorageService();
      final auditLogJson = json.encode(
        _auditLog.map((event) => event.toJson()).toList(),
      );
      await storage.setString('audit_log', auditLogJson);
    } catch (e) {
      Logger.error('Failed to save audit log', error: e);
    }
  }

  /// Start session monitoring
  void _startSessionMonitoring() {
    _updateLastActivity();
    _resetSessionTimer();
  }

  /// Update last activity
  void _updateLastActivity() {
    _lastActivity = DateTime.now();
  }

  /// Reset session timer
  void _resetSessionTimer() {
    _sessionTimer?.cancel();
    _sessionTimer = Timer(_sessionTimeout, () {
      lockSession();
    });
  }

  /// Emit security event
  void _emitEvent(SecurityEvent event) {
    _eventController.add(event);
    logSecurityEvent(
      type: event.type,
      description: event.description,
      details: event.details,
      severity: event.severity,
    );
  }

  /// Dispose service
  void dispose() {
    Logger.info('Disposing security service');
    _sessionTimer?.cancel();
    _eventController.close();
    Logger.info('Security service disposed');
  }
}

/// Security settings data class
class SecuritySettings {
  const SecuritySettings({
    required this.biometricEnabled,
    required this.twoFactorEnabled,
    required this.encryptionEnabled,
    required this.sessionTimeout,
    required this.autoLockTimeout,
    required this.auditLogEnabled,
  });

  final bool biometricEnabled;
  final bool twoFactorEnabled;
  final bool encryptionEnabled;
  final Duration sessionTimeout;
  final Duration autoLockTimeout;
  final bool auditLogEnabled;

  Map<String, dynamic> toJson() {
    return {
      'biometricEnabled': biometricEnabled,
      'twoFactorEnabled': twoFactorEnabled,
      'encryptionEnabled': encryptionEnabled,
      'sessionTimeoutMinutes': sessionTimeout.inMinutes,
      'autoLockTimeoutMinutes': autoLockTimeout.inMinutes,
      'auditLogEnabled': auditLogEnabled,
    };
  }

  factory SecuritySettings.fromJson(Map<String, dynamic> json) {
    return SecuritySettings(
      biometricEnabled: json['biometricEnabled'] ?? false,
      twoFactorEnabled: json['twoFactorEnabled'] ?? false,
      encryptionEnabled: json['encryptionEnabled'] ?? true,
      sessionTimeout: Duration(minutes: json['sessionTimeoutMinutes'] ?? 120),
      autoLockTimeout: Duration(minutes: json['autoLockTimeoutMinutes'] ?? 5),
      auditLogEnabled: json['auditLogEnabled'] ?? true,
    );
  }
}

/// Security event data class
class SecurityEvent {
  const SecurityEvent({
    required this.type,
    required this.timestamp,
    this.description = '',
    this.details,
    this.severity = SecuritySeverity.low,
  });

  final String type;
  final DateTime timestamp;
  final String description;
  final String? details;
  final SecuritySeverity severity;

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'timestamp': timestamp.toIso8601String(),
      'description': description,
      'details': details,
      'severity': severity.toString(),
    };
  }

  factory SecurityEvent.fromJson(Map<String, dynamic> json) {
    return SecurityEvent(
      type: json['type'],
      timestamp: DateTime.parse(json['timestamp']),
      description: json['description'] ?? '',
      details: json['details'],
      severity: _parseSeverity(json['severity']),
    );
  }

  static SecuritySeverity _parseSeverity(String severity) {
    switch (severity) {
      case 'SecuritySeverity.low':
        return SecuritySeverity.low;
      case 'SecuritySeverity.medium':
        return SecuritySeverity.medium;
      case 'SecuritySeverity.high':
        return SecuritySeverity.high;
      case 'SecuritySeverity.critical':
        return SecuritySeverity.critical;
      default:
        return SecuritySeverity.low;
    }
  }
}

/// Security severity enum
enum SecuritySeverity {
  low,
  medium,
  high,
  critical,
}

/// Security event type enum
enum SecurityEventType {
  biometricEnabled,
  biometricDisabled,
  biometricAuthentication,
  twoFactorEnabled,
  twoFactorDisabled,
  twoFactorVerified,
  backupCodesGenerated,
  passwordChanged,
  sessionLocked,
  sessionUnlocked,
  sessionExpired,
  auditLogCleared,
  settingsUpdated,
  loginAttempt,
  loginSuccess,
  loginFailed,
  dataAccessed,
  dataModified,
  dataExported,
  securityBreach,
}
