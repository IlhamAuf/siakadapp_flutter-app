import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/jadwal_model.dart';

abstract class JadwalRepository {
  Future<Either<Failure, List<JadwalModel>>> getMyJadwal();
  Future<Either<Failure, List<JadwalModel>>> getJadwalByKelas(int kelasId);
}
