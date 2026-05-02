import '../models/attendance_model.dart';

abstract class AttendanceRepository {
  Future<AttendanceModel> checkIn({
    required String userId,
    required double lat,
    required double lng,
  });

  Future<AttendanceModel> checkOut({
    required String userId,
    required double lat,
    required double lng,
  });

  Future<AttendanceModel?> getTodayAttendance(String userId);

  Future<List<AttendanceModel>> getHistory(String userId, {int page = 1});

  Future<List<TeamAttendanceModel>> getTeamAttendance(String managerId);
}
