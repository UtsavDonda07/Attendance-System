import { z } from 'zod';

export const checkInSchema = z.object({
  userId: z.string().min(1, "User ID is required"),
  latitude: z.number().min(-90).max(90, "Invalid latitude"),
  longitude: z.number().min(-180).max(180, "Invalid longitude"),
});

export type CheckInInput = z.infer<typeof checkInSchema>;
