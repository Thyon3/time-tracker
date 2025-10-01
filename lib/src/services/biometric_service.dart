import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:time_tracker/src/utils/logger.dart';

/// Biometric authentication service
class BiometricService {
  static final BiometricService _instance = BiometricService._internal();
  factory BiometricService() => _instance;
  BiometricService._internal();

  final LocalAuthentication _auth = LocalAuthentication();
  bool _isDeviceSupported = false;

  /// Initialize biometric service
  Future<void> initialize() async {
    try {
      _isDeviceSupported = await _auth.isDeviceSupported();
      Logger.info('Biometric service initialized. Supported: $_isDeviceSupported');
    } catch (e) {
      Logger.error('Failed to initialize biometric service', error: e);
      _isDeviceSupported = false;
    }
  }

  /// Check if device supports biometrics
  bool get isSupported => _isDeviceSupported;

  /// Check if biometrics are available
  Future<bool> isBiometricAvailable() async {
    if (!_isDeviceSupported) return false;
    
    try {
      return await _auth.canCheckBiometrics && await _auth.isDeviceSupported();
    } catch (e) {
      Logger.error('Failed to check biometric availability', error: e);
      return false;
    }
  }

  /// Get available biometric types
  Future<List<BiometricType>> getAvailableBiometrics() async {
    if (!_isDeviceSupported) return [];
    
    try {
      return await _auth.getAvailableBiometrics();
    } catch (e) {
      Logger.error('Failed to get available biometrics', error: e);
      return [];
    }
  }

  /// Authenticate with biometrics
  Future<bool> authenticate({
    String reason = 'Authenticate to access Time Tracker',
    bool useErrorDialogs = true,
    bool stickyAuth = false,
    BiometricType? biometricType,
  }) async {
    if (!_isDeviceSupported) {
      Logger.warning('Biometric authentication not supported');
      return false;
    }

    try {
      final result = await _auth.authenticate(
        localizedReason: reason,
        options: AuthenticationOptions(
          useErrorDialogs: useErrorDialogs,
          stickyAuth: stickyAuth,
          biometricOnly: biometricType != null,
        ),
      );
      
      Logger.info('Biometric authentication result: $result');
      return result;
    } on PlatformException catch (e) {
      Logger.error('Biometric authentication failed', error: e);
      
      switch (e.code) {
        case 'NotAvailable':
          Logger.warning('Biometric authentication not available');
          break;
        case 'NotEnrolled':
          Logger.warning('No biometrics enrolled on this device');
          break;
        case 'LockedOut':
        case 'PermanentlyLockedOut':
          Logger.warning('Biometric authentication locked out');
          break;
        case 'OtherOperatingSystem':
          Logger.warning('Biometric authentication not supported on this OS');
          break;
        default:
          Logger.error('Unknown biometric authentication error: ${e.code}');
      }
      
      return false;
    } catch (e) {
      Logger.error('Unexpected biometric authentication error', error: e);
      return false;
    }
  }

  /// Check if device has fingerprint sensor
  Future<bool> hasFingerprint() async {
    final availableBiometrics = await getAvailableBiometrics();
    return availableBiometrics.contains(BiometricType.fingerprint);
  }

  /// Check if device has face recognition
  Future<bool> hasFace() async {
    final availableBiometrics = await getAvailableBiometrics();
    return availableBiometrics.contains(BiometricType.face);
  }

  /// Check if device has iris recognition
  Future<bool> hasIris() async {
    final availableBiometrics = await getAvailableBiometrics();
    return availableBiometrics.contains(BiometricType.iris);
  }

  /// Get biometric type name
  String getBiometricTypeName(BiometricType type) {
    switch (type) {
      case BiometricType.fingerprint:
        return 'Fingerprint';
      case BiometricType.face:
        return 'Face ID';
      case BiometricType.iris:
        return 'Iris Scanner';
      case BiometricType.strong:
        return 'Strong Biometric';
      case BiometricType.weak:
        return 'Weak Biometric';
      default:
        return 'Unknown';
    }
  }

  /// Get human-readable biometric status
  Future<String> getBiometricStatus() async {
    if (!_isDeviceSupported) {
      return 'Biometric authentication not supported';
    }

    final availableBiometrics = await getAvailableBiometrics();
    if (availableBiometrics.isEmpty) {
      return 'No biometrics available';
    }

    final types = availableBiometrics.map(getBiometricTypeName).join(', ');
    return 'Available: $types';
  }

  /// Stop authentication
  Future<void> stopAuthentication() async {
    try {
      await _auth.stopAuthentication();
      Logger.info('Biometric authentication stopped');
    } catch (e) {
      Logger.error('Failed to stop biometric authentication', error: e);
    }
  }

  /// Check if authentication is in progress
  Future<bool> isAuthenticationInProgress() async {
    try {
      // Note: LocalAuth doesn't provide a direct way to check this
      // This is a placeholder for implementation
      return false;
    } catch (e) {
      Logger.error('Failed to check authentication progress', error: e);
      return false;
    }
  }

  /// Authenticate with specific biometric type
  Future<bool> authenticateWithFingerprint({
    String reason = 'Authenticate with fingerprint',
  }) async {
    return await authenticate(
      reason: reason,
      biometricType: BiometricType.fingerprint,
    );
  }

  /// Authenticate with face recognition
  Future<bool> authenticateWithFace({
    String reason = 'Authenticate with Face ID',
  }) async {
    return await authenticate(
      reason: reason,
      biometricType: BiometricType.face,
    );
  }

  /// Check if biometric authentication is enabled in settings
  Future<bool> isBiometricEnabled() async {
    // TODO: Implement checking from app settings
    return false;
  }

  /// Enable biometric authentication in settings
  Future<bool> enableBiometric() async {
    try {
      // Test if biometric authentication works
      final result = await authenticate(
        reason: 'Enable biometric authentication',
      );
      
      if (result) {
        // TODO: Save biometric enabled setting
        Logger.info('Biometric authentication enabled');
        return true;
      }
      
      return false;
    } catch (e) {
      Logger.error('Failed to enable biometric authentication', error: e);
      return false;
    }
  }

  /// Disable biometric authentication in settings
  Future<bool> disableBiometric() async {
    try {
      // TODO: Save biometric disabled setting
      Logger.info('Biometric authentication disabled');
      return true;
    } catch (e) {
      Logger.error('Failed to disable biometric authentication', error: e);
      return false;
    }
  }
}
