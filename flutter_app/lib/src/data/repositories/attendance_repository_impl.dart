import 'package:dio/dio.dart';

import '../../core/exceptions/app_exceptions.dart';
import '../../domain/models/attendance_model.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../data_sources/remote/api_service.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final ApiService apiService;

  AttendanceRepositoryImpl({required this.apiService});

  @override
  Future<AttendanceModel> checkIn({
    required String userId,
    required double lat,
    required double lng,
  }) async {
    try {
      final result = await apiService.postData(
        endpoint: '/attendance/check-in',
        data: {
          'user_id': userId,
          'lat': lat,
          'lng': lng,
          'timestamp': DateTime.now().toIso8601String(),
        },
        converter: (json) => AttendanceModel.fromJson(json),
      );
      
      if (result == null) {
        throw ServerException('Failed to check in: No data received from server');
      }
      
      return result;
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AttendanceModel> checkOut({
    required String userId,
    required double lat,
    required double lng,
  }) async {
    try {
      final result = await apiService.postData(
        endpoint: '/attendance/check-out',
        data: {
          'user_id': userId,
          'lat': lat,
          'lng': lng,
          'timestamp': DateTime.now().toIso8601String(),
        },
        converter: (json) => AttendanceModel.fromJson(json),
      );

      if (result == null) {
        throw ServerException('Failed to check out: No data received from server');
      }

      return result;
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AttendanceModel?> getTodayAttendance(String userId) async {
    try {
      return await apiService.getData(
        endpoint: '/attendance/today/$userId',
        converter: (json) => AttendanceModel.fromJson(json),
      );
    } catch (e) {
      // If no record found, the backend might return 404 or empty.
      if (e is DioException && e.response?.statusCode == 404) {
        return null;
      }
      throw _handleException(e);
    }
  }

  @override
  Future<List<AttendanceModel>> getHistory(String userId, {int page = 1}) async {
    try {
      final response = await apiService.getData(
        endpoint: '/attendance/history/$userId',
        queryParams: {'page': page, 'limit': 10},
        converter: (json) => json,
      );

      if (response != null && response['items'] is List) {
        return (response['items'] as List)
            .map((e) => AttendanceModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<List<TeamAttendanceModel>> getTeamAttendance(String managerId) async {
    try {
      return await apiService.getCollectionData(
        endpoint: '/attendance/team',
        queryParams: {'manager_id': managerId},
        converter: (json) => TeamAttendanceModel.fromJson(json),
      );
    } catch (e) {
      throw _handleException(e);
    }
  }

  /// Convert Dio exceptions to app-specific exceptions
  AppException _handleException(dynamic exception) {
    if (exception is DioException) {
      switch (exception.response?.statusCode) {
        case 422:
          return GeofenceException(
              exception.response?.data is Map 
                  ? exception.response?.data['message'] ?? 'You are outside the permitted area'
                  : 'You are outside the permitted area');
        case 409:
          return DuplicateCheckInException(
              exception.response?.data is Map
                  ? exception.response?.data['message'] ?? 'You have already checked in today'
                  : 'You have already checked in today');
        case 400:
          return InvalidOperationException(
              exception.response?.data is Map
                  ? exception.response?.data['message'] ?? 'Invalid operation'
                  : 'Invalid operation');
        case 401:
        case 403:
          return UnauthorizedException(
              exception.response?.data is Map
                  ? exception.response?.data['message'] ?? 'Unauthorized access'
                  : 'Unauthorized access');
        case 404:
          return NotFoundException(
              exception.response?.data is Map
                  ? exception.response?.data['message'] ?? 'Resource not found'
                  : 'Resource not found');
        case 500:
        case 502:
        case 503:
          return ServerException(
              exception.response?.data is Map
                  ? exception.response?.data['message'] ?? 'Server error'
                  : 'Server error');
        default:
          if (exception.type == DioExceptionType.connectionTimeout ||
              exception.type == DioExceptionType.receiveTimeout) {
            return NetworkException('Request timeout. Please try again.');
          } else if (exception.type == DioExceptionType.unknown) {
            return NetworkException(
                'Network error. Please check your connection.');
          }
          return NetworkException(
              exception.message ?? 'An unknown error occurred');
      }
    }
    return NetworkException(exception.toString());
  }
}
