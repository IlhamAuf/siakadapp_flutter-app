import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/program_studi_model.dart';

abstract class ProgramStudiRepository {
  Future<Either<Failure, List<ProgramStudiModel>>> getAllProgramStudi();
  Future<Either<Failure, ProgramStudiModel>> getProgramStudiById(int id);
  Future<Either<Failure, List<ProgramStudiModel>>> getProgramStudiByFakultas(
    int fakultasId,
  );
  Future<Either<Failure, ProgramStudiModel>> createProgramStudi({
    required int fakultasId,
    required String kodeProdi,
    required String namaProdi,
    required String jenjang,
  });
  Future<Either<Failure, ProgramStudiModel>> updateProgramStudi({
    required int id,
    required int fakultasId,
    required String kodeProdi,
    required String namaProdi,
    required String jenjang,
  });
  Future<Either<Failure, void>> deleteProgramStudi(int id);
}
