import '../../core/constants/app_strings.dart';

enum AttendanceStatusEnum {
  present(displayName: AppStrings.checkedIn, value: "present"),
  absent(displayName: AppStrings.absent, value: "absent"),
  checkedOut(displayName: AppStrings.checkedOut, value: "checked_out");

  final String displayName;
  final String value;

  const AttendanceStatusEnum({required this.displayName, required this.value});

  static AttendanceStatusEnum fromString(String status) {
    final lowerStatus = status.toLowerCase();
    return AttendanceStatusEnum.values.firstWhere(
      (e) => e.value == lowerStatus || e.name == lowerStatus || lowerStatus == 'checked-out',
      orElse: () => AttendanceStatusEnum.absent,
    );
  }

  // To support the old "Present" vs "Checked In" distinction if needed
  String get historyLabel {
    if (this == AttendanceStatusEnum.present) return AppStrings.present;
    return displayName;
  }
}
