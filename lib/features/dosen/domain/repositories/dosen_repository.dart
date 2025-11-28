import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/dosen_model.dart';

abstract class DosenRepository {
  Future<Either<Failure, List<DosenModel>>> getAllDosen({String? query});
  Future<Either<Failure, DosenModel>> getDosenById(int id);
  Future<Either<Failure, List<DosenModel>>> getDosenByProdi(int prodiId);
  Future<Either<Failure, DosenModel>> createDosen({
    required int prodiId,
    required String nidn,
    required String namaDosen,
    required String email,
    required String noTelp,
  });
  Future<Either<Failure, DosenModel>> updateDosen({
    required int id,
    required int prodiId,
    required String nidn,
    required String namaDosen,
    required String email,
    required String noTelp,
  });
  Future<Either<Failure, void>> deleteDosen(int id);
}
