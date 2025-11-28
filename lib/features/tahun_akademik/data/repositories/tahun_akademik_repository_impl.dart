import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/tahun_akademik_repository.dart';
import '../datasources/tahun_akademik_remote_datasource.dart';
import '../models/tahun_akademik_model.dart';
import '../models/tahun_akademik_request.dart';

@LazySingleton(as: TahunAkademikRepository)
class TahunAkademikRepositoryImpl implements TahunAkademikRepository {
  final TahunAkademikRemoteDataSource remoteDataSource;

  TahunAkademikRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<TahunAkademikModel>>>
      getAllTahunAkademik() async {
    try {
      final response = await remoteDataSource.getAllTahunAkademik();
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TahunAkademikModel>> getTahunAkademikById(
    int id,
  ) async {
    try {
      final result = await remoteDataSource.getTahunAkademikById(id);
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TahunAkademikModel>> getActiveTahunAkademik() async {
    try {
      final result = await remoteDataSource.getActiveTahunAkademik();
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TahunAkademikModel>> createTahunAkademik({
    required String kodeTahun,
    required String namaTahun,
    required String semester,
    required String statusKrs,
    required String statusPenilaian,
  }) async {
    try {
      final result = await remoteDataSource.createTahunAkademik(
        TahunAkademikRequest(
          kodeTahun: kodeTahun,
          namaTahun: namaTahun,
          semester: semester,
          statusKrs: statusKrs,
          statusPenilaian: statusPenilaian,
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
  Future<Either<Failure, TahunAkademikModel>> updateTahunAkademik({
    required int id,
    required String kodeTahun,
    required String namaTahun,
    required String semester,
    required String statusKrs,
    required String statusPenilaian,
  }) async {
    try {
      final result = await remoteDataSource.updateTahunAkademik(
        id,
        TahunAkademikRequest(
          kodeTahun: kodeTahun,
          namaTahun: namaTahun,
          semester: semester,
          statusKrs: statusKrs,
          statusPenilaian: statusPenilaian,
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
  Future<Either<Failure, void>> deleteTahunAkademik(int id) async {
    try {
      await remoteDataSource.deleteTahunAkademik(id);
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
