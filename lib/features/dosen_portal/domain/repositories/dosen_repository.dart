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
import '../../data/models/dosen_absensi_model.dart';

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
  
  // ========== NEW METHODS v2.0 ==========
  Future<Either<Failure, void>> updateJadwal(int jadwalId, String hari, String jamMulai, String jamSelesai, String ruangan);
  Future<Either<Failure, void>> deleteJadwal(int jadwalId);
  Future<Either<Failure, void>> updateTugas(int tugasId, String judul, String deskripsi, String deadline);
  Future<Either<Failure, void>> deleteTugas(int tugasId);
  Future<Either<Failure, DosenModel>> updateDosenProfile(String email, String noTelp);
  
  // Helper endpoints
  Future<Either<Failure, List<dynamic>>> getMahasiswaBimbingan();
  Future<Either<Failure, List<JadwalModel>>> getMyTeachingSchedule();

  // ========== VALIDASI ABSENSI ==========
  Future<Either<Failure, List<DosenAbsensiModel>>> getAbsensiByPertemuan(int pertemuanId);
  Future<Either<Failure, void>> validateAbsensi(int absensiId, bool isValid, String? catatan);
  Future<Either<Failure, Map<String, int>>> bulkValidateAbsensi(int pertemuanId, List<Map<String, dynamic>> validations);
}

