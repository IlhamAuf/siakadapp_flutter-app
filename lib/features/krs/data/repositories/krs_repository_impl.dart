import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/krs.dart';
import '../../domain/repositories/krs_repository.dart';
import '../../../../core/network/api_response.dart';
import '../../../../features/kelas/data/datasources/kelas_remote_datasource.dart';
import '../../../../features/kelas/data/models/kelas_model.dart';
import '../../../../features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart';
import '../../../../features/mahasiswa/data/models/mahasiswa_model.dart';
import '../../../../features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart';
import '../../../../features/mata_kuliah/data/models/mata_kuliah_model.dart';
import '../datasources/krs_remote_datasource.dart';
import '../models/krs_model.dart';

@LazySingleton(as: KrsRepository)
class KrsRepositoryImpl implements KrsRepository {
  final KrsRemoteDataSource remoteDataSource;
  final MahasiswaRemoteDataSource mahasiswaRemoteDataSource;
  final KelasRemoteDataSource kelasRemoteDataSource;
  final MataKuliahRemoteDataSource mataKuliahRemoteDataSource;

  KrsRepositoryImpl(
    this.remoteDataSource,
    this.mahasiswaRemoteDataSource,
    this.kelasRemoteDataSource,
    this.mataKuliahRemoteDataSource,
  );

  @override
  Future<Either<Failure, List<Krs>>> getAllKrs() async {
    try {
      final response = await remoteDataSource.getAllKrs();
      if (response.data == null) {
        return const Right([]);
      }
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Krs>> getKrsById(int id) async {
    try {
      final response = await remoteDataSource.getKrsById(id);
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Krs>>> getStudentKrs(int mahasiswaId) async {
    try {
      final response = await remoteDataSource.getStudentKrs(mahasiswaId);
      if (response.data == null) {
        return const Right([]);
      }
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Krs>>> getKrsByMahasiswa(int mahasiswaId) async {
    try {
      final response = await remoteDataSource.getKrsByMahasiswa(mahasiswaId);
      if (response.data == null) {
        return const Right([]);
      }
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Krs>> createKrs(Krs krs) async {
    try {
      final response = await remoteDataSource.createKrs({
        'mahasiswa_id': krs.mahasiswaId,
        'kelas_id': krs.kelasId,
        'tahun_akademik_id': krs.tahunAkademikId,
      });
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Krs>> createStudentKrs(Krs krs) async {
    try {
      final response = await remoteDataSource.createStudentKrs({
        'mahasiswa_id': krs.mahasiswaId,  // Backend requires this field
        'kelas_id': krs.kelasId,
        'tahun_akademik_id': krs.tahunAkademikId,
      });
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Krs>> approveKrs(int id, String statusPersetujuan, bool disetujuiOlehDosenPa) async {
    try {
      final response = await remoteDataSource.approveKrs(id, {});
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteKrs(int id) async {
    try {
      await remoteDataSource.deleteKrs(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteStudentKrs(int id) async {
    try {
      await remoteDataSource.deleteStudentKrs(id);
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
    } else if (e.response?.statusCode == 403) {
      return ForbiddenFailure(
        (e.response?.data?['error'] as String?) ??
        (e.response?.data?['message'] as String?) ??
        'Anda tidak memiliki akses ke resource ini',
      );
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
      (e.response?.data?['message'] as String?) ?? 'Terjadi kesalahan pada server',
    );
  }
}
