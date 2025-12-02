import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/mahasiswa_repository.dart';
import '../datasources/mahasiswa_remote_datasource.dart';
import '../models/mahasiswa_model.dart';
import '../models/mahasiswa_request.dart';
import '../models/update_profile_request.dart';

@LazySingleton(as: MahasiswaRepository)
class MahasiswaRepositoryImpl implements MahasiswaRepository {
  final MahasiswaRemoteDataSource remoteDataSource;

  MahasiswaRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<MahasiswaModel>>> getAllMahasiswa({
    int? page,
    int? perPage,
    String? query,
  }) async {
    try {
      final response = await remoteDataSource.getAllMahasiswa(
        page: page,
        perPage: perPage,
        query: query,
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MahasiswaModel>> getProfile() async {
    try {
      final response = await remoteDataSource.getProfile();
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MahasiswaModel>> getMahasiswaById(int id) async {
    try {
      final result = await remoteDataSource.getMahasiswaById(id);
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MahasiswaModel>>> getMahasiswaByProdi(
    int prodiId,
  ) async {
    try {
      final response = await remoteDataSource.getMahasiswaByProdi(prodiId);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MahasiswaModel>>> getMahasiswaByAngkatan(
    int angkatan,
  ) async {
    try {
      final response = await remoteDataSource.getMahasiswaByAngkatan(angkatan);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MahasiswaModel>> createMahasiswa({
    required int prodiId,
    int? dosenPaId,
    required String nim,
    required String namaMahasiswa,
    required int angkatan,
    required String email,
    required String noTelp,
    required String alamat,
    required String statusMahasiswa,
  }) async {
    try {
      final response = await remoteDataSource.createMahasiswa(
        MahasiswaRequest(
          prodiId: prodiId,
          dosenPaId: dosenPaId,
          nim: nim,
          namaMahasiswa: namaMahasiswa,
          angkatan: angkatan,
          email: email,
          noTelp: noTelp,
          alamat: alamat,
          statusMahasiswa: statusMahasiswa,
        ),
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MahasiswaModel>> updateMahasiswa({
    required int id,
    required int prodiId,
    int? dosenPaId,
    required String nim,
    required String namaMahasiswa,
    required int angkatan,
    required String email,
    required String noTelp,
    required String alamat,
    required String statusMahasiswa,
  }) async {
    try {
      final response = await remoteDataSource.updateMahasiswa(
        id,
        MahasiswaRequest(
          prodiId: prodiId,
          dosenPaId: dosenPaId,
          nim: nim,
          namaMahasiswa: namaMahasiswa,
          angkatan: angkatan,
          email: email,
          noTelp: noTelp,
          alamat: alamat,
          statusMahasiswa: statusMahasiswa,
        ),
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MahasiswaModel>> updateProfile({
    String? email,
    String? noTelp,
    String? alamat,
    String? fotoUrl,
  }) async {
    try {
      final response = await remoteDataSource.updateProfile(
        UpdateProfileRequest(
          email: email,
          noTelp: noTelp,
          alamat: alamat,
          fotoUrl: fotoUrl,
        ),
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMahasiswa(int id) async {
    try {
      await remoteDataSource.deleteMahasiswa(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Failure _handleDioError(DioException e) {
    if (e.response?.statusCode == 401) {
      return const UnauthorizedFailure();
    } else if (e.response?.statusCode == 404) {
      return const NotFoundFailure();
    } else if (e.response?.statusCode == 400) {
      return ValidationFailure(
        (e.response?.data?['error'] as String?) ??
        (e.response?.data?['message'] as String?) ??
        'Data tidak valid',
      );
    } else if (e.error is NetworkException) {
      return const NetworkFailure();
    }
    return ServerFailure(
      (e.response?.data?['error'] as String?) ??
      (e.response?.data?['message'] as String?) ??
      'Terjadi kesalahan pada server',
    );
  }
}
