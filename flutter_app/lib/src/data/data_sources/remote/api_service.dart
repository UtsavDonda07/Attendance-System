import 'package:dio/dio.dart';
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
      
      if (response.data == null) return [];
      
      if (response.data is List) {
        return (response.data as List).map((e) {
          if (e is JSON) {
            return converter(e);
          }
          return converter(e as JSON); // Fallback but safer with null checks elsewhere
        }).toList();
      }
      return [];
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
      
      if (response.data == null || (response.data is String && (response.data as String).isEmpty)) {
        return null;
      }

      if (response.data is JSON) {
        return converter(response.data as JSON);
      }
      
      // Handle cases where data might be a Map but not explicitly Map<String, dynamic>
      if (response.data is Map) {
        return converter(Map<String, dynamic>.from(response.data as Map));
      }

      return null;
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
      
      if (response.data == null || (response.data is String && (response.data as String).isEmpty)) {
        return null;
      }

      if (response.data is JSON) {
        return converter(response.data as JSON);
      }

      if (response.data is Map) {
        return converter(Map<String, dynamic>.from(response.data as Map));
      }

      return null;
    } catch (e) {
      rethrow;
    }
  }
}
