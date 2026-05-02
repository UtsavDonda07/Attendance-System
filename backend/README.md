# Attendance Backend

Node.js + Express + Prisma (SQLite) backend for the Attendance + GPS Check-In Module.

## Prerequisites
- Node.js 18+
- npm

## Setup
1. `cd backend`
2. `npm install`
3. `npx prisma migrate dev --name init`

## Running
```bash
npm run dev
```

## API Endpoints

### 1. GET /api/office-location
Returns the mock office coordinates and required radius.
**Response:**
```json
{
  "latitude": 12.9716,
  "longitude": 77.5946,
  "radius": 100
}
```

### 2. POST /api/check-in
Submits a check-in request with GPS coordinates.
**Body:**
```json
{
  "userId": "user123",
  "latitude": 12.9717,
  "longitude": 77.5947
}
```

### 3. GET /api/status/:userId
Checks if the user has already successfully checked in today.

### 4. GET /api/attendance/:userId
Returns the attendance history for the specified user.
