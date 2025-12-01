import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/mata_kuliah_repository.dart';
import '../datasources/mata_kuliah_remote_datasource.dart';
import '../models/mata_kuliah_model.dart';
import '../models/mata_kuliah_request.dart';

@LazySingleton(as: MataKuliahRepository)
class MataKuliahRepositoryImpl implements MataKuliahRepository {
  final MataKuliahRemoteDataSource remoteDataSource;

  MataKuliahRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<MataKuliahModel>>> getAllMataKuliah({String? query}) async {
    try {
      final response = await remoteDataSource.getAllMataKuliah(query: query);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MataKuliahModel>> getMataKuliahById(int id) async {
    try {
      final result = await remoteDataSource.getMataKuliahById(id);
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MataKuliahModel>>> getMataKuliahByKurikulum(
    int kurikulumId,
  ) async {
    try {
      final response =
          await remoteDataSource.getMataKuliahByKurikulum(kurikulumId);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MataKuliahModel>> createMataKuliah({
    required int kurikulumId,
    required String kodeMk,
    required String namaMk,
    required int sks,
    required int semesterWajib,
    required String tipeMk,
    String? deskripsi,
  }) async {
    try {
      final response = await remoteDataSource.createMataKuliah(
        MataKuliahRequest(
          kurikulumId: kurikulumId,
          kodeMk: kodeMk,
          namaMk: namaMk,
          sks: sks,
          semesterWajib: semesterWajib,
          tipeMk: tipeMk,
          deskripsi: deskripsi,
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
  Future<Either<Failure, MataKuliahModel>> updateMataKuliah({
    required int id,
    required int kurikulumId,
    required String kodeMk,
    required String namaMk,
    required int sks,
    required int semesterWajib,
    required String tipeMk,
    String? deskripsi,
  }) async {
    try {
      final response = await remoteDataSource.updateMataKuliah(
        id,
        MataKuliahRequest(
          kurikulumId: kurikulumId,
          kodeMk: kodeMk,
          namaMk: namaMk,
          sks: sks,
          semesterWajib: semesterWajib,
          tipeMk: tipeMk,
          deskripsi: deskripsi,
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
  Future<Either<Failure, void>> deleteMataKuliah(int id) async {
    try {
      await remoteDataSource.deleteMataKuliah(id);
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
