import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/kelas.dart';

abstract class KelasRepository {
  Future<Either<Failure, List<Kelas>>> getKelas();
  Future<Either<Failure, List<Kelas>>> getStudentKelas();
  Future<Either<Failure, Kelas>> getKelasById(int id);
  Future<Either<Failure, Kelas>> createKelas(Kelas kelas);
  Future<Either<Failure, Kelas>> updateKelas(Kelas kelas);
  Future<Either<Failure, void>> deleteKelas(int id);
}
