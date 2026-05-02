export class ApiResponse {
  static success(data: any) {
    return {
      status: 'success',
      data,
      error: null
    };
  }

  static error(message: string = 'Error', error: any = null, statusCode: number = 500) {
    return {
      status: 'fail',
      message,
      data: null,
      error: error || message
    };
  }
}

export class ApiError extends Error {
  statusCode: number;
  
  constructor(message: string, statusCode: number = 500) {
    super(message);
    this.statusCode = statusCode;
    Object.setPrototypeOf(this, ApiError.prototype);
  }
}
