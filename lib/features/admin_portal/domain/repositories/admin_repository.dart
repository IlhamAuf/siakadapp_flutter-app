import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../data/models/admin_pertemuan_model.dart';
import '../../data/models/admin_jadwal_model.dart';

abstract class AdminRepository {
  // ========== JADWAL MANAGEMENT ==========
  
  Future<Either<Failure, List<AdminJadwalModel>>> getAllJadwal({
    int? tahunAkademikId,
    String? hari,
  });

  Future<Either<Failure, void>> createJadwal(
    int kelasId,
    String hari,
    String jamMulai,
    String jamSelesai,
    String ruangan,
  );

  Future<Either<Failure, List<JadwalModel>>> getJadwalByKelas(int kelasId);

  Future<Either<Failure, void>> updateJadwal(
    int jadwalId,
    String hari,
    String jamMulai,
    String jamSelesai,
    String ruangan,
  );

  Future<Either<Failure, void>> deleteJadwal(int jadwalId);

  // ========== PERTEMUAN MANAGEMENT ==========
  Future<Either<Failure, List<AdminPertemuanModel>>> getPertemuanList({
    int? kelasId,
    int? tahunAkademikId,
  });

  Future<Either<Failure, AdminPertemuanModel>> getPertemuanDetail(int id);

  Future<Either<Failure, void>> updatePertemuan(
    int pertemuanId,
    String topikMateri,
    String? catatanDosen,
  );

  Future<Either<Failure, void>> restartPertemuan(int pertemuanId);

  Future<Either<Failure, void>> cancelPertemuan(int pertemuanId);
}
