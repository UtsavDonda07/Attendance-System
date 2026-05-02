# Attendance Module Backend

This is a Node.js (Express) + Prisma (SQLite) backend for the Mini Attendance + GPS Check-In Module.

## 🚀 Features
- **GPS Geofencing**: Server-side validation of coordinates against office location.
- **Role-Based Logic**: Separate views and permissions for Employees and Managers.
- **Business Rules**: Prevents duplicate check-ins and enforces check-in before check-out.
- **Persistence**: SQLite database with Prisma ORM.

## 🛠️ Setup Instructions

### 1. Prerequisites
- Node.js (v18 or higher)
- npm

### 2. Installation
```bash
cd backend
npm install
```

### 3. Database Initialization & Seeding
This will create the SQLite database, apply the schema, and insert the demo users (Rahul, Priya, Amit).
```bash
npx prisma db push --force-reset
npx tsx prisma/seed.ts
```

### 4. Running the Server
```bash
npm run dev
```
The server will start at `http://localhost:3000`.

---

## 📡 API Documentation

### Base URL: `http://localhost:3000/api`

### 1. Users
#### `GET /users`
Returns a list of all seeded users for the login selector.
- **Response**: `200 OK`
```json
[
  {
    "id": "7ca62453-c37e-45d0-9271-2eb1d258b68d",
    "name": "Rahul Sharma",
    "email": "rahul@demo.com",
    "role": "employee"
  }
]
```

### 2. Attendance

#### `POST /attendance/check-in`
Records a new check-in for the day.
- **Body**:
```json
{
  "user_id": "UUID_STRING",
  "lat": 28.6139,
  "lng": 77.2090
}
```
- **Success Response**: `201 Created`
- **Error Responses**:
    - `422`: Out of geofence radius (500m).
    - `409`: Already checked in today.
    - `400`: Validation error (missing fields).

#### `POST /attendance/check-out`
Records check-out for the current day's attendance.
- **Body**: Same as check-in (`user_id`, `lat`, `lng`).
- **Success Response**: `200 OK`
- **Error Responses**:
    - `400`: Must check in before checking out.
    - `422`: Out of geofence radius.

#### `GET /attendance/today/:userId`
Fetches the current day's attendance status for a specific user.
- **Response**: `200 OK`
```json
{
  "id": 1,
  "userId": "...",
  "date": "2026-05-02",
  "checkinTime": "...",
  "checkoutTime": null,
  "status": "present"
}
```

#### `GET /attendance/history/:userId`
Returns paginated attendance history for the employee.
- **Query Params**: `page` (default: 1), `limit` (default: 10)
- **Response**: `200 OK`
```json
{
  "total": 15,
  "page": 1,
  "items": [...]
}
```

#### `GET /attendance/team`
Returns today's attendance for all employees (Manager only).
- **Query Params**: `manager_id` (required)
- **Response**: `200 OK`
```json
[
  {
    "id": "employee_id",
    "name": "Rahul Sharma",
    "attendance": [{ "status": "present", "checkinTime": "..." }]
  }
]
```

---

## 📍 Geofence Configuration
- **Office Location**: New Delhi (`28.6139, 77.2090`)
- **Allowed Radius**: 500 meters
- **Logic**: Implemented using the Haversine formula in `src/utils/distance.ts`.

## 📂 Folder Structure
```text
backend/
├── prisma/
│   ├── schema.prisma   # Database models
│   └── seed.ts         # User seed script
├── src/
│   ├── controllers/    # Request handlers
│   ├── routes/         # API route definitions
│   ├── services/       # Business logic & DB access
│   ├── middleware/     # Validation & Auth
│   ├── utils/          # Helpers (Geofence)
│   └── index.ts        # Server entry point
└── .env                # Environment variables
```
