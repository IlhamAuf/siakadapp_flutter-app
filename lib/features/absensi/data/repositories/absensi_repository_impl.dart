import 'dart:io'; // Add dart:io
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/absensi.dart';
import '../../domain/entities/next_meeting.dart';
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
        'krs_id': absensi.krsId,
        'pertemuan_ke': absensi.pertemuanKe,
        'latitude': absensi.latitude ?? 0.0,
        'longitude': absensi.longitude ?? 0.0,
        'status_kehadiran': absensi.statusKehadiran, // Fixed key name
        'foto': MultipartFile.fromBytes(
          await absensi.fotoFile!.readAsBytes(),
          filename: absensi.fotoFile!.name,
        ),
      });

      await dio.post(
        '/my/absensi',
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
  Future<Either<Failure, NextMeeting>> getNextMeeting(int krsId) async {
    try {
      final response = await remoteDataSource.getNextMeeting(krsId);
      if (response.data == null) {
        return const Left(ServerFailure('Data meeting tidak ditemukan'));
      }
      return Right(response.data!.toEntity());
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
