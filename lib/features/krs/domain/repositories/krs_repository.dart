import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/krs.dart';

abstract class KrsRepository {
  Future<Either<Failure, List<Krs>>> getAllKrs();
  Future<Either<Failure, Krs>> getKrsById(int id);
  Future<Either<Failure, List<Krs>>> getKrsByMahasiswa(int mahasiswaId);
  Future<Either<Failure, Krs>> createKrs(Krs krs);
  Future<Either<Failure, Krs>> approveKrs(int id, String statusPersetujuan, bool disetujuiOlehDosenPa);
  Future<Either<Failure, void>> deleteKrs(int id);
  Future<Either<Failure, List<Krs>>> getStudentKrs(int mahasiswaId);
  Future<Either<Failure, Krs>> createStudentKrs(Krs krs);
  Future<Either<Failure, void>> deleteStudentKrs(int id);
}
