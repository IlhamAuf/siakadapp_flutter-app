import 'package:equatable/equatable.dart';

/// Base class for failures
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Server failure (API errors)
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Network failure (connection errors)
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Gagal terhubung ke server']);
}

/// Cache failure (local storage errors)
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Gagal mengakses penyimpanan lokal']);
}

/// Unauthorized failure (401)
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Sesi Anda telah berakhir']);
}

/// Forbidden failure (403)
class ForbiddenFailure extends Failure {
  const ForbiddenFailure([super.message = 'Anda tidak memiliki akses ke resource ini']);
}

/// Not found failure (404)
class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Data tidak ditemukan']);
}

/// Validation failure (400)
class ValidationFailure extends Failure {
  const ValidationFailure([super.message = 'Data tidak valid']);
}
