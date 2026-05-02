class AppConfig {
  /// Base URL for the API
  /// Update this to your local machine's IP address when testing on a physical device
  /// Example: 'http://192.168.1.10:3000/api'
  static const String baseUrl = 'https://attendance-tracker-utsav.loca.lt/api';

  /// Toggle this to true to enable manual coordinate entry and bypass GPS checks
  static const bool isDevMode = true;
}
