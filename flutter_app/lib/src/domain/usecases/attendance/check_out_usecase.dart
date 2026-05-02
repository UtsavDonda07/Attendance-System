import '../../models/attendance_model.dart';
import '../../repositories/attendance_repository.dart';

class CheckOutUseCase {
  final AttendanceRepository repository;

  CheckOutUseCase(this.repository);

  Future<AttendanceModel> call({
    required String userId,
    required double lat,
    required double lng,
  }) async {
    return await repository.checkOut(userId: userId, lat: lat, lng: lng);
  }
}
