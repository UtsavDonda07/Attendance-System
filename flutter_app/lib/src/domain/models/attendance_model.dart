import '../enum/attendance_status_enum.dart';

class AttendanceModel {
  final int? id;
  final String userId;
  final String date;
  final DateTime checkinTime;
  final DateTime? checkoutTime;
  final double checkinLat;
  final double checkinLng;
  final double? checkoutLat;
  final double? checkoutLng;
  final AttendanceStatusEnum status;

  AttendanceModel({
    this.id,
    required this.userId,
    required this.date,
    required this.checkinTime,
    this.checkoutTime,
    required this.checkinLat,
    required this.checkinLng,
    this.checkoutLat,
    this.checkoutLng,
    required this.status,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      id: json['id'] as int?,
      userId: json['userId'] as String,
      date: json['date'] as String,
      checkinTime: DateTime.parse(json['checkinTime'] as String),
      checkoutTime: json['checkoutTime'] != null
          ? DateTime.parse(json['checkoutTime'] as String)
          : null,
      checkinLat: (json['checkinLat'] as num).toDouble(),
      checkinLng: (json['checkinLng'] as num).toDouble(),
      checkoutLat: (json['checkoutLat'] as num?)?.toDouble(),
      checkoutLng: (json['checkoutLng'] as num?)?.toDouble(),
      status: AttendanceStatusEnum.fromString(json['status'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'date': date,
      'checkinTime': checkinTime.toIso8601String(),
      'checkoutTime': checkoutTime?.toIso8601String(),
      'checkinLat': checkinLat,
      'checkinLng': checkinLng,
      'checkoutLat': checkoutLat,
      'checkoutLng': checkoutLng,
      'status': status.value,
    };
  }

  bool get isCheckedOut => status == AttendanceStatusEnum.checkedOut;
}

class TeamAttendanceModel {
  final String id;
  final String name;
  final List<AttendanceModel> attendance;

  TeamAttendanceModel({
    required this.id,
    required this.name,
    required this.attendance,
  });

  factory TeamAttendanceModel.fromJson(Map<String, dynamic> json) {
    return TeamAttendanceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      attendance: json['attendance'] != null
          ? (json['attendance'] as List)
              .map((e) => AttendanceModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : [],
    );
  }

  AttendanceModel? get todayRecord => attendance.isNotEmpty ? attendance.first : null;
}
