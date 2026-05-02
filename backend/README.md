# Attendance System API Documentation

## API Endpoints

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `/health` | Server health check |
| `GET` | `/api/users` | List all employees and managers |
| `POST` | `/api/attendance/check-in` | Record employee check-in (requires lat/lng) |
| `POST` | `/api/attendance/check-out` | Record employee check-out (requires lat/lng) |
| `GET` | `/api/attendance/today/:userId` | Get today's attendance status for a specific user |
| `GET` | `/api/attendance/history/:userId` | Get paginated attendance history for a user |
| `GET` | `/api/attendance/team` | Get today's attendance for all team members (Manager only) |

---

## Response Structure

### Success
```json
{
  "status": "success",
  "data": { ... },
  "error": null
}
```

### Failure
```json
{
  "status": "fail",
  "data": null,
  "error": "Error message description"
}
```
