import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/fakultas_model.dart';

abstract class FakultasRepository {
  Future<Either<Failure, List<FakultasModel>>> getAllFakultas();
  Future<Either<Failure, FakultasModel>> getFakultasById(int id);
  Future<Either<Failure, FakultasModel>> createFakultas({
    required String kodeFakultas,
    required String namaFakultas,
  });
  Future<Either<Failure, FakultasModel>> updateFakultas({
    required int id,
    required String kodeFakultas,
    required String namaFakultas,
  });
  Future<Either<Failure, void>> deleteFakultas(int id);
}
