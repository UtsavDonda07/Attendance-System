import { Router } from 'express';
import { AttendanceController } from '../controllers/attendance.controller.js';
import { validate } from '../middleware/validation.middleware.js';
import { checkInSchema } from '../schemas/attendance.schema.js';

const router = Router();

// Users
router.get('/users', AttendanceController.getUsers);

// Attendance
router.post('/attendance/check-in', validate(checkInSchema), AttendanceController.checkIn);
router.post('/attendance/check-out', validate(checkInSchema), AttendanceController.checkOut);
router.get('/attendance/today/:userId', AttendanceController.getToday);
router.get('/attendance/history/:userId', AttendanceController.getHistory);
router.get('/attendance/team', AttendanceController.getTeam);

export default router;
