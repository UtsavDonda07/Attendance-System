import '../../models/attendance_model.dart';
import '../../repositories/attendance_repository.dart';

class CheckInUseCase {
  final AttendanceRepository repository;

  CheckInUseCase(this.repository);

  Future<AttendanceModel> call({
    required String userId,
    required double lat,
    required double lng,
  }) async {
    return await repository.checkIn(userId: userId, lat: lat, lng: lng);
  }
}
