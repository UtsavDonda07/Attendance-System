import '../../models/attendance_model.dart';
import '../../repositories/attendance_repository.dart';

class GetTodayUseCase {
  final AttendanceRepository repository;

  GetTodayUseCase(this.repository);

  Future<AttendanceModel?> call(String userId) async {
    return await repository.getTodayAttendance(userId);
  }
}
