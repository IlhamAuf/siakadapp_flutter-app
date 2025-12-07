import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/nilai.dart';

abstract class NilaiRepository {
  Future<Either<Failure, List<Nilai>>> getNilai({int? tahunAkademikId});
  Future<Either<Failure, KHS>> getKHS(int tahunAkademikId);
  Future<Either<Failure, Transkrip>> getTranskrip();
}
