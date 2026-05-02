/// Base exception class for the application
abstract class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

/// Network-related exception
class NetworkException extends AppException {
  const NetworkException(super.message);
}

/// Server-side validation error (422)
class GeofenceException extends AppException {
  const GeofenceException(super.message);
}

/// Duplicate check-in error (409)
class DuplicateCheckInException extends AppException {
  const DuplicateCheckInException(super.message);
}

/// Invalid operation error (400)
class InvalidOperationException extends AppException {
  const InvalidOperationException(super.message);
}

/// Server error (5xx)
class ServerException extends AppException {
  const ServerException(super.message);
}

/// Unauthorized error (401/403)
class UnauthorizedException extends AppException {
  const UnauthorizedException(super.message);
}

/// Parse error when handling API response
class ParseException extends AppException {
  const ParseException(super.message);
}

/// Not found error (404)
class NotFoundException extends AppException {
  const NotFoundException(super.message);
}

