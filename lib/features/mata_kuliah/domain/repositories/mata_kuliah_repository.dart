import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/mata_kuliah_model.dart';

abstract class MataKuliahRepository {
  Future<Either<Failure, List<MataKuliahModel>>> getAllMataKuliah({String? query});
  Future<Either<Failure, MataKuliahModel>> getMataKuliahById(int id);
  Future<Either<Failure, List<MataKuliahModel>>> getMataKuliahByKurikulum(
    int kurikulumId,
  );
  Future<Either<Failure, MataKuliahModel>> createMataKuliah({
    required int kurikulumId,
    required String kodeMk,
    required String namaMk,
    required int sks,
    required int semesterWajib,
    required String tipeMk,
    String? deskripsi,
  });
  Future<Either<Failure, MataKuliahModel>> updateMataKuliah({
    required int id,
    required int kurikulumId,
    required String kodeMk,
    required String namaMk,
    required int sks,
    required int semesterWajib,
    required String tipeMk,
    String? deskripsi,
  });
  Future<Either<Failure, void>> deleteMataKuliah(int id);
}
