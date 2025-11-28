import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/fakultas_repository.dart';
import '../datasources/fakultas_remote_datasource.dart';
import '../models/fakultas_model.dart';
import '../models/fakultas_request.dart';

@LazySingleton(as: FakultasRepository)
class FakultasRepositoryImpl implements FakultasRepository {
  final FakultasRemoteDataSource remoteDataSource;

  FakultasRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<FakultasModel>>> getAllFakultas() async {
    try {
      final response = await remoteDataSource.getAllFakultas();
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, FakultasModel>> getFakultasById(int id) async {
    try {
      final result = await remoteDataSource.getFakultasById(id);
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, FakultasModel>> createFakultas({
    required String kodeFakultas,
    required String namaFakultas,
  }) async {
    try {
      final result = await remoteDataSource.createFakultas(
        FakultasRequest(
          kodeFakultas: kodeFakultas,
          namaFakultas: namaFakultas,
        ),
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, FakultasModel>> updateFakultas({
    required int id,
    required String kodeFakultas,
    required String namaFakultas,
  }) async {
    try {
      final result = await remoteDataSource.updateFakultas(
        id,
        FakultasRequest(
          kodeFakultas: kodeFakultas,
          namaFakultas: namaFakultas,
        ),
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFakultas(int id) async {
    try {
      await remoteDataSource.deleteFakultas(id);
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
