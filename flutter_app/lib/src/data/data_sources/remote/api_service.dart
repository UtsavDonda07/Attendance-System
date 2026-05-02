import 'package:dio/dio.dart';
import '../../../core/exceptions/app_exceptions.dart';
import '../../../core/utils/typedefs.dart';

abstract class ApiInterface {
  Future<List<T>> getCollectionData<T>({
    required String endpoint,
    JSON? queryParams,
    required T Function(JSON responseBody) converter,
  });

  Future<T?> getData<T>({
    required String endpoint,
    JSON? queryParams,
    required T Function(JSON responseBody) converter,
  });

  Future<T?> postData<T>({
    required String endpoint,
    required JSON data,
    required T Function(JSON response) converter,
  });
}

class ApiService implements ApiInterface {
  final Dio _dio;

  ApiService(this._dio);

  @override
  Future<List<T>> getCollectionData<T>({
    required String endpoint,
    JSON? queryParams,
    required T Function(JSON responseBody) converter,
  }) async {
    try {
      final response = await _dio.get(endpoint, queryParameters: queryParams);
      final JSON body = response.data;
      final dynamic data = body['data'];
      
      if (data == null) return [];
      
      if (data is List) {
        return data.map((e) => converter(e as JSON)).toList();
      }
      return [];
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<T?> getData<T>({
    required String endpoint,
    JSON? queryParams,
    required T Function(JSON responseBody) converter,
  }) async {
    try {
      final response = await _dio.get(endpoint, queryParameters: queryParams);
      final JSON body = response.data;
      final dynamic data = body['data'];
      
      if (data == null) return null;

      if (data is JSON) {
        return converter(data);
      }
      
      if (data is Map) {
        return converter(Map<String, dynamic>.from(data));
      }

      return null;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<T?> postData<T>({
    required String endpoint,
    required JSON data,
    required T Function(JSON response) converter,
  }) async {
    try {
      final response = await _dio.post(endpoint, data: data);
      final JSON body = response.data;
      final dynamic responseData = body['data'];
      
      if (responseData == null) return null;

      if (responseData is JSON) {
        return converter(responseData);
      }

      if (responseData is Map) {
        return converter(Map<String, dynamic>.from(responseData));
      }

      return null;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  AppException _handleDioError(DioException e) {
    String message = 'An unexpected error occurred';
    
    if (e.response?.data != null && e.response?.data is Map) {
      final errorData = e.response?.data as Map;
      // Extract from our standard format { status: 'fail', message: '...', error: '...' }
      message = errorData['error'] ?? errorData['message'] ?? message;
    } else {
      message = e.message ?? message;
    }

    switch (e.response?.statusCode) {
      case 400:
        return InvalidOperationException(message);
      case 401:
      case 403:
        return UnauthorizedException(message);
      case 404:
        return NotFoundException(message);
      case 409:
        return DuplicateCheckInException(message);
      case 422:
        return GeofenceException(message);
      case 500:
        return ServerException(message);
      default:
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout) {
          return const NetworkException('Request timeout. Please check your internet connection.');
        }
        return NetworkException(message);
    }
  }
}
