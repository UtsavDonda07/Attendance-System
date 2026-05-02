import { z } from 'zod';

export const checkInSchema = z.object({
  user_id: z.string().min(1, "User ID is required"),
  lat: z.number().min(-90).max(90, "Invalid latitude"),
  lng: z.number().min(-180).max(180, "Invalid longitude"),
});

export type CheckInInput = z.infer<typeof checkInSchema>;
