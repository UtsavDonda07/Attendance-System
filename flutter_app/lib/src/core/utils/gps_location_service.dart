import 'package:geolocator/geolocator.dart';

/// Exception thrown when location services are disabled
class LocationServiceDisabledException implements Exception {
  final String message = 'Location services are disabled';
}

/// Exception thrown when location permission is denied
class LocationPermissionDeniedException implements Exception {
  final String message = 'Location permission is denied';
}

/// Exception thrown when location permission is permanently denied
class LocationPermissionPermanentlyDeniedException implements Exception {
  final String message =
      'Location permission is permanently denied. Please enable it in app settings.';
}

/// Exception thrown when GPS fetch times out
class LocationTimeoutException implements Exception {
  final String message = 'GPS location fetch timed out. Please try again.';
}

/// Exception thrown when user is outside the geofence
class GeofenceViolationException implements Exception {
  final String message = 'You are too far from the office location';
}

/// Wrapper for GPS location with additional metadata
class LocationData {
  final double latitude;
  final double longitude;
  final double accuracy;
  final DateTime timestamp;

  LocationData({
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.timestamp,
  });

  @override
  String toString() =>
      'LocationData(lat: $latitude, lng: $longitude, accuracy: $accuracy, time: $timestamp)';
}

/// Service to handle GPS location fetching with error handling
class GpsLocationService {
  /// Fetch current location with timeout and error handling
  /// Throws [LocationServiceDisabledException] if services are disabled
  /// Throws [LocationPermissionDeniedException] if permission is denied
  /// Throws [LocationPermissionPermanentlyDeniedException] if permission is permanently denied
  /// Throws [LocationTimeoutException] if fetch times out
  static Future<LocationData> getCurrentLocation({
    Duration timeout = const Duration(seconds: 15),
  }) async {
    try {
      // Check if location services are enabled
      bool isLocationServiceEnabled =
          await Geolocator.isLocationServiceEnabled();
      if (!isLocationServiceEnabled) {
        // We can't force enable it, but we can throw and let UI handle it
        throw LocationServiceDisabledException();
      }

      // Check permission status
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw LocationPermissionDeniedException();
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw LocationPermissionPermanentlyDeniedException();
      }

      // Fetch location with timeout
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      ).timeout(timeout, onTimeout: () => throw LocationTimeoutException());

      return LocationData(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        timestamp: DateTime.now(),
      );
    } on LocationTimeoutException {
      rethrow;
    } on LocationServiceDisabledException {
      rethrow;
    } on LocationPermissionDeniedException {
      rethrow;
    } on LocationPermissionPermanentlyDeniedException {
      rethrow;
    } catch (e) {
      throw LocationTimeoutException();
    }
  }

  /// Open app settings for location permission
  static Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }

}
