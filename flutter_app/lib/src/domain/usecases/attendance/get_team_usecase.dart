import '../../models/attendance_model.dart';
import '../../repositories/attendance_repository.dart';

class GetTeamUseCase {
  final AttendanceRepository repository;

  GetTeamUseCase(this.repository);

  Future<List<TeamAttendanceModel>> call(String managerId) async {
    return await repository.getTeamAttendance(managerId);
  }
}
