import { PrismaClient } from '@prisma/client';
import { getDistance, OFFICE_LOCATION } from '../utils/distance.js';
import { ApiError } from '../utils/api-response.js';
import dotenv from 'dotenv';

dotenv.config();

const prisma = new PrismaClient();

export class AttendanceService {
  static async getAllUsers() {
    return prisma.user.findMany({
      select: {
        id: true,
        name: true,
        email: true,
        role: true,
      },
    });
  }

  static async checkIn(user_id: string, lat: number, lng: number) {
    const todayStr = new Date().toISOString().split('T')[0];

    // Check if user exists
    const user = await prisma.user.findUnique({ where: { id: user_id } });
    if (!user) throw new ApiError('User not found', 404);

    // Business rule: Cannot check in twice on the same day
    const existing = await prisma.attendance.findUnique({
      where: { userId_date: { userId: user_id, date: todayStr } },
    });

    if (existing) {
      throw new ApiError('You have already checked in today', 409);
    }

    // Geofence check
    const distance = getDistance(lat, lng, OFFICE_LOCATION.LAT, OFFICE_LOCATION.LON);
    if (distance > OFFICE_LOCATION.RADIUS) {
      throw new ApiError('You are too far from the office location', 422);
    }

    return prisma.attendance.create({
      data: {
        userId: user_id,
        date: todayStr,
        checkinTime: new Date(),
        checkinLat: lat,
        checkinLng: lng,
        status: 'present',
      },
    });
  }

  static async checkOut(user_id: string, lat: number, lng: number) {
    const todayStr = new Date().toISOString().split('T')[0];

    // Business rule: Cannot check out before checking in
    const attendance = await prisma.attendance.findUnique({
      where: { userId_date: { userId: user_id, date: todayStr } },
    });

    if (!attendance) {
      throw new ApiError('You must check in before checking out', 400);
    }

    if (attendance.checkoutTime) {
      throw new ApiError('You have already checked out today', 400);
    }

    // Geofence check
    const distance = getDistance(lat, lng, OFFICE_LOCATION.LAT, OFFICE_LOCATION.LON);
    if (distance > OFFICE_LOCATION.RADIUS) {
      throw new ApiError('You are too far from the office location', 422);
    }

    return prisma.attendance.update({
      where: { id: attendance.id },
      data: {
        checkoutTime: new Date(),
        checkoutLat: lat,
        checkoutLng: lng,
        status: 'checked_out',
      },
    });
  }

  static async getTodayAttendance(userId: string) {
    const todayStr = new Date().toISOString().split('T')[0];
    return prisma.attendance.findUnique({
      where: { userId_date: { userId, date: todayStr } },
    });
  }

  static async getHistory(userId: string, page: number = 1, limit: number = 10) {
    const skip = (page - 1) * limit;
    const [total, items] = await Promise.all([
      prisma.attendance.count({ where: { userId } }),
      prisma.attendance.findMany({
        where: { userId },
        orderBy: { date: 'desc' },
        skip,
        take: limit,
      }),
    ]);

    return {
      total,
      page,
      limit,
      totalPages: Math.ceil(total / limit),
      items,
    };
  }

  static async getTeamAttendance(managerId: string) {
    // Verify manager
    const manager = await prisma.user.findUnique({ where: { id: managerId } });
    if (!manager || manager.role !== 'manager') {
      throw new ApiError('Only managers can view team attendance', 403);
    }

    const todayStr = new Date().toISOString().split('T')[0];

    // Return today's attendance for all employees
    return prisma.user.findMany({
      where: { role: 'employee' },
      select: {
        id: true,
        name: true,
        attendance: {
          where: { date: todayStr },
        },
      },
    });
  }

  static async resetTodayAttendance() {
    const todayStr = new Date().toISOString().split('T')[0];
    return prisma.attendance.deleteMany({
      where: { date: todayStr },
    });
  }
}
