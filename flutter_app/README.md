# Attendance Flutter App

This is a premium, full-featured attendance tracking application built with Flutter, following Clean Architecture principles.

## 🚀 Implementation Plan

### 1. Architecture & State Management

- **Clean Architecture**: Separation into `data`, `domain`, and `presentation` layers.
- **State Management**: BLoC.
- **Dependency Injection**: [GetIt].

### 2. Core Features to Implement

- **User Selection (Login)**:
  - Fetch seeded users from `GET /users`.
  - Select user and save `userId` and `role` to `SharedPreferences`.
  - Role-based navigation (Manager vs Employee).
- **GPS Check-In/Out (Employee)**:
  - Real-time GPS coordinate fetching using `geolocator`.
  - Geofence validation (handled server-side, UI handles 422 errors).
  - Status tracking (Not checked in, Present, Checked out).
- **Attendance History (Employee)**:
  - Paginated list of past records.
  - Status chips and time formatting.
- **Team Dashboard (Manager)**:
  - List of all employees and their today's status.
  - Pull-to-refresh integration.

### 3. Tech Stack & Packages

- `dio`: For API communication.
- `geolocator`: For fetching device GPS coordinates.
- `shared_preferences`: For local persistence of session.
- `intl`: For date and time formatting.
- `flutter_bloc`: For state management.
- `get_it`: For dependency injection.

### 4. Error Handling Strategy

- **Geofence Error (422)**: Show "Outside permitted area" message.
- **Duplicate Check-in (409)**: Show "Already checked in today" message.
- **GPS Permissions**:
  - Handle `denied` and `deniedForever` states.
  - Provide "Open Settings" button.
- **Timeout**: 15-second timeout for GPS resolution.

---

## 🛠️ Project Structure

```text
lib/
├── core/               # App-wide constants, themes, and network clients
├── features/
│   ├── auth/           # User picker and session management
│   ├── attendance/     # Check-in, History, and Manager Dashboard
│   │   ├── data/       # Repositories and Data Sources
│   │   ├── domain/     # Models and Use Cases
│   │   └── presentation/ # Widgets, Screens, and Controllers
└── main.dart
```

## ⚙️ Configuration

- **API Base URL**: Configurable in `lib/core/constants/api_constants.dart`.
- **Geofence**: 500m radius around New Delhi (28.6139, 77.2090).
