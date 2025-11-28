import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/tugas.dart';
import '../../domain/repositories/tugas_repository.dart';
import '../datasources/tugas_remote_datasource.dart';
import '../models/tugas_model.dart';

@LazySingleton(as: TugasRepository)
class TugasRepositoryImpl implements TugasRepository {
  final TugasRemoteDataSource remoteDataSource;

  TugasRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, Tugas>> createTugas(Tugas tugas) async {
    try {
      final response = await remoteDataSource.createTugas({
        'kelas_id': tugas.kelasId,
        'judul': tugas.judul,
        'deskripsi': tugas.deskripsi,
        'deadline': tugas.deadline,
        'jenis': tugas.jenis,
        'file_soal': tugas.fileSoal,
      });
      return Right(response.data!.toEntity());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> submitTugas(int id, String fileTugas, String catatan) async {
    try {
      await remoteDataSource.submitTugas(id, {
        'file_tugas': fileTugas,
        'catatan': catatan,
      });
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> gradeTugas(int id, double nilai, String komentarDosen) async {
    try {
      await remoteDataSource.gradeTugas(id, {
        'nilai': nilai,
        'komentar_dosen': komentarDosen,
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
