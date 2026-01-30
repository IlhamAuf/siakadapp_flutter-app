import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../data/datasources/jadwal_remote_datasource.dart';
import '../../data/models/jadwal_model.dart';
import '../../domain/repositories/jadwal_repository.dart';

@LazySingleton(as: JadwalRepository)
class JadwalRepositoryImpl implements JadwalRepository {
  final JadwalRemoteDataSource remoteDataSource;

  JadwalRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<JadwalModel>>> getMyJadwal() async {
    try {
      final response = await remoteDataSource.getMyJadwal();
      return Right(response.data);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<JadwalModel>>> getJadwalByKelas(int kelasId) async {
    try {
      final response = await remoteDataSource.getJadwalByKelasAdmin(kelasId);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Terjadi kesalahan server'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
