enum AttendanceStatusEnum {
  present,
  absent,
  checkedOut;

  static AttendanceStatusEnum fromString(String status) {
    switch (status.toLowerCase()) {
      case 'present':
        return AttendanceStatusEnum.present;
      case 'absent':
        return AttendanceStatusEnum.absent;
      case 'checked_out':
        return AttendanceStatusEnum.checkedOut;
      default:
        return AttendanceStatusEnum.absent;
    }
  }

  String get value {
    if (this == AttendanceStatusEnum.checkedOut) return 'checked_out';
    return name;
  }

  String get label {
    switch (this) {
      case AttendanceStatusEnum.present:
        return 'Present';
      case AttendanceStatusEnum.absent:
        return 'Absent';
      case AttendanceStatusEnum.checkedOut:
        return 'Checked Out';
    }
  }
}
