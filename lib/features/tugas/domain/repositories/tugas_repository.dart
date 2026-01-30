import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../features/krs/domain/entities/krs.dart';
import '../entities/pengumpulan.dart';
import '../entities/tugas.dart';

abstract class TugasRepository {
  Future<Either<Failure, List<Tugas>>> getTugasByMahasiswa();
  Future<Either<Failure, List<Tugas>>> getTugasByKelas(int kelasId);
  Future<Either<Failure, Tugas>> getTugasDetail(int id);
  Future<Either<Failure, List<Pengumpulan>>> getTugasSubmissions(int id);
  Future<Either<Failure, List<Krs>>> getStudentClasses();
  Future<Either<Failure, Tugas>> createTugas(Tugas tugas);
  Future<Either<Failure, void>> submitTugas(int id, String fileTugas, String catatan);
  Future<Either<Failure, void>> gradeTugas(int id, double nilai, String komentarDosen);
}
