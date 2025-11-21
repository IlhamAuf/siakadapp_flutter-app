import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/tahun_akademik_model.dart';

abstract class TahunAkademikRepository {
  Future<Either<Failure, List<TahunAkademikModel>>> getAllTahunAkademik();
  Future<Either<Failure, TahunAkademikModel>> getTahunAkademikById(int id);
  Future<Either<Failure, TahunAkademikModel>> getActiveTahunAkademik();
  Future<Either<Failure, TahunAkademikModel>> createTahunAkademik({
    required String kodeTahun,
    required String namaTahun,
    required String semester,
    required String statusKrs,
    required String statusPenilaian,
  });
  Future<Either<Failure, TahunAkademikModel>> updateTahunAkademik({
    required int id,
    required String kodeTahun,
    required String namaTahun,
    required String semester,
    required String statusKrs,
    required String statusPenilaian,
  });
  Future<Either<Failure, void>> deleteTahunAkademik(int id);
}
