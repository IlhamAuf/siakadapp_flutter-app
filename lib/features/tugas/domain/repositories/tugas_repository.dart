import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/tugas.dart';

abstract class TugasRepository {
  Future<Either<Failure, Tugas>> createTugas(Tugas tugas);
  Future<Either<Failure, void>> submitTugas(int id, String fileTugas, String catatan);
  Future<Either<Failure, void>> gradeTugas(int id, double nilai, String komentarDosen);
}
