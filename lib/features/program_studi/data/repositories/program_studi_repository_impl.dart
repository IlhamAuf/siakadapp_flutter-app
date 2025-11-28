import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/program_studi_repository.dart';
import '../datasources/program_studi_remote_datasource.dart';
import '../models/program_studi_model.dart';
import '../models/program_studi_request.dart';

@LazySingleton(as: ProgramStudiRepository)
class ProgramStudiRepositoryImpl implements ProgramStudiRepository {
  final ProgramStudiRemoteDataSource remoteDataSource;

  ProgramStudiRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ProgramStudiModel>>> getAllProgramStudi() async {
    try {
      final response = await remoteDataSource.getAllProgramStudi();
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProgramStudiModel>> getProgramStudiById(int id) async {
    try {
      final result = await remoteDataSource.getProgramStudiById(id);
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProgramStudiModel>>> getProgramStudiByFakultas(
    int fakultasId,
  ) async {
    try {
      final response =
          await remoteDataSource.getProgramStudiByFakultas(fakultasId);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProgramStudiModel>> createProgramStudi({
    required int fakultasId,
    required String kodeProdi,
    required String namaProdi,
    required String jenjang,
  }) async {
    try {
      final response = await remoteDataSource.createProgramStudi(
        ProgramStudiRequest(
          fakultasId: fakultasId,
          kodeProdi: kodeProdi,
          namaProdi: namaProdi,
          jenjang: jenjang,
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
  Future<Either<Failure, ProgramStudiModel>> updateProgramStudi({
    required int id,
    required int fakultasId,
    required String kodeProdi,
    required String namaProdi,
    required String jenjang,
  }) async {
    try {
      final response = await remoteDataSource.updateProgramStudi(
        id,
        ProgramStudiRequest(
          fakultasId: fakultasId,
          kodeProdi: kodeProdi,
          namaProdi: namaProdi,
          jenjang: jenjang,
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
  Future<Either<Failure, void>> deleteProgramStudi(int id) async {
    try {
      await remoteDataSource.deleteProgramStudi(id);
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
