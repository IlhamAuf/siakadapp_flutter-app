import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/absensi.dart';
import '../../data/models/absensi_model.dart';
import '../../data/models/pertemuan_model.dart';

abstract class AbsensiRepository {
  Future<Either<Failure, void>> absenMasuk(Absensi absensi);
  Future<Either<Failure, List<AbsensiModel>>> getAbsensiByKrs(int krsId);
  Future<Either<Failure, AbsensiStatsModel>> getAbsensiStats({int? tahunAkademikId});
  Future<Either<Failure, List<PertemuanModel>>> getAvailablePertemuan();
  
  // Dosen methods
  Future<Either<Failure, PertemuanModel?>> getOngoingPertemuan(int kelasId);
  Future<Either<Failure, PertemuanModel>> startPertemuan(int kelasId, {String? topikMateri});
  Future<Either<Failure, PertemuanModel>> endPertemuan(int pertemuanId, {String? catatanDosen});
}

