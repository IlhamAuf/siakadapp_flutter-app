import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/dosen_repository.dart';
import '../datasources/dosen_remote_datasource.dart';
import '../models/dosen_model.dart';
import '../models/dosen_request.dart';

@LazySingleton(as: DosenRepository)
class DosenRepositoryImpl implements DosenRepository {
  final DosenRemoteDataSource remoteDataSource;

  DosenRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<DosenModel>>> getAllDosen({String? query}) async {
    try {
      final response = await remoteDataSource.getAllDosen(query);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DosenModel>> getDosenById(int id) async {
    try {
      final result = await remoteDataSource.getDosenById(id);
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<DosenModel>>> getDosenByProdi(int prodiId) async {
    try {
      final response = await remoteDataSource.getDosenByProdi(prodiId);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DosenModel>> createDosen({
    required int prodiId,
    required String nidn,
    required String namaDosen,
    required String email,
    required String noTelp,
  }) async {
    try {
      final response = await remoteDataSource.createDosen(
        DosenRequest(
          prodiId: prodiId,
          nidn: nidn,
          namaDosen: namaDosen,
          email: email,
          noTelp: noTelp,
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
  Future<Either<Failure, DosenModel>> updateDosen({
    required int id,
    required int prodiId,
    required String nidn,
    required String namaDosen,
    required String email,
    required String noTelp,
  }) async {
    try {
      final response = await remoteDataSource.updateDosen(
        id,
        DosenRequest(
          prodiId: prodiId,
          nidn: nidn,
          namaDosen: namaDosen,
          email: email,
          noTelp: noTelp,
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
  Future<Either<Failure, void>> deleteDosen(int id) async {
    try {
      await remoteDataSource.deleteDosen(id);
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
