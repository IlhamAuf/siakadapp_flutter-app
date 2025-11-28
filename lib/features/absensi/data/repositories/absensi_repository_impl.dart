import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/absensi.dart';
import '../../domain/repositories/absensi_repository.dart';
import '../datasources/absensi_remote_datasource.dart';

@LazySingleton(as: AbsensiRepository)
class AbsensiRepositoryImpl implements AbsensiRepository {
  final AbsensiRemoteDataSource remoteDataSource;

  AbsensiRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, void>> absenMasuk(Absensi absensi) async {
    try {
      await remoteDataSource.absenMasuk({
        'krs_id': absensi.krsId,
        'pertemuan_ke': absensi.pertemuanKe,
        'latitude': absensi.latitude,
        'longitude': absensi.longitude,
        'foto_url': absensi.fotoUrl,
      });
      return const Right(null);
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
