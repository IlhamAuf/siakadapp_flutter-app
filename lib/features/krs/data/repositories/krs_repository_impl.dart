import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/krs.dart';
import '../../domain/repositories/krs_repository.dart';
import '../datasources/krs_remote_datasource.dart';

@LazySingleton(as: KrsRepository)
class KrsRepositoryImpl implements KrsRepository {
  final KrsRemoteDataSource remoteDataSource;

  KrsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Krs>>> getAllKrs() async {
    try {
      final response = await remoteDataSource.getAllKrs();
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Krs>.from(response.data!));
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
  Future<Either<Failure, List<Krs>>> getKrsByMahasiswa(int mahasiswaId) async {
    try {
      final response = await remoteDataSource.getKrsByMahasiswa(mahasiswaId);
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Krs>.from(response.data!));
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
        'status_persetujuan': krs.statusPersetujuan,
        'disetujui_oleh_dosen_pa': krs.disetujuiOlehDosenPa,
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
      final response = await remoteDataSource.approveKrs(id, {
        'status_persetujuan': statusPersetujuan,
        'disetujui_oleh_dosen_pa': disetujuiOlehDosenPa,
      });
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
      (e.response?.data?['message'] as String?) ?? 'Terjadi kesalahan pada server',
    );
  }
}
