import '../../models/attendance_model.dart';
import '../../repositories/attendance_repository.dart';

class GetHistoryUseCase {
  final AttendanceRepository repository;

  GetHistoryUseCase(this.repository);

  Future<List<AttendanceModel>> call(String userId, {int page = 1}) {
    return repository.getHistory(userId, page: page);
  }
}
