import { Request, Response } from 'express';
import { AttendanceService } from '../services/attendance.service.js';

export class AttendanceController {
  static async getUsers(req: Request, res: Response) {
    try {
      const users = await AttendanceService.getAllUsers();
      res.json(users);
    } catch (error: any) {
      res.status(error.status || 500).json({ error: error.message || 'Internal server error' });
    }
  }

  static async checkIn(req: Request, res: Response) {
    try {
      const { user_id, lat, lng } = req.body;
      const result = await AttendanceService.checkIn(user_id, lat, lng);
      res.status(201).json(result);
    } catch (error: any) {
      res.status(error.status || 500).json({ error: error.message || 'Internal server error' });
    }
  }

  static async checkOut(req: Request, res: Response) {
    try {
      const { user_id, lat, lng } = req.body;
      const result = await AttendanceService.checkOut(user_id, lat, lng);
      res.json(result);
    } catch (error: any) {
      res.status(error.status || 500).json({ error: error.message || 'Internal server error' });
    }
  }

  static async getToday(req: Request, res: Response) {
    try {
      const userId = req.params.userId as string;
      const result = await AttendanceService.getTodayAttendance(userId);
      res.json(result);
    } catch (error: any) {
      res.status(error.status || 500).json({ error: error.message || 'Internal server error' });
    }
  }

  static async getHistory(req: Request, res: Response) {
    try {
      const userId = req.params.userId as string;
      const page = parseInt(req.query.page as string) || 1;
      const limit = parseInt(req.query.limit as string) || 10;
      const result = await AttendanceService.getHistory(userId, page, limit);
      res.json(result);
    } catch (error: any) {
      res.status(error.status || 500).json({ error: error.message || 'Internal server error' });
    }
  }

  static async getTeam(req: Request, res: Response) {
    try {
      const managerId = req.query.manager_id as string;
      if (!managerId) {
        return res.status(400).json({ error: 'manager_id is required' });
      }
      const result = await AttendanceService.getTeamAttendance(managerId);
      res.json(result);
    } catch (error: any) {
      res.status(error.status || 500).json({ error: error.message || 'Internal server error' });
    }
  }
}
