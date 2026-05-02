import 'package:intl/intl.dart';
import '../constants/app_strings.dart';

/// Helper class for date and time formatting
class DateTimeHelper {
  /// Format DateTime to time string (hh:mm a)
  static String formatTime(DateTime dateTime) {
    return DateFormat('hh:mm a').format(dateTime);
  }

  /// Format DateTime to date string (yyyy-MM-dd)
  static String formatDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd').format(dateTime);
  }


  /// Get time difference in hours and minutes
  static String getTimeDifference(DateTime start, DateTime end) {
    final duration = end.difference(start);
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    return '$hours h $minutes m';
  }
}




