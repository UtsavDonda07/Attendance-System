import { Request, Response } from 'express';
import { AttendanceService } from '../services/attendance.service.js';
import { ApiError } from '../utils/api-response.js';
import { asyncHandler } from '../utils/async-handler.js';

export class AttendanceController {
  static getUsers = asyncHandler(async (req: Request, res: Response) => {
    return await AttendanceService.getAllUsers();
  });

  static checkIn = asyncHandler(async (req: Request, res: Response) => {
    const { user_id, lat, lng } = req.body;
    return await AttendanceService.checkIn(user_id, lat, lng);
  });

  static checkOut = asyncHandler(async (req: Request, res: Response) => {
    const { user_id, lat, lng } = req.body;
    return await AttendanceService.checkOut(user_id, lat, lng);
  });

  static getToday = asyncHandler(async (req: Request, res: Response) => {
    const userId = req.params.userId as string;
    return await AttendanceService.getTodayAttendance(userId);
  });

  static getHistory = asyncHandler(async (req: Request, res: Response) => {
    const userId = req.params.userId as string;
    const page = parseInt(req.query.page as string) || 1;
    const limit = parseInt(req.query.limit as string) || 10;
    return await AttendanceService.getHistory(userId, page, limit);
  });

  static getTeam = asyncHandler(async (req: Request, res: Response) => {
    const managerId = req.query.manager_id as string;
    if (!managerId) {
      throw new ApiError('manager_id is required', 400);
    }
    return await AttendanceService.getTeamAttendance(managerId);
  });
}
