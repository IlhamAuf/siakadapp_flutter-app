import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/nilai.dart';

abstract class NilaiRepository {
  Future<Either<Failure, List<Nilai>>> getNilai({int? tahunAkademikId});
  Future<Either<Failure, KHS>> getKHS(int tahunAkademikId);
  Future<Either<Failure, Transkrip>> getTranskrip();
  
  // ========== DOSEN METHODS (NEW v2.0) ==========
  
  /// Input nilai untuk satu mahasiswa
  Future<Either<Failure, List<Nilai>>> inputNilai({
    required int krsId,
    double? nilaiTugas,
    double? nilaiUts,
    double? nilaiUas,
  });
  
  /// Update nilai mahasiswa yang sudah ada
  Future<Either<Failure, List<Nilai>>> updateNilai({
    required int krsId,
    double? nilaiTugas,
    double? nilaiUts,
    double? nilaiUas,
  });
  
  /// Get semua nilai mahasiswa dalam satu kelas
  Future<Either<Failure, List<NilaiKelas>>> getNilaiByKelas(int kelasId);
  
  /// Bulk input nilai untuk multiple mahasiswa
  Future<Either<Failure, BulkNilaiResult>> bulkInputNilai({
    required List<NilaiInputData> nilaiList,
  });
}

/// Data class untuk input nilai
class NilaiInputData {
  final int krsId;
  final double? nilaiTugas;
  final double? nilaiUts;
  final double? nilaiUas;

  NilaiInputData({
    required this.krsId,
    this.nilaiTugas,
    this.nilaiUts,
    this.nilaiUas,
  });

  Map<String, dynamic> toJson() => {
    'krs_id': krsId,
    if (nilaiTugas != null) 'nilai_tugas': nilaiTugas,
    if (nilaiUts != null) 'nilai_uts': nilaiUts,
    if (nilaiUas != null) 'nilai_uas': nilaiUas,
  };
}

/// Result class untuk bulk input
class BulkNilaiResult {
  final List<Nilai> data;
  final int successCount;
  final int failedCount;

  BulkNilaiResult({
    required this.data,
    required this.successCount,
    required this.failedCount,
  });
}

/// Entity untuk nilai per kelas (dosen view)
class NilaiKelas {
  final int krsId;
  final int mahasiswaId;
  final String namaMahasiswa;
  final String nim;
  final String kodeMk;
  final String namaMk;
  final int sks;
  final double? nilaiTugas;
  final double? nilaiUts;
  final double? nilaiUas;
  final double? nilaiAkhir;
  final String? nilaiHuruf;
  final bool sudahDiproses;

  NilaiKelas({
    required this.krsId,
    required this.mahasiswaId,
    required this.namaMahasiswa,
    required this.nim,
    required this.kodeMk,
    required this.namaMk,
    required this.sks,
    this.nilaiTugas,
    this.nilaiUts,
    this.nilaiUas,
    this.nilaiAkhir,
    this.nilaiHuruf,
    required this.sudahDiproses,
  });
}

