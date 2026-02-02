import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../constants/app_constants.dart';
import '../error/exceptions.dart';

/// Dio HTTP client configuration
class DioClient {
  late final Dio _dio;

  Dio get dio => _dio;

  final AuthLocalDataSource _authLocalDataSource;

  DioClient(this._authLocalDataSource, {String? baseUrl}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? dotenv.get(AppConstants.envBaseUrl),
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
          print('🔑 [DioClient] Getting token for ${options.path}: ${token != null ? "✅ Has token" : "❌ No token"}');
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
            print('🔑 [DioClient] Added Authorization header');
          } else {
            print('⚠️ [DioClient] No token available for ${options.path}');
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          print('❌ [DioClient] Error ${error.response?.statusCode} on ${error.requestOptions.path}');
          
          // Handle errors globally
          // Only clear auth if the error is about INVALID/EXPIRED token
          // NOT if it's just a regular authorization failure (wrong role, etc)
          if (error.response?.statusCode == 401) {
            final errorMsg = error.response?.data?['error']?.toString() ?? '';
            final message = error.response?.data?['message']?.toString() ?? '';
            
            // Only clear auth if it's truly a token problem
            final isTokenProblem = errorMsg.contains('token') || 
                                    errorMsg.contains('expired') ||
                                    message.contains('token') ||
                                    message.contains('expired') ||
                                    errorMsg == 'Authorization header required';
            
            if (isTokenProblem) {
              print('🔴 [DioClient] Token problem detected, clearing auth');
              await _clearAuth();
              return handler.reject(
                DioException(
                  requestOptions: error.requestOptions,
                  error: UnauthorizedException(),
                ),
              );
            } else {
              print('⚠️ [DioClient] 401 but not a token problem: $errorMsg');
            }
          }
          return handler.next(error);
        },
      ),
    );
  }

  Future<String?> _getToken() async {
    try {
      return await _authLocalDataSource.getToken();
    } catch (_) {
      return null;
    }
  }

  Future<void> _clearAuth() async {
    try {
      await _authLocalDataSource.clearAuth();
    } catch (_) {
      // Ignore error
    }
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
