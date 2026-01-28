import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/admin_remote_datasource.dart';
import '../models/admin_pertemuan_model.dart';
import '../models/admin_jadwal_model.dart';

@LazySingleton(as: AdminRepository)
class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource remoteDataSource;

  AdminRepositoryImpl(this.remoteDataSource);

  // ========== JADWAL MANAGEMENT ==========

  @override
  Future<Either<Failure, List<AdminJadwalModel>>> getAllJadwal({
    int? tahunAkademikId,
    String? hari,
  }) async {
    try {
      final response = await remoteDataSource.getAllJadwal(
        tahunAkademikId: tahunAkademikId,
        hari: hari,
      );
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createJadwal(
    int kelasId,
    String hari,
    String jamMulai,
    String jamSelesai,
    String ruangan,
  ) async {
    try {
      await remoteDataSource.createJadwal({
        'kelas_id': kelasId,
        'hari': hari,
        'jam_mulai': jamMulai,
        'jam_selesai': jamSelesai,
        'ruangan': ruangan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<JadwalModel>>> getJadwalByKelas(int kelasId) async {
    try {
      final response = await remoteDataSource.getJadwalByKelas(kelasId);
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateJadwal(
    int jadwalId,
    String hari,
    String jamMulai,
    String jamSelesai,
    String ruangan,
  ) async {
    try {
      final dummyDate = '2000-01-01';
      final formattedJamMulai = '$dummyDate $jamMulai:00';
      final formattedJamSelesai = '$dummyDate $jamSelesai:00';

      await remoteDataSource.updateJadwal(jadwalId, {
        'hari': hari,
        'jam_mulai': formattedJamMulai,
        'jam_selesai': formattedJamSelesai,
        'ruangan': ruangan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteJadwal(int jadwalId) async {
    try {
      await remoteDataSource.deleteJadwal(jadwalId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // ========== PERTEMUAN MANAGEMENT ==========

  @override
  Future<Either<Failure, List<AdminPertemuanModel>>> getPertemuanList({
    int? kelasId,
    int? tahunAkademikId,
  }) async {
    try {
      final response = await remoteDataSource.getPertemuanList(
        kelasId: kelasId,
        tahunAkademikId: tahunAkademikId,
      );
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AdminPertemuanModel>> getPertemuanDetail(int id) async {
    try {
      final response = await remoteDataSource.getPertemuanDetail(id);
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updatePertemuan(
    int pertemuanId,
    String topikMateri,
    String? catatanDosen,
  ) async {
    try {
      await remoteDataSource.updatePertemuan(pertemuanId, {
        'topik_materi': topikMateri,
        if (catatanDosen != null) 'catatan_dosen': catatanDosen,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> restartPertemuan(int pertemuanId) async {
    try {
      await remoteDataSource.restartPertemuan(pertemuanId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelPertemuan(int pertemuanId) async {
    try {
      await remoteDataSource.cancelPertemuan(pertemuanId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
