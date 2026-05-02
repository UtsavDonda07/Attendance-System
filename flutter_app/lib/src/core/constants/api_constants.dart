import '../config/app_config.dart';

/// API Constants for the attendance application
class ApiConstants {
  /// Base URL for the API - Update this for production/different environments
  static const String baseUrl = AppConfig.baseUrl;

  /// Geofence configuration
  static const double geofenceLatitude = 28.6139; // New Delhi
  static const double geofenceLongitude = 77.2090; // New Delhi
  static const double geofenceRadiusMeters = 500; // 500 meters

  /// For development testing without actual location, increase to 10000
  static const bool useDevMode = false; // Set to true for testing without GPS constraints

  /// API Endpoints
  static const String usersEndpoint = '/users';
  static const String checkInEndpoint = '/attendance/check-in';
  static const String checkOutEndpoint = '/attendance/check-out';
  static const String todayAttendanceEndpoint = '/attendance/today';
  static const String historyAttendanceEndpoint = '/attendance/history';
  static const String teamAttendanceEndpoint = '/attendance/team';
}

/// Storage Keys for SharedPreferences
class StorageKeys {
  static const String userId = 'user_id';
  static const String userRole = 'user_role';
  static const String userName = 'user_name';
}

