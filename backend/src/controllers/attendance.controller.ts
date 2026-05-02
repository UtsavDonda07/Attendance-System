import { Request, Response } from 'express';
import { AttendanceService } from '../services/attendance.service.js';

export class AttendanceController {
  static async checkIn(req: Request, res: Response) {
    try {
      const { userId, latitude, longitude } = req.body;
      const result = await AttendanceService.checkIn(userId, latitude, longitude);
      res.status(201).json(result);
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Internal server error' });
    }
  }

  static async getStatus(req: Request, res: Response) {
    try {
      const userId = req.params.userId as string;
      const result = await AttendanceService.getTodayStatus(userId);
      res.json(result);
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Internal server error' });
    }
  }

  static async getHistory(req: Request, res: Response) {
    try {
      const userId = req.params.userId as string;
      const result = await AttendanceService.getHistory(userId);
      res.json(result);
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Internal server error' });
    }
  }

  static getOfficeLocation(req: Request, res: Response) {
    const result = AttendanceService.getOfficeLocation();
    res.json(result);
  }
}
