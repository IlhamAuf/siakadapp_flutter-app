import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/change_password_request.dart';
import '../models/login_request.dart';
import '../models/register_mahasiswa_request.dart';
import '../models/register_dosen_request.dart';
import 'package:injectable/injectable.dart';
import '../models/user_model.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, UserModel>> login(
    String username,
    String password,
  ) async {
    try {
      final response = await remoteDataSource.login(
        LoginRequest(username: username, password: password),
      );

      // Save token and user data
      await localDataSource.saveToken(response.data.token);
      
      final user = UserModel(
        userId: response.data.userId,
        role: response.data.role,
        namaLengkap: response.data.namaLengkap,
        email: response.data.email,
      );
      
      await localDataSource.saveUser(user);

      return Right(user);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return const Left(UnauthorizedFailure('Username atau password salah'));
      } else if (e.response?.statusCode == 404) {
        return const Left(NotFoundFailure('User tidak ditemukan'));
      } else if (e.error is NetworkException) {
        return const Left(NetworkFailure());
      }
      return Left(ServerFailure(
        (e.response?.data?['error'] as String?) ??
        (e.response?.data?['message'] as String?) ??
        'Terjadi kesalahan pada server',
      ));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.clearAuth();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, UserModel?>> getCurrentUser() async {
    try {
      final user = await localDataSource.getUser();
      return Right(user);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final loggedIn = await localDataSource.isLoggedIn();
      return Right(loggedIn);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> changePassword(
    String oldPassword,
    String newPassword,
  ) async {
    try {
      await remoteDataSource.changePassword(
        ChangePasswordRequest(
          oldPassword: oldPassword,
          newPassword: newPassword,
        ),
      );
      return const Right(null);
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        return const Left(ValidationFailure('Password lama salah'));
      } else if (e.response?.statusCode == 401) {
        return const Left(UnauthorizedFailure());
      }
      return Left(ServerFailure(
        (e.response?.data?['error'] as String?) ??
        (e.response?.data?['message'] as String?) ??
        'Terjadi kesalahan pada server',
      ));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String?>> getToken() async {
    try {
      final token = await localDataSource.getToken();
      return Right(token);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, UserModel>> registerMahasiswa({
    required int mahasiswaId,
    required String username,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.registerMahasiswa(
        RegisterMahasiswaRequest(
          mahasiswaId: mahasiswaId,
          username: username,
          password: password,
        ),
      );

      // Map register response to UserModel
      final user = UserModel(
        userId: response.data.penggunaId,
        role: response.data.role,
        namaLengkap: response.data.nama,
        email: '', // Email not returned in register response
      );

      return Right(user);
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        return Left(ValidationFailure(
          (e.response?.data?['error'] as String?) ??
          'Mahasiswa tidak ditemukan atau username sudah digunakan',
        ));
      } else if (e.response?.statusCode == 500) {
        return Left(ServerFailure(
          (e.response?.data?['error'] as String?) ??
          'Gagal membuat akun, username mungkin sudah digunakan',
        ));
      } else if (e.error is NetworkException) {
        return const Left(NetworkFailure());
      }
      return Left(ServerFailure(
        (e.response?.data?['error'] as String?) ??
        (e.response?.data?['message'] as String?) ??
        'Terjadi kesalahan pada server',
      ));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> registerDosen({
    required int dosenId,
    required String username,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.registerDosen(
        RegisterDosenRequest(
          dosenId: dosenId,
          username: username,
          password: password,
        ),
      );

      // Map register response to UserModel
      final user = UserModel(
        userId: response.data.penggunaId,
        role: response.data.role,
        namaLengkap: response.data.nama,
        email: '', // Email not returned in register response
      );

      return Right(user);
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        return Left(ValidationFailure(
          (e.response?.data?['error'] as String?) ??
          'Dosen tidak ditemukan atau username sudah digunakan',
        ));
      } else if (e.response?.statusCode == 500) {
        return Left(ServerFailure(
          (e.response?.data?['error'] as String?) ??
          'Gagal membuat akun, username mungkin sudah digunakan',
        ));
      } else if (e.error is NetworkException) {
        return const Left(NetworkFailure());
      }
      return Left(ServerFailure(
        (e.response?.data?['error'] as String?) ??
        (e.response?.data?['message'] as String?) ??
        'Terjadi kesalahan pada server',
      ));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
