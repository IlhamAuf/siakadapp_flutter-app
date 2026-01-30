import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../data/models/admin_pertemuan_model.dart';
import '../../data/models/admin_jadwal_model.dart';
import '../../data/models/ruangan_model.dart';
import '../../data/models/ruangan_detail_model.dart';
import '../../data/models/conflict_check_model.dart';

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
    int ruanganId,
    String ruangan,
  );

  Future<Either<Failure, List<JadwalModel>>> getJadwalByKelas(int kelasId);

  Future<Either<Failure, void>> updateJadwal(
    int jadwalId,
    String hari,
    String jamMulai,
    String jamSelesai,
    int ruanganId,
    String ruangan,
  );

  Future<Either<Failure, void>> deleteJadwal(int jadwalId);

  // ========== PERTEMUAN MANAGEMENT ==========
  Future<Either<Failure, List<AdminPertemuanModel>>> getPertemuanList({
    int? kelasId,
    int? tahunAkademikId,
  });

  Future<Either<Failure, AdminPertemuanModel>> getPertemuanDetail(int id);

  Future<Either<Failure, void>> createPertemuan({
    required int kelasId,
    int? tahunAkademikId, // Make optional
    required int pertemuanKe,
    required String tanggalPertemuan,
    String? waktuMulai, // Make optional
    String? waktuSelesai, // Make optional
    String? jamMulai, // Add optional HH:MM overrides
    String? jamSelesai, // Add optional HH:MM overrides
    int? ruanganId, // Make optional
    String? status, // Add optional status
    String? topikMateri, // Add optional topik
    String? catatanDosen, // Add optional catatan
  });

  Future<Either<Failure, void>> generatePertemuanBulk({
    required int kelasId,
    required int tahunAkademikId,
    required int dariPertemuan,
    required int sampaiPertemuan,
    required String tanggalMulai,
    required String waktuMulai,
    required String waktuSelesai,
    required int ruanganId,
  });

  Future<Either<Failure, void>> updatePertemuan(
    int pertemuanId, {
    int? pertemuanKe,
    String? tanggalPertemuan,
    String? status,
    String? topikMateri,
    String? catatanDosen,
    int? ruanganId,
    String? jamMulai,
    String? jamSelesai,
  });

  Future<Either<Failure, void>> restartPertemuan(int pertemuanId);

  Future<Either<Failure, void>> cancelPertemuan(int pertemuanId);

  // ========== RUANGAN MANAGEMENT ==========
  
  Future<Either<Failure, List<RuanganDetailModel>>> getAllRuangan({bool? activeOnly});

  Future<Either<Failure, List<RuanganModel>>> getAvailableRuangan();

  Future<Either<Failure, void>> createRuangan({
    required String kodeRuangan,
    required String namaRuangan,
    int? kapasitas,
    String? gedung,
    int? lantai,
    String? fasilitas,
  });

  Future<Either<Failure, void>> updateRuangan(
    int ruanganId, {
    String? namaRuangan,
    int? kapasitas,
    String? gedung,
    int? lantai,
    String? fasilitas,
    bool? isActive,
  });

  Future<Either<Failure, void>> deleteRuangan(int ruanganId);

  Future<Either<Failure, ConflictCheckModel>> checkRuanganConflict(
    int ruanganId,
    String hari,
    String jamMulai,
    String jamSelesai, {
    int? excludeJadwalId,
  });
}
