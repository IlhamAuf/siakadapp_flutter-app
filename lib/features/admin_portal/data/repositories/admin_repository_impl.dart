import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/admin_remote_datasource.dart';
import '../models/admin_pertemuan_model.dart';
import '../models/admin_jadwal_model.dart';
import '../models/ruangan_model.dart';
import '../models/ruangan_detail_model.dart';
import '../models/conflict_check_model.dart';

@LazySingleton(as: AdminRepository)
class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource remoteDataSource;

  AdminRepositoryImpl(this.remoteDataSource);

  String _extractError(DioException e) {
    if (e.response?.data is Map) {
      final data = e.response?.data as Map<String, dynamic>;
      return data['message'] ?? data['error'] ?? e.message ?? 'Terjadi kesalahan server';
    }
    return e.message ?? 'Terjadi kesalahan server';
  }

  // ========== JADWAL MANAGEMENT ==========

  @override
  Future<Either<Failure, List<AdminJadwalModel>>> getAllJadwal({
    int? tahunAkademikId,
    String? hari,
  }) async {
    try {
      final response = await remoteDataSource.getAllJadwal(
        tahunAkademikId: tahunAkademikId,
        hari: hari,
      );
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createJadwal(
    int kelasId,
    String hari,
    String jamMulai,
    String jamSelesai,
    int ruanganId,
    String ruangan,
  ) async {
    try {
      await remoteDataSource.createJadwal({
        'kelas_id': kelasId,
        'hari': hari,
        'jam_mulai': jamMulai,
        'jam_selesai': jamSelesai,
        'ruangan_id': ruanganId,
        'ruangan': ruangan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<JadwalModel>>> getJadwalByKelas(int kelasId) async {
    try {
      final response = await remoteDataSource.getJadwalByKelas(kelasId);
      final allJadwal = response.data ?? [];
      // Filter client-side to be safe
      final filteredJadwal = allJadwal.where((j) => j.kelasId == kelasId).toList();
      return Right(filteredJadwal);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateJadwal(
    int jadwalId,
    String hari,
    String jamMulai,
    String jamSelesai,
    int ruanganId,
    String ruangan,
  ) async {
    try {
      await remoteDataSource.updateJadwal(jadwalId, {
        'hari': hari,
        'jam_mulai': jamMulai,
        'jam_selesai': jamSelesai,
        'ruangan_id': ruanganId,
        'ruangan': ruangan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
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
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // ========== PERTEMUAN MANAGEMENT ==========

  @override
  Future<Either<Failure, List<AdminPertemuanModel>>> getPertemuanList({
    int? kelasId,
    int? tahunAkademikId,
  }) async {
    try {
      // Try to get actual meetings first
      final response = await remoteDataSource.getPertemuanList(
        kelasId: kelasId,
        tahunAkademikId: tahunAkademikId,
      );
      
      var resultList = response.data ?? [];
      
      if (resultList.isEmpty) {
        // If no meetings found and we have a kelasId, try the jadwal endpoint as suggested by user
        if (kelasId != null) {
          final jadwalResponse = await remoteDataSource.getJadwalByKelas(kelasId);
          if (jadwalResponse.data != null && jadwalResponse.data!.isNotEmpty) {
            // Map JadwalModel to AdminPertemuanModel as a fallback/template
            resultList = jadwalResponse.data!.asMap().entries.map((entry) {
              final idx = entry.key;
              final j = entry.value;
              return AdminPertemuanModel(
                pertemuanId: j.jadwalId, // Using jadwalId as placeholder
                pertemuanKe: idx + 1,
                kelasId: j.kelasId,
                namaKelas: j.namaKelas,
                mataKuliah: j.mataKuliah,
                kodeMk: j.kodeMk,
                tanggalPertemuan: null, 
                jamTerjadwal: '${j.jamMulai} - ${j.jamSelesai}',
                status: 'Scheduled',
                dosenNama: j.dosen,
              );
            }).toList();
          }
        }
      }

      // Client-side filtering
      if (kelasId != null) {
        resultList = resultList.where((p) => p.kelasId == kelasId).toList();
      }

      return Right(resultList);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AdminPertemuanModel>> getPertemuanDetail(int id) async {
    try {
      final response = await remoteDataSource.getPertemuanDetail(id);
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createPertemuan({
    required int kelasId,
    int? tahunAkademikId,
    required int pertemuanKe,
    required String tanggalPertemuan,
    String? waktuMulai,
    String? waktuSelesai,
    String? jamMulai,
    String? jamSelesai,
    int? ruanganId,
    String? status,
    String? topikMateri,
    String? catatanDosen,
  }) async {
    try {
      final body = {
        'kelas_id': kelasId,
        'pertemuan_ke': pertemuanKe,
        'tanggal_pertemuan': tanggalPertemuan,
      };

      if (tahunAkademikId != null) body['tahun_akademik_id'] = tahunAkademikId;
      if (ruanganId != null) body['ruangan_id'] = ruanganId;
      if (status != null) body['status'] = status;
      if (topikMateri != null) body['topik_materi'] = topikMateri;
      if (catatanDosen != null) body['catatan_dosen'] = catatanDosen;
      if (jamMulai != null) body['jam_mulai'] = jamMulai;
      if (jamSelesai != null) body['jam_selesai'] = jamSelesai;

      // Handle legacy full timestamp if provided and no specific HH:MM override
      if (waktuMulai != null && jamMulai == null) {
         // If it's already full ISO string, pass as is or extract?
         // API docs say 'jam_mulai' (HH:MM) is for override.
         // But legacy internal usage passed 'waktu_mulai' (ISO).
         // If datasource expects exactly 'waktu_mulai', let's see.
         // Datasource actually sends map.
         // Docs say: 
         // POST /api/v1/pertemuan
         // fields matches body.
         // So if we have legacy 'waktu_mulai' (full timestamp), we might need to converting it to HH:MM if API only accepts jam_mulai?
         // WAIT. Docs say:
         // jam_mulai: HH:MM (Optional: Override Waktu)
         // It doesn't explicitly ban 'waktu_mulai'. But let's stick to doc: 
         // Create Pertemuan (Manual) -> jam_mulai
         // So we should try to use jam_mulai if possible.
         // If the user of this repo passes formattedWaktuMulai (full ISO), we might be sending it to 'waktu_mulai' key which MIGHT NOT be in the new spec?
         // Breaking Changes section didn't mention POST /api/v1/pertemuan changing for admin, but it lists "New Admin Endpoints".
         // Let's assume we should send what the doc says.
         // Doc schema: jam_mulai, jam_selesai.
         // We should map existing usages.
      }
      
      // If we are given full timestamp strings (old way), we might need to send them as is if the backend still supports it, OR extract time.
      // However, looking at the doc:
      // Request Body: jam_mulai (HH:MM), jam_selesai (HH:MM).
      // It DOES NOT list waktu_mulai/waktu_selesai in the request body table for Create Manual at line 88.
      
      // So I should stick to what's in the doc.
      // But wait, the `createPertemuan` in `admin_remote_datasource.dart` signature is:
      // createPertemuan(@Body() Map<String, dynamic> body)
      // So I can send whatever key I want.
      
      // I will implement logic: if `jamMulai` is provided, use it. If not, and `waktuMulai` is provided, try to extract HH:MM or send it if it was allowed.
      // Safest bet based on doc: only send `jam_mulai`.
     
      // Wait, if I am calling this from `GeneratePertemuanBulk`, it passes `waktuMulai` as full string.
      // Oh wait, `GeneratePertemuanBulk` is a different endpoint `/pertemuan/bulk`.
      // `createPertemuan` is for single.
      
      // The current code builds `formattedWaktuMulai` = `${tanggalPertemuan}T$waktuMulai:00+07:00`.
      // This implies `waktuMulai` was passed as `HH:MM` in the `admin_bloc` previously? 
      // Let's check `admin_bloc.dart` -> `CreatePertemuan` event.
      // `waktuMulai: event.waktuMulai`.
      // The frontend UI probably sends HH:MM.
      
      // Let's look at `admin_repository_impl` lines 167:
      // final formattedWaktuMulai = '${tanggalPertemuan}T$waktuMulai:00+07:00';
      // This confirms `waktuMulai` arg IS `HH:MM`.
      
      // So I should rename `waktuMulai` to `jamMulai` to be clear, OR just map it.
      
      if (jamMulai != null) {
          body['jam_mulai'] = jamMulai;
      } else if (waktuMulai != null) {
          // Assuming waktuMulai is HH:MM based on previous usage
          body['jam_mulai'] = waktuMulai;
      }
      
       if (jamSelesai != null) {
          body['jam_selesai'] = jamSelesai;
      } else if (waktuSelesai != null) {
          body['jam_selesai'] = waktuSelesai;
      }

      await remoteDataSource.createPertemuan(body);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> generatePertemuanBulk({
    required int kelasId,
    required int tahunAkademikId,
    required int dariPertemuan,
    required int sampaiPertemuan,
    required String tanggalMulai,
    required String waktuMulai,
    required String waktuSelesai,
    required int ruanganId,
  }) async {
    try {
      final formattedWaktuMulai = '${tanggalMulai}T$waktuMulai:00+07:00';
      final formattedWaktuSelesai = '${tanggalMulai}T$waktuSelesai:00+07:00';

      await remoteDataSource.generatePertemuanBulk({
        'kelas_id': kelasId,
        'tahun_akademik_id': tahunAkademikId,
        'dari_pertemuan': dariPertemuan,
        'sampai_pertemuan': sampaiPertemuan,
        'tanggal_mulai': tanggalMulai,
        'waktu_mulai': formattedWaktuMulai,
        'waktu_selesai': formattedWaktuSelesai,
        'ruangan_id': ruanganId,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updatePertemuan(
    int pertemuanId, {
    int? pertemuanKe,
    String? tanggalPertemuan,
    String? status,
    String? topikMateri,
    String? catatanDosen,
    int? ruanganId,
    String? jamMulai,
    String? jamSelesai,
  }) async {
    try {
      final body = <String, dynamic>{
        if (pertemuanKe != null) 'pertemuan_ke': pertemuanKe,
        if (tanggalPertemuan != null) 'tanggal_pertemuan': tanggalPertemuan,
        if (status != null) 'status': status,
        if (topikMateri != null) 'topik_materi': topikMateri,
        if (catatanDosen != null) 'catatan_dosen': catatanDosen,
        if (ruanganId != null) 'ruangan_id': ruanganId,
        if (jamMulai != null) 'jam_mulai': jamMulai,
        if (jamSelesai != null) 'jam_selesai': jamSelesai,
      };

      await remoteDataSource.updatePertemuan(pertemuanId, body);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> restartPertemuan(int pertemuanId) async {
    try {
      await remoteDataSource.restartPertemuan(pertemuanId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelPertemuan(int pertemuanId) async {
    try {
      await remoteDataSource.cancelPertemuan(pertemuanId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // ========== RUANGAN MANAGEMENT ==========

  @override
  Future<Either<Failure, List<RuanganDetailModel>>> getAllRuangan({bool? activeOnly}) async {
    try {
      final response = await remoteDataSource.getAllRuangan(activeOnly: activeOnly);
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<RuanganModel>>> getAvailableRuangan() async {
    try {
      final response = await remoteDataSource.getAvailableRuangan();
      return Right(response.data ?? []);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createRuangan({
    required String kodeRuangan,
    required String namaRuangan,
    int? kapasitas,
    String? gedung,
    int? lantai,
    String? fasilitas,
  }) async {
    try {
      await remoteDataSource.createRuangan({
        'kode_ruangan': kodeRuangan,
        'nama_ruangan': namaRuangan,
        if (kapasitas != null) 'kapasitas': kapasitas,
        if (gedung != null && gedung.isNotEmpty) 'gedung': gedung,
        if (lantai != null) 'lantai': lantai,
        if (fasilitas != null && fasilitas.isNotEmpty) 'fasilitas': fasilitas,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateRuangan(
    int ruanganId, {
    String? namaRuangan,
    int? kapasitas,
    String? gedung,
    int? lantai,
    String? fasilitas,
    bool? isActive,
  }) async {
    try {
      await remoteDataSource.updateRuangan(ruanganId, {
        if (namaRuangan != null) 'nama_ruangan': namaRuangan,
        if (kapasitas != null) 'kapasitas': kapasitas,
        if (gedung != null) 'gedung': gedung,
        if (lantai != null) 'lantai': lantai,
        if (fasilitas != null) 'fasilitas': fasilitas,
        if (isActive != null) 'is_active': isActive,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteRuangan(int ruanganId) async {
    try {
      await remoteDataSource.deleteRuangan(ruanganId);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ConflictCheckModel>> checkRuanganConflict(
    int ruanganId,
    String hari,
    String jamMulai,
    String jamSelesai, {
    int? excludeJadwalId,
  }) async {
    try {
      final response = await remoteDataSource.checkRuanganConflict({
        'ruangan_id': ruanganId,
        'hari': hari,
        'jam_mulai': jamMulai,
        'jam_selesai': jamSelesai,
        if (excludeJadwalId != null) 'exclude_jadwal_id': excludeJadwalId,
      });
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
