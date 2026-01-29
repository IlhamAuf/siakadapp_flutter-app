import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/admin_remote_datasource.dart';
import '../models/admin_pertemuan_model.dart';
import '../models/admin_jadwal_model.dart';
import '../models/ruangan_model.dart';
import '../models/ruangan_detail_model.dart';
import '../models/conflict_check_model.dart';

@LazySingleton(as: AdminRepository)
class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource remoteDataSource;

  AdminRepositoryImpl(this.remoteDataSource);

  String _extractError(DioException e) {
    if (e.response?.data is Map) {
      final data = e.response?.data as Map<String, dynamic>;
      return data['message'] ?? data['error'] ?? e.message ?? 'Terjadi kesalahan server';
    }
    return e.message ?? 'Terjadi kesalahan server';
  }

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
      return Left(ServerFailure(_extractError(e)));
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
    int ruanganId,
    String ruangan,
  ) async {
    try {
      await remoteDataSource.createJadwal({
        'kelas_id': kelasId,
        'hari': hari,
        'jam_mulai': jamMulai,
        'jam_selesai': jamSelesai,
        'ruangan_id': ruanganId,
        'ruangan': ruangan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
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
      return Left(ServerFailure(_extractError(e)));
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
    int ruanganId,
    String ruangan,
  ) async {
    try {
      await remoteDataSource.updateJadwal(jadwalId, {
        'hari': hari,
        'jam_mulai': jamMulai,
        'jam_selesai': jamSelesai,
        'ruangan_id': ruanganId,
        'ruangan': ruangan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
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
      return Left(ServerFailure(_extractError(e)));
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
      return Left(ServerFailure(_extractError(e)));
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
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createPertemuan({
    required int kelasId,
    required int tahunAkademikId,
    required int pertemuanKe,
    required String tanggalPertemuan,
    required String waktuMulai,
    required String waktuSelesai,
    required int ruanganId,
  }) async {
    try {
      // Use ISO8601 format: YYYY-MM-DDTHH:mm:ss+07:00
      final formattedWaktuMulai = '${tanggalPertemuan}T$waktuMulai:00+07:00';
      final formattedWaktuSelesai = '${tanggalPertemuan}T$waktuSelesai:00+07:00';

      await remoteDataSource.createPertemuan({
        'kelas_id': kelasId,
        'tahun_akademik_id': tahunAkademikId,
        'pertemuan_ke': pertemuanKe,
        'tanggal_pertemuan': tanggalPertemuan,
        'waktu_mulai': formattedWaktuMulai,
        'waktu_selesai': formattedWaktuSelesai,
        'ruangan_id': ruanganId,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> generatePertemuanBulk({
    required int kelasId,
    required int tahunAkademikId,
    required int dariPertemuan,
    required int sampaiPertemuan,
    required String tanggalMulai,
    required String waktuMulai,
    required String waktuSelesai,
    required int ruanganId,
  }) async {
    try {
      final formattedWaktuMulai = '${tanggalMulai}T$waktuMulai:00+07:00';
      final formattedWaktuSelesai = '${tanggalMulai}T$waktuSelesai:00+07:00';

      await remoteDataSource.generatePertemuanBulk({
        'kelas_id': kelasId,
        'tahun_akademik_id': tahunAkademikId,
        'dari_pertemuan': dariPertemuan,
        'sampai_pertemuan': sampaiPertemuan,
        'tanggal_mulai': tanggalMulai,
        'waktu_mulai': formattedWaktuMulai,
        'waktu_selesai': formattedWaktuSelesai,
        'ruangan_id': ruanganId,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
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
      return Left(ServerFailure(_extractError(e)));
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
      return Left(ServerFailure(_extractError(e)));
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
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // ========== RUANGAN MANAGEMENT ==========

  @override
  Future<Either<Failure, List<RuanganDetailModel>>> getAllRuangan({bool? activeOnly}) async {
    try {
      final response = await remoteDataSource.getAllRuangan(activeOnly: activeOnly);
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<RuanganModel>>> getAvailableRuangan() async {
    try {
      final response = await remoteDataSource.getAvailableRuangan();
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createRuangan({
    required String kodeRuangan,
    required String namaRuangan,
    int? kapasitas,
    String? gedung,
    int? lantai,
    String? fasilitas,
  }) async {
    try {
      await remoteDataSource.createRuangan({
        'kode_ruangan': kodeRuangan,
        'nama_ruangan': namaRuangan,
        if (kapasitas != null) 'kapasitas': kapasitas,
        if (gedung != null && gedung.isNotEmpty) 'gedung': gedung,
        if (lantai != null) 'lantai': lantai,
        if (fasilitas != null && fasilitas.isNotEmpty) 'fasilitas': fasilitas,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateRuangan(
    int ruanganId, {
    String? namaRuangan,
    int? kapasitas,
    String? gedung,
    int? lantai,
    String? fasilitas,
    bool? isActive,
  }) async {
    try {
      await remoteDataSource.updateRuangan(ruanganId, {
        if (namaRuangan != null) 'nama_ruangan': namaRuangan,
        if (kapasitas != null) 'kapasitas': kapasitas,
        if (gedung != null) 'gedung': gedung,
        if (lantai != null) 'lantai': lantai,
        if (fasilitas != null) 'fasilitas': fasilitas,
        if (isActive != null) 'is_active': isActive,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteRuangan(int ruanganId) async {
    try {
      await remoteDataSource.deleteRuangan(ruanganId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ConflictCheckModel>> checkRuanganConflict(
    int ruanganId,
    String hari,
    String jamMulai,
    String jamSelesai, {
    int? excludeJadwalId,
  }) async {
    try {
      final response = await remoteDataSource.checkRuanganConflict({
        'ruangan_id': ruanganId,
        'hari': hari,
        'jam_mulai': jamMulai,
        'jam_selesai': jamSelesai,
        if (excludeJadwalId != null) 'exclude_jadwal_id': excludeJadwalId,
      });
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
