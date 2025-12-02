import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/kelas.dart';
import '../../domain/repositories/kelas_repository.dart';
import '../datasources/kelas_remote_datasource.dart';
import '../models/kelas_model.dart';

@LazySingleton(as: KelasRepository)
class KelasRepositoryImpl implements KelasRepository {
  final KelasRemoteDataSource remoteDataSource;

  KelasRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Kelas>>> getKelas() async {
    try {
      final response = await remoteDataSource.getKelas();
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Kelas>.from(response.data!));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Kelas>>> getStudentKelas() async {
    try {
      final response = await remoteDataSource.getStudentKelas();
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Kelas>.from(response.data!));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Kelas>> getKelasById(int id) async {
    try {
      final response = await remoteDataSource.getKelasById(id);
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Kelas>> createKelas(Kelas kelas) async {
    try {
      final data = {
        'matakuliah_id': kelas.matakuliahId,
        'tahun_akademik_id': kelas.tahunAkademikId,
        'dosen_id': kelas.dosenId,
        'nama_kelas': kelas.namaKelas,
        'kuota': kelas.kuota,
      };
      final response = await remoteDataSource.createKelas(data);
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Kelas>> updateKelas(Kelas kelas) async {
    try {
      final data = {
        'matakuliah_id': kelas.matakuliahId,
        'tahun_akademik_id': kelas.tahunAkademikId,
        'dosen_id': kelas.dosenId,
        'nama_kelas': kelas.namaKelas,
        'kuota': kelas.kuota,
      };
      final response = await remoteDataSource.updateKelas(kelas.kelasId, data);
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteKelas(int id) async {
    try {
      await remoteDataSource.deleteKelas(id);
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
