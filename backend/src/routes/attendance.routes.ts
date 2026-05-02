import { Router } from 'express';
import { AttendanceController } from '../controllers/attendance.controller.js';
import { validate } from '../middleware/validation.middleware.js';
import { checkInSchema } from '../schemas/attendance.schema.js';

const router = Router();

router.get('/office-location', AttendanceController.getOfficeLocation);
router.post('/check-in', validate(checkInSchema), AttendanceController.checkIn);
router.get('/status/:userId', AttendanceController.getStatus);
router.get('/history/:userId', AttendanceController.getHistory);

export default router;
