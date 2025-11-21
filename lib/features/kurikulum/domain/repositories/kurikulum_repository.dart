import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/kurikulum_model.dart';

abstract class KurikulumRepository {
  Future<Either<Failure, List<KurikulumModel>>> getAllKurikulum();
  Future<Either<Failure, KurikulumModel>> getKurikulumById(int id);
  Future<Either<Failure, List<KurikulumModel>>> getKurikulumByProdi(
    int prodiId,
  );
  Future<Either<Failure, KurikulumModel>> createKurikulum({
    required int prodiId,
    required String kodeKurikulum,
    required String namaKurikulum,
    required int tahunMulai,
    required bool statusKurikulum,
  });
  Future<Either<Failure, KurikulumModel>> updateKurikulum({
    required int id,
    required int prodiId,
    required String kodeKurikulum,
    required String namaKurikulum,
    required int tahunMulai,
    required bool statusKurikulum,
  });
  Future<Either<Failure, void>> deleteKurikulum(int id);
}
