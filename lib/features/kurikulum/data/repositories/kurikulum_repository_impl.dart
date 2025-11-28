import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/kurikulum_repository.dart';
import '../datasources/kurikulum_remote_datasource.dart';
import '../models/kurikulum_model.dart';
import '../models/kurikulum_request.dart';

@LazySingleton(as: KurikulumRepository)
class KurikulumRepositoryImpl implements KurikulumRepository {
  final KurikulumRemoteDataSource remoteDataSource;

  KurikulumRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<KurikulumModel>>> getAllKurikulum() async {
    try {
      final response = await remoteDataSource.getAllKurikulum();
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, KurikulumModel>> getKurikulumById(int id) async {
    try {
      final result = await remoteDataSource.getKurikulumById(id);
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<KurikulumModel>>> getKurikulumByProdi(
    int prodiId,
  ) async {
    try {
      final response = await remoteDataSource.getKurikulumByProdi(prodiId);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, KurikulumModel>> createKurikulum({
    required int prodiId,
    required String kodeKurikulum,
    required String namaKurikulum,
    required int tahunMulai,
    required bool statusKurikulum,
  }) async {
    try {
      final response = await remoteDataSource.createKurikulum(
        KurikulumRequest(
          prodiId: prodiId,
          kodeKurikulum: kodeKurikulum,
          namaKurikulum: namaKurikulum,
          tahunMulai: tahunMulai,
          statusKurikulum: statusKurikulum,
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
  Future<Either<Failure, KurikulumModel>> updateKurikulum({
    required int id,
    required int prodiId,
    required String kodeKurikulum,
    required String namaKurikulum,
    required int tahunMulai,
    required bool statusKurikulum,
  }) async {
    try {
      final response = await remoteDataSource.updateKurikulum(
        id,
        KurikulumRequest(
          prodiId: prodiId,
          kodeKurikulum: kodeKurikulum,
          namaKurikulum: namaKurikulum,
          tahunMulai: tahunMulai,
          statusKurikulum: statusKurikulum,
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
  Future<Either<Failure, void>> deleteKurikulum(int id) async {
    try {
      await remoteDataSource.deleteKurikulum(id);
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
