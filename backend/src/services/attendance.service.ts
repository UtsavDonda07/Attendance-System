import { PrismaClient } from '@prisma/client';
import { getDistance, OFFICE_LOCATION } from '../utils/distance.js';
import dotenv from 'dotenv';

dotenv.config();

const prisma = new PrismaClient();

export class AttendanceService {
  static async checkIn(userId: string, latitude: number, longitude: number) {
    const distance = getDistance(latitude, longitude, OFFICE_LOCATION.LAT, OFFICE_LOCATION.LON);
    const status = distance <= OFFICE_LOCATION.RADIUS ? 'SUCCESS' : 'OUT_OF_RANGE';

    const attendance = await prisma.attendance.create({
      data: {
        userId,
        latitude,
        longitude,
        status,
      },
    });

    return {
      ...attendance,
      distance: Math.round(distance),
      isWithinRange: distance <= OFFICE_LOCATION.RADIUS,
    };
  }

  static async getTodayStatus(userId: string) {
    const today = new Date();
    today.setHours(0, 0, 0, 0);

    const todayRecord = await prisma.attendance.findFirst({
      where: {
        userId,
        timestamp: {
          gte: today,
        },
        status: 'SUCCESS',
      },
      orderBy: { timestamp: 'desc' },
    });

    return { checkedIn: !!todayRecord, lastCheckIn: todayRecord };
  }

  static async getHistory(userId: string) {
    return prisma.attendance.findMany({
      where: { userId },
      orderBy: { timestamp: 'desc' },
    });
  }

  static getOfficeLocation() {
    return {
      latitude: OFFICE_LOCATION.LAT,
      longitude: OFFICE_LOCATION.LON,
      radius: OFFICE_LOCATION.RADIUS,
    };
  }
}
