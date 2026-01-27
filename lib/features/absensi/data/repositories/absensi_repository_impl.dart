import 'dart:io'; // Add dart:io
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/absensi.dart';
import '../models/pertemuan_model.dart';
import '../../domain/repositories/absensi_repository.dart';
import '../datasources/absensi_remote_datasource.dart';
import '../models/absensi_model.dart';

@LazySingleton(as: AbsensiRepository)
class AbsensiRepositoryImpl implements AbsensiRepository {
  final AbsensiRemoteDataSource remoteDataSource;
  final Dio dio; // Inject Dio directly

  AbsensiRepositoryImpl(this.remoteDataSource, @Named('dio') this.dio);

  @override
  Future<Either<Failure, void>> absenMasuk(Absensi absensi) async {
    try {
      if (absensi.fotoFile == null) {
        return const Left(ValidationFailure('Foto wajib diisi'));
      }
      
      // Manual FormData request to support Web (File path issue) & Mobile
      final formData = FormData.fromMap({
        'pertemuan_id': absensi.pertemuanId,
        'status_kehadiran': absensi.statusKehadiran,
        'latitude': absensi.latitude ?? 0.0,
        'longitude': absensi.longitude ?? 0.0,
        'foto': MultipartFile.fromBytes(
          await absensi.fotoFile!.readAsBytes(),
          filename: absensi.fotoFile!.name,
        ),
        if (absensi.catatan != null) 'catatan': absensi.catatan,
      });

      await dio.post(
        '/my/absensi',  // ✅ Fixed: use /my/ prefix for mahasiswa endpoint
        data: formData,
      );

      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AbsensiModel>>> getAbsensiByKrs(int krsId) async {
    try {
      final response = await remoteDataSource.getAbsensiByKrs(krsId);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AbsensiStatsModel>> getAbsensiStats({int? tahunAkademikId}) async {
    try {
      final response = await remoteDataSource.getAbsensiStats(tahunAkademikId);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PertemuanModel>>> getAvailablePertemuan() async {
    try {
      final response = await remoteDataSource.getAvailablePertemuan();
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PertemuanModel?>> getOngoingPertemuan(int kelasId) async {
    try {
      final response = await remoteDataSource.getOngoingPertemuan(kelasId);
      return Right(response.data);
    } on DioException catch (e) {
      // 404 is expected when no ongoing pertemuan
      if (e.response?.statusCode == 404) {
        return const Right(null);
      }
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PertemuanModel>> startPertemuan(int kelasId, {String? topikMateri}) async {
    try {
      final data = {
        'kelas_id': kelasId,
        if (topikMateri != null) 'topik_materi': topikMateri,
      };
      final response = await remoteDataSource.startPertemuan(data: data);
      if (response.data == null) {
        return const Left(ServerFailure('Data pertemuan tidak ditemukan'));
      }
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PertemuanModel>> endPertemuan(int pertemuanId, {String? catatanDosen}) async {
    try {
      final data = catatanDosen != null && catatanDosen.isNotEmpty 
          ? {'catatan_dosen': catatanDosen} 
          : <String, dynamic>{};
      final response = await remoteDataSource.endPertemuan(pertemuanId, data);
      if (response.data == null) {
        return const Left(ServerFailure('Data pertemuan tidak ditemukan'));
      }
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Failure _handleDioError(DioException e) {
    if (e.response?.statusCode == 401) {
      return const UnauthorizedFailure();
    } else if (e.response?.statusCode == 404) {
      return const NotFoundFailure();
    } else if (e.response?.statusCode == 400) {
      return ValidationFailure(
        (e.response?.data?['error'] as String?) ??
        (e.response?.data?['message'] as String?) ??
        'Data tidak valid',
      );
    } else if (e.error is NetworkException) {
      return const NetworkFailure();
    }
    return ServerFailure(
      (e.response?.data?['error'] as String?) ??
      (e.response?.data?['message'] as String?) ??
      'Terjadi kesalahan pada server',
    );
  }
}
