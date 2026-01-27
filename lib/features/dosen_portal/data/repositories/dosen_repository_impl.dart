import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../kelas/data/models/kelas_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../tugas/data/models/tugas_model.dart';
import '../../../tugas/data/models/tugas_model.dart';
import '../../../tugas/data/models/submission_model.dart';
import '../../../tugas/data/models/submission_model.dart';
import '../../../dosen/data/models/dosen_model.dart';
import '../../../krs/data/models/krs_model.dart';
import '../../domain/repositories/dosen_repository.dart';
import '../datasources/dosen_remote_datasource.dart';
import '../models/dosen_absensi_model.dart';

@LazySingleton(as: DosenRepository)
class DosenRepositoryImpl implements DosenRepository {
  final DosenRemoteDataSource remoteDataSource;

  DosenRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<KelasModel>>> getDosenKelas() async {
    try {
      final response = await remoteDataSource.getDosenKelas();
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<JadwalModel>>> getJadwalByKelas(int kelasId) async {
    try {
      final response = await remoteDataSource.getJadwalByKelas(kelasId);
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TugasModel>>> getTugasByKelas(int kelasId) async {
    try {
      final response = await remoteDataSource.getTugasByKelas(kelasId);
      // Handle null data case - API returns null when there are no tugas
      if (response.data == null) {
        return const Right([]);
      }
      // Map dynamic list to TugasModel list
      final List<TugasModel> tugasList = (response.data as List)
          .map((e) => TugasModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return Right(tugasList);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SubmissionModel>>> getSubmissionsByTugas(int tugasId) async {
    try {
      final response = await remoteDataSource.getSubmissionsByTugas(tugasId);
      final List<SubmissionModel> list = (response.data as List)
          .map((e) => SubmissionModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return Right(list);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> gradeSubmission(int submissionId, double nilai, String komentar) async {
    try {
      await remoteDataSource.gradeSubmission(submissionId, {
        'nilai': nilai,
        'komentar_dosen': komentar,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DosenModel>> getProfile() async {
    try {
      final response = await remoteDataSource.getProfile();
      return Right(response.data);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<KrsModel>>> getAllKrs() async {
    try {
      final response = await remoteDataSource.getAllKrs();
      final List<KrsModel> list = (response.data as List)
          .map((e) => KrsModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return Right(list);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> approveKrs(int krsId, bool disetujui, String catatan) async {
    try {
      await remoteDataSource.approveKrs(krsId, {
        'krs_id': krsId,  // Backend requires this despite being in path
        'disetujui': disetujui,
        'alasan_penolakan': catatan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createJadwal(int kelasId, String hari, String jamMulai, String jamSelesai, String ruangan) async {
    try {
      // Backend expects timestamp, so we prepend a dummy date
      final dummyDate = '2000-01-01';
      final formattedJamMulai = '$dummyDate $jamMulai:00';
      final formattedJamSelesai = '$dummyDate $jamSelesai:00';

      await remoteDataSource.createJadwal({
        'kelas_id': kelasId,
        'hari': hari,
        'jam_mulai': formattedJamMulai,
        'jam_selesai': formattedJamSelesai,
        'ruangan': ruangan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createTugas(int kelasId, String judul, String deskripsi, String jenis, String deadline, String fileSoal, int dibuatOleh) async {
    try {
      await remoteDataSource.createTugas({
        'kelas_id': kelasId,
        'judul': judul,
        'deskripsi': deskripsi,
        'jenis': jenis,
        'deadline': deadline,
        'file_soal': fileSoal,
        'dibuat_oleh': dibuatOleh,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // ========== NEW METHODS IMPLEMENTATION v2.0 ==========

  @override
  Future<Either<Failure, void>> updateJadwal(int jadwalId, String hari, String jamMulai, String jamSelesai, String ruangan) async {
    try {
      final dummyDate = '2000-01-01';
      final formattedJamMulai = '$dummyDate $jamMulai:00';
      final formattedJamSelesai = '$dummyDate $jamSelesai:00';

      await remoteDataSource.updateJadwal(jadwalId, {
        'hari': hari,
        'jam_mulai': formattedJamMulai,
        'jam_selesai': formattedJamSelesai,
        'ruangan': ruangan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteJadwal(int jadwalId) async {
    try {
      await remoteDataSource.deleteJadwal(jadwalId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateTugas(int tugasId, String judul, String deskripsi, String deadline) async {
    try {
      await remoteDataSource.updateTugas(tugasId, {
        'judul': judul,
        'deskripsi': deskripsi,
        'deadline': deadline,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTugas(int tugasId) async {
    try {
      await remoteDataSource.deleteTugas(tugasId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DosenModel>> updateDosenProfile(String email, String noTelp) async {
    try {
      final response = await remoteDataSource.updateDosenProfile({
        'email': email,
        'no_telp': noTelp,
      });
      return Right(response.data);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<dynamic>>> getMahasiswaBimbingan() async {
    try {
      final response = await remoteDataSource.getMahasiswaBimbingan();
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<JadwalModel>>> getMyTeachingSchedule() async {
    try {
      final response = await remoteDataSource.getMyTeachingSchedule();
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // ========== VALIDASI ABSENSI IMPLEMENTATION ==========

  @override
  Future<Either<Failure, List<DosenAbsensiModel>>> getAbsensiByPertemuan(int pertemuanId) async {
    try {
      final response = await remoteDataSource.getAbsensiByPertemuan(pertemuanId);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> validateAbsensi(int absensiId, bool isValid, String? catatan) async {
    try {
      await remoteDataSource.validateAbsensi(absensiId, {
        'is_valid': isValid,
        if (catatan != null) 'catatan': catatan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, int>>> bulkValidateAbsensi(int pertemuanId, List<Map<String, dynamic>> validations) async {
    try {
      final response = await remoteDataSource.bulkValidateAbsensi({
        'pertemuan_id': pertemuanId,
        'validations': validations,
      });
      // Extract response data
      final data = response.data as Map<String, dynamic>?;
      return Right({
        'total_processed': (data?['total_processed'] as num?)?.toInt() ?? validations.length,
        'total_valid': (data?['total_valid'] as num?)?.toInt() ?? 0,
        'total_invalid': (data?['total_invalid'] as num?)?.toInt() ?? 0,
      });
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

