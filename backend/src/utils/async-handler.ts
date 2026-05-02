import { Request, Response, NextFunction } from 'express';
import { ApiResponse } from './api-response.js';

type AsyncFunction = (req: Request, res: Response, next: NextFunction) => Promise<any>;

export const asyncHandler = (fn: AsyncFunction) => {
  return (req: Request, res: Response, next: NextFunction) => {
    Promise.resolve(fn(req, res, next))
      .then((result) => {
        if (result !== undefined) {
          res.json(ApiResponse.success(result));
        }
      })
      .catch(next);
  };
};
