import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../constants/app_constants.dart';
import '../error/exceptions.dart';

/// Dio HTTP client configuration
class DioClient {
  late final Dio _dio;

  Dio get dio => _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: dotenv.get(AppConstants.envBaseUrl),
        connectTimeout: Duration(
          milliseconds: int.tryParse(
                dotenv.get(AppConstants.envApiTimeout,
                    fallback: '${AppConstants.requestTimeout}'),
              ) ??
              AppConstants.requestTimeout,
        ),
        receiveTimeout: Duration(
          milliseconds: int.tryParse(
                dotenv.get(AppConstants.envApiTimeout,
                    fallback: '${AppConstants.requestTimeout}'),
              ) ??
              AppConstants.requestTimeout,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors
    _dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
    ));

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add auth token if available
          final token = await _getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          // Handle errors globally
          if (error.response?.statusCode == 401) {
            // Token expired, clear auth and throw unauthorized
            await _clearAuth();
            return handler.reject(
              DioException(
                requestOptions: error.requestOptions,
                error: UnauthorizedException(),
              ),
            );
          }
          return handler.next(error);
        },
      ),
    );
  }

  Future<String?> _getToken() async {
    // TODO: Implement token retrieval from local storage
    // Will be implemented when we create auth local datasource
    return null;
  }

  Future<void> _clearAuth() async {
    // TODO: Implement auth clearing
    // Will be implemented when we create auth local datasource
  }

  /// Set authorization token
  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  /// Clear authorization token
  void clearAuthToken() {
    _dio.options.headers.remove('Authorization');
  }
}
