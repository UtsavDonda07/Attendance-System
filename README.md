# GPS Attendance Tracking System

A full-stack attendance management system featuring a Node.js/Express backend and a Flutter mobile application. The system uses GPS geofencing to verify employee check-ins and check-outs within a specific office radius.

---

## ⚡ Quick Start (Server Setup)

To start the system with a **permanent public URL**, follow these steps:

1. **In Terminal 1 (Start Backend)**:
   ```bash
   cd backend
   npm install
   npx prisma db push
   npx tsx prisma/seed.ts
   npm run dev
   ```

2. **In Terminal 2 (Start Permanent Tunnel)**:
   ```bash
   npx localtunnel --port 3000 --subdomain attendance-tracker-utsav
   ```

**The system will be live at**: `https://attendance-tracker-utsav.loca.lt/api`

---

## 🛠 Prerequisites

Ensure you have the following installed on your local machine:
- **Flutter**: `v3.10.0` or higher
- **Node.js**: `v18.0.0` or higher
- **Database**: SQLite (managed via Prisma)
- **Git**: For version control

---

## 🚀 Backend Setup (Node.js & Prisma)

1. **Navigate to the backend directory**:
   ```bash
   cd backend
   ```

2. **Install dependencies**:
   ```bash
   npm install
   ```

3. **Initialize the Database**:
   Since the project uses SQLite, you need to push the schema and create the database file:
   ```bash
   npx prisma db push
   ```

4. **Seed Initial Data**:
   Populate the database with initial users (Managers and Employees) for testing:
   ```bash
   npx tsx prisma/seed.ts
   ```

5. **Run the Server**:
   ```bash
   npm run dev
   ```
   The backend will start at `http://localhost:3000`.

---

## 📱 Mobile App Setup (Flutter)

1. **Navigate to the flutter_app directory**:
   ```bash
   cd flutter_app
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Configure API Base URL**:
   Open the configuration file located at:
   `lib/src/core/config/app_config.dart`
   
   Update the `baseUrl` to match your backend address.

   **Option A: Local Testing (Same Wi-Fi)**
   - Find your IP using `ipconfig` (Windows) and update `baseUrl`:
     `static const String baseUrl = 'http://YOUR_IP:3000/api';`

   **Option B: Public Access (For Reviewers/External Testing)**
   - We use `localtunnel` with a **fixed subdomain** to create a permanent public URL:
     ```bash
     npx localtunnel --port 3000 --subdomain attendance-tracker-utsav
     ```
   - The app is hardcoded to: `https://attendance-tracker-utsav.loca.lt/api`
   - *Note: The app is pre-configured with a `Bypass-Tunnel-Reminder` header to ensure seamless communication through the tunnel.*

4. **Build APK for Submission**:
   ```bash
   cd flutter_app
   flutter build apk --release
   ```
   The generated APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.

5. **Run the Application (Development)**:
   ```bash
   flutter run
   ```

---

## 📍 Testing Geofence

The system validates attendance based on a **500-meter radius** from the office location.

### How to change Office Coordinates:
1. **Backend**: Edit `backend/src/utils/distance.ts` and update the `OFFICE_LOCATION` constant.
2. **Frontend**: Edit `lib/src/core/constants/api_constants.dart` and update `geofenceLatitude` and `geofenceLongitude`.

### Dev Mode (Testing without GPS):
In `lib/src/core/config/app_config.dart`, set `isDevMode = true`. This enables a manual coordinate entry field on the Home Screen so you can test geofence errors without physically moving.

---

## 🔍 Implementation Highlights
- **Standardized API**: Implemented a robust `ApiResponse` utility for consistent success/fail structures.
- **Logical Validation**: Backend validates attendance status (e.g., "Already checked in") *before* checking GPS location for better UX.
- **Clean Logging**: Minimalist backend terminal logs for 4xx validation errors, preserving stack traces only for 500 server errors.
- **Reusable Components**: Built a custom `ErrorView` in Flutter with an optional retry mechanism for transient failures.

---

## ⚠️ Limitations & Future Improvements
- **Database**: Currently using SQLite for development ease; would migrate to PostgreSQL/MongoDB for production scalability.
- **Authentication**: Uses simple session management; would implement JWT with Refresh Tokens in a production environment.
- **Notifications**: Real-time push notifications for managers when employees check in/out could be added via Firebase.
- **Offline Mode**: Local caching of attendance records when internet is unavailable could be implemented using Hive or Sembast.
