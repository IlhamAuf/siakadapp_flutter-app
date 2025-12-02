import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/mahasiswa_model.dart';

abstract class MahasiswaRepository {
  Future<Either<Failure, List<MahasiswaModel>>> getAllMahasiswa({
    int? page,
    int? perPage,
    String? query,
  });
  Future<Either<Failure, MahasiswaModel>> getProfile();
  Future<Either<Failure, MahasiswaModel>> getMahasiswaById(int id);
  Future<Either<Failure, List<MahasiswaModel>>> getMahasiswaByProdi(
    int prodiId,
  );
  Future<Either<Failure, List<MahasiswaModel>>> getMahasiswaByAngkatan(
    int angkatan,
  );
  Future<Either<Failure, MahasiswaModel>> createMahasiswa({
    required int prodiId,
    int? dosenPaId,
    required String nim,
    required String namaMahasiswa,
    required int angkatan,
    required String email,
    required String noTelp,
    required String alamat,
    required String statusMahasiswa,
  });
  Future<Either<Failure, MahasiswaModel>> updateMahasiswa({
    required int id,
    required int prodiId,
    int? dosenPaId,
    required String nim,
    required String namaMahasiswa,
    required int angkatan,
    required String email,
    required String noTelp,
    required String alamat,
    required String statusMahasiswa,
  });
  Future<Either<Failure, MahasiswaModel>> updateProfile({
    String? email,
    String? noTelp,
    String? alamat,
    String? fotoUrl,
  });
  Future<Either<Failure, void>> deleteMahasiswa(int id);
}
