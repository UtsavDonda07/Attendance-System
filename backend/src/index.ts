import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import attendanceRoutes from './routes/attendance.routes.js';
import { ApiResponse } from './utils/api-response.js';
import { asyncHandler } from './utils/async-handler.js';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

// Routes
app.use('/api', attendanceRoutes);

// Health Check
app.get('/health', asyncHandler(async (req, res) => {
  return { status: 'ok', timestamp: new Date() };
}));

// 404 Not Found Handler
app.use((req, res) => {
  res.status(404).json(ApiResponse.error(`The requested path '${req.originalUrl}' was not found.`, 'Route Not Found', 404));
});

// Global Error Handler
// Global Error Handler
app.use((err: any, req: express.Request, res: express.Response, next: express.NextFunction) => {
  const statusCode = err.statusCode || err.status || 500;
  const message = err.message || 'Internal Server Error';
  
  console.error(`[Error] ${req.method} ${req.url}:`, err.stack);

  res.status(statusCode).json(ApiResponse.error(
    message,
    process.env.NODE_ENV === 'development' ? err.stack : undefined,
    statusCode
  ));
});

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
