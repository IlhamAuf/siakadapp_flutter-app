/// Base exception class
class AppException implements Exception {
  final String message;
  final int? statusCode;

  AppException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

/// Server exception (from API)
class ServerException extends AppException {
  ServerException(super.message, [super.statusCode]);
}

/// Network exception (no connection)
class NetworkException extends AppException {
  NetworkException([super.message = 'No internet connection']);
}

/// Cache exception (local storage)
class CacheException extends AppException {
  CacheException([super.message = 'Cache error']);
}

/// Unauthorized exception (401)
class UnauthorizedException extends AppException {
  UnauthorizedException([super.message = 'Unauthorized', super.statusCode = 401]);
}

/// Forbidden exception (403)
class ForbiddenException extends AppException {
  ForbiddenException([super.message = 'Akses ditolak', super.statusCode = 403]);
}
