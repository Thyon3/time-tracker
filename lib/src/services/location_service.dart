import 'package:geolocator/geolocator.dart';
import 'package:time_tracker/src/utils/logger.dart';
import 'package:time_tracker/src/utils/permission_utils.dart';

/// Location service for geolocation functionality
class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  Position? _currentPosition;
  Stream<Position>? _positionStream;

  /// Initialize location service
  Future<void> initialize() async {
    try {
      // Check location permissions
      final hasPermission = await PermissionUtils.requestLocationPermission();
      if (!hasPermission) {
        Logger.warning('Location permission denied');
        return;
      }

      // Check if location services are enabled
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Logger.warning('Location services are disabled');
        return;
      }

      Logger.info('Location service initialized');
    } catch (e) {
      Logger.error('Failed to initialize location service', error: e);
    }
  }

  /// Get current position
  Future<Position?> getCurrentPosition({
    LocationAccuracy desiredAccuracy = LocationAccuracy.high,
    Duration? timeout,
  }) async {
    try {
      final hasPermission = await PermissionUtils.checkLocationPermission();
      if (!hasPermission) {
        Logger.warning('Location permission not granted');
        return null;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: desiredAccuracy,
        timeLimit: timeout ?? const Duration(seconds: 10),
      );

      _currentPosition = position;
      Logger.info('Current position: ${position.latitude}, ${position.longitude}');
      return position;
    } catch (e) {
      Logger.error('Failed to get current position', error: e);
      return null;
    }
  }

  /// Start location updates
  Stream<Position> getPositionStream({
    LocationSettings? locationSettings,
  }) {
    try {
      _positionStream = Geolocator.getPositionStream(
        locationSettings: locationSettings ?? const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10, // Update every 10 meters
        ),
      );

      _positionStream!.listen(
        (position) {
          _currentPosition = position;
          Logger.debug('Position updated: ${position.latitude}, ${position.longitude}');
        },
        onError: (error) {
          Logger.error('Position stream error', error: error);
        },
      );

      Logger.info('Position stream started');
      return _positionStream!;
    } catch (e) {
      Logger.error('Failed to start position stream', error: e);
      return Stream.error(e);
    }
  }

  /// Stop location updates
  void stopPositionStream() {
    try {
      _positionStream = null;
      Logger.info('Position stream stopped');
    } catch (e) {
      Logger.error('Failed to stop position stream', error: e);
    }
  }

  /// Get last known position
  Position? get currentPosition => _currentPosition;

  /// Calculate distance between two points
  double calculateDistance(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    try {
      return Geolocator.distanceBetween(
        startLatitude,
        startLongitude,
        endLatitude,
        endLongitude,
      );
    } catch (e) {
      Logger.error('Failed to calculate distance', error: e);
      return 0.0;
    }
  }

  /// Check if location services are enabled
  Future<bool> isLocationServiceEnabled() async {
    try {
      return await Geolocator.isLocationServiceEnabled();
    } catch (e) {
      Logger.error('Failed to check location service status', error: e);
      return false;
    }
  }

  /// Open location settings
  Future<bool> openLocationSettings() async {
    try {
      return await Geolocator.openLocationSettings();
    } catch (e) {
      Logger.error('Failed to open location settings', error: e);
      return false;
    }
  }

  /// Open app settings
  Future<bool> openAppSettings() async {
    try {
      return await Geolocator.openAppSettings();
    } catch (e) {
      Logger.error('Failed to open app settings', error: e);
      return false;
    }
  }

  /// Get location accuracy level
  String getAccuracyDescription(LocationAccuracy accuracy) {
    switch (accuracy) {
      case LocationAccuracy.low:
        return 'Low (500m+)';
      case LocationAccuracy.medium:
        return 'Medium (100-500m)';
      case LocationAccuracy.high:
        return 'High (10-100m)';
      case LocationAccuracy.best:
        return 'Best (0-10m)';
      case LocationAccuracy.bestForNavigation:
        return 'Best for Navigation (0-5m)';
      case LocationAccuracy.reduced:
        return 'Reduced (1km)';
      default:
        return 'Unknown';
    }
  }

  /// Get location permission status
  Future<LocationPermission> getLocationPermission() async {
    try {
      return await Geolocator.checkPermission();
    } catch (e) {
      Logger.error('Failed to check location permission', error: e);
      return LocationPermission.denied;
    }
  }

  /// Request location permission
  Future<LocationPermission> requestLocationPermission() async {
    try {
      return await Geolocator.requestPermission();
    } catch (e) {
      Logger.error('Failed to request location permission', error: e);
      return LocationPermission.denied;
    }
  }

  /// Get human-readable permission status
  String getPermissionStatusDescription(LocationPermission permission) {
    switch (permission) {
      case LocationPermission.always:
        return 'Always allowed';
      case LocationPermission.whileInUse:
        return 'Allowed while in use';
      case LocationPermission.denied:
        return 'Denied';
      case LocationPermission.deniedForever:
        return 'Denied forever';
      case LocationPermission.unableToDetermine:
        return 'Unable to determine';
      default:
        return 'Unknown';
    }
  }

  /// Check if location is within a radius
  bool isWithinRadius(
    double centerLatitude,
    double centerLongitude,
    double targetLatitude,
    double targetLongitude,
    double radiusInMeters,
  ) {
    final distance = calculateDistance(
      centerLatitude,
      centerLongitude,
      targetLatitude,
      targetLongitude,
    );
    return distance <= radiusInMeters;
  }

  /// Format coordinates as string
  String formatCoordinates(double latitude, double longitude) {
    return '${latitude.toStringAsFixed(6)}, ${longitude.toStringAsFixed(6)}';
  }

  /// Format distance as human readable string
  String formatDistance(double distanceInMeters) {
    if (distanceInMeters < 1000) {
      return '${distanceInMeters.round()}m';
    } else {
      final km = distanceInMeters / 1000;
      return '${km.toStringAsFixed(1)}km';
    }
  }

  /// Get location status summary
  Future<Map<String, dynamic>> getLocationStatus() async {
    try {
      final serviceEnabled = await isLocationServiceEnabled();
      final permission = await getLocationPermission();
      final currentPosition = _currentPosition;

      return {
        'serviceEnabled': serviceEnabled,
        'permission': getPermissionStatusDescription(permission),
        'currentPosition': currentPosition != null
            ? formatCoordinates(currentPosition.latitude, currentPosition.longitude)
            : null,
        'accuracy': currentPosition != null
            ? getAccuracyDescription(currentPosition.accuracy)
            : null,
        'timestamp': currentPosition?.timestamp.toIso8601String(),
      };
    } catch (e) {
      Logger.error('Failed to get location status', error: e);
      return {};
    }
  }

  /// Dispose location service
  void dispose() {
    stopPositionStream();
    Logger.info('Location service disposed');
  }
}
