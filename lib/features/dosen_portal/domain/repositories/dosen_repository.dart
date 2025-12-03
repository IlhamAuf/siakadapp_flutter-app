import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../kelas/data/models/kelas_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../tugas/data/models/tugas_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../tugas/data/models/tugas_model.dart';
import '../../../tugas/data/models/submission_model.dart';
import '../../../dosen/data/models/dosen_model.dart';
import '../../../krs/data/models/krs_model.dart';

abstract class DosenRepository {
  Future<Either<Failure, List<KelasModel>>> getDosenKelas();
  Future<Either<Failure, List<JadwalModel>>> getJadwalByKelas(int kelasId);
  Future<Either<Failure, List<TugasModel>>> getTugasByKelas(int kelasId);
  Future<Either<Failure, List<SubmissionModel>>> getSubmissionsByTugas(int tugasId);
  Future<Either<Failure, void>> gradeSubmission(int submissionId, double nilai, String komentar);
  Future<Either<Failure, DosenModel>> getProfile();
  Future<Either<Failure, List<KrsModel>>> getAllKrs();
  Future<Either<Failure, void>> approveKrs(int krsId, bool disetujui, String catatan);
  Future<Either<Failure, void>> createJadwal(int kelasId, String hari, String jamMulai, String jamSelesai, String ruangan);
  Future<Either<Failure, void>> createTugas(int kelasId, String judul, String deskripsi, String jenis, String deadline, String fileSoal, int dibuatOleh);
}

