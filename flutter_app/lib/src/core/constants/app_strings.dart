class AppStrings {
  // Common
  static const String appName = 'Attendance System';
  static const String login = 'Login';
  static const String logout = 'Logout';
  static const String retry = 'Retry';
  static const String error = 'Error';
  static const String pleaseWait = 'Please wait...';
  static const String cancel = 'Cancel';

  // Splash
  static const String splashSubTitle = 'GPS Check-In';

  // Employee Home
  static const String employeeHome = 'Employee Home';
  static const String checkedInSuccess = 'Checked In Successfully';
  static const String checkedOutSuccess = 'Checked Out Successfully';
  static const String welcome = 'Welcome, ';
  static const String todayStatus = 'Today\'s Status:';
  static const String resolvingGps = 'Resolving GPS...';
  static const String checkIn = 'Check In';
  static const String checkOut = 'Check Out';
  static const String attendanceHistory = 'Attendance History';
  static const String devModeEnabled = 'DEV MODE ENABLED';
  static const String manualLatitude = 'Manual Latitude';
  static const String manualLongitude = 'Manual Longitude';
  static const String latHint = 'e.g. 27.7172';
  static const String lngHint = 'e.g. 85.3240';

  // GPS Errors
  static const String gpsErrorPrefix = 'GPS Error: ';
  static const String locationDisabled = 'Location services are disabled. Please enable GPS.';
  static const String locationDenied = 'Location permission is denied. We need it to check-in.';
  static const String locationPermanentlyDenied = 'Location permission is permanently denied. Please enable it in settings.';
  static const String locationTimeout = 'GPS location fetch timed out. Please try again.';
  static const String actionEnable = 'Enable';
  static const String actionGrant = 'Grant';
  static const String actionSettings = 'Settings';
  static const String openSettings = 'Open Settings';
  static const String enableInSettings = '\n\nPlease enable it in app settings.';

  // History
  static const String noRecords = 'No Attendance Records';
  static const String notCheckedOut = 'Not checked out';
  static const String inProgress = 'In progress';
  static const String duration = 'Duration: ';

  // Dashboard
  static const String teamAttendance = 'Team Attendance';
  static const String unableToLoadTeam = 'Unable to load team attendance';
  static const String noTeamMembers = 'No Team Members';
  static const String noEmployeesFound = 'No employees found under your management';
  static const String notCheckedIn = 'Not Checked In';
  static const String employee = 'Employee';
  static const String present = 'Present';
  static const String absent = 'Absent';
  static const String checkedIn = 'Checked In';
  static const String checkedOut = 'Checked Out';

  // Permissions
  static const String locationPermission = 'Location Permission';
  static const String locationPermissionDesc = 'This app requires access to your location to verify your check-in and check-out data within the office geofence.';
  static const String allowAccess = 'Allow Access';
  static const String locationNeedMessage = 'We need your location to verify attendance.';
}
