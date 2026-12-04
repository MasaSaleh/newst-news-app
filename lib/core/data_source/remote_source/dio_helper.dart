import 'package:dio/dio.dart';

import '../../config/api_keys.dart';
import 'api_constants.dart';

class DioHelper {
  static final DioHelper _instance = DioHelper._internal();

  factory DioHelper() {
    return _instance;
  }

  late final Dio _dio;

  DioHelper._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'X-Api-Key': ApiKeys.newsApiKey},
      ),
    );
  }

  Future<Response> getData({
    required String path,
    Map<String, dynamic>? query,
  }) async {
    return await _dio.get(path, queryParameters: query);
  }

  static String errorMessage(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          return 'The connection timed out. Please try again.';
        case DioExceptionType.connectionError:
          return 'No internet connection.';
        case DioExceptionType.badResponse:
          final data = error.response?.data;
          if (data is Map && data['message'] != null) {
            return data['message'].toString();
          }
          return 'Server error (${error.response?.statusCode}).';
        default:
          return 'Something went wrong. Please try again.';
      }
    }
    return 'Something went wrong. Please try again.';
  }
}
