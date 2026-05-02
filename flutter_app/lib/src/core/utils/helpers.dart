import 'package:intl/intl.dart';
import '../constants/app_strings.dart';

/// Helper class for date and time formatting
class DateTimeHelper {
  /// Format DateTime to time string (HH:mm)
  static String formatTime(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }

  /// Format DateTime to date string (yyyy-MM-dd)
  static String formatDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd').format(dateTime);
  }

  /// Format DateTime to full datetime string
  static String formatFullDateTime(DateTime dateTime) {
    return DateFormat('dd MMM, yyyy HH:mm').format(dateTime);
  }

  /// Format DateTime to short datetime (dd MMM HH:mm)
  static String formatShortDateTime(DateTime dateTime) {
    return DateFormat('dd MMM HH:mm').format(dateTime);
  }

  /// Check if two dates are the same day
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  /// Get time difference in hours and minutes
  static String getTimeDifference(DateTime start, DateTime end) {
    final duration = end.difference(start);
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    return '$hours h $minutes m';
  }
}

/// Helper class for status chips and badges
class StatusHelper {
  static String getStatusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'present':
        return AppStrings.present;
      case 'absent':
        return AppStrings.absent;
      case 'checked_out':
      case 'checked-out':
        return AppStrings.checkedOut;
      default:
        return status;
    }
  }

  static String getCheckinStatus(String? status) {
    if (status == null) return AppStrings.notCheckedIn;
    switch (status.toLowerCase()) {
      case 'present':
        return AppStrings.checkedIn;
      case 'checked_out':
      case 'checked-out':
        return AppStrings.checkedOut;
      default:
        return status;
    }
  }
}

/// Helper class for distance formatting
class DistanceHelper {
  static String formatDistance(double meters) {
    if (meters < 1000) {
      return '${meters.toStringAsFixed(0)} m';
    }
    return '${(meters / 1000).toStringAsFixed(2)} km';
  }
}

