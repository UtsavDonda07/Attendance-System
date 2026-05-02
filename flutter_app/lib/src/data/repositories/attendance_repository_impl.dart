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
    final result = await apiService.postData(
      endpoint: '/attendance/check-in',
      data: {
        'user_id': userId,
        'lat': lat,
        'lng': lng,
      },
      converter: (json) => AttendanceModel.fromJson(json),
    );
    
    if (result == null) {
      throw const ServerException('Failed to check in: No data received from server');
    }
    
    return result;
  }

  @override
  Future<AttendanceModel> checkOut({
    required String userId,
    required double lat,
    required double lng,
  }) async {
    final result = await apiService.postData(
      endpoint: '/attendance/check-out',
      data: {
        'user_id': userId,
        'lat': lat,
        'lng': lng,
      },
      converter: (json) => AttendanceModel.fromJson(json),
    );

    if (result == null) {
      throw const ServerException('Failed to check out: No data received from server');
    }

    return result;
  }

  @override
  Future<AttendanceModel?> getTodayAttendance(String userId) async {
    try {
      return await apiService.getData(
        endpoint: '/attendance/today/$userId',
        converter: (json) => AttendanceModel.fromJson(json),
      );
    } on NotFoundException {
      return null;
    }
  }

  @override
  Future<List<AttendanceModel>> getHistory(String userId, {int page = 1}) async {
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
  }

  @override
  Future<List<TeamAttendanceModel>> getTeamAttendance(String managerId) async {
    return await apiService.getCollectionData(
      endpoint: '/attendance/team',
      queryParams: {'manager_id': managerId},
      converter: (json) => TeamAttendanceModel.fromJson(json),
    );
  }
}
