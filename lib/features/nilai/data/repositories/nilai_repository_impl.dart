import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/nilai.dart';
import '../../domain/repositories/nilai_repository.dart';
import '../datasources/nilai_remote_datasource.dart';

@LazySingleton(as: NilaiRepository)
class NilaiRepositoryImpl implements NilaiRepository {
  final NilaiRemoteDataSource remoteDataSource;

  NilaiRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Nilai>>> getNilai({int? tahunAkademikId}) async {
    try {
      final queries = tahunAkademikId != null 
          ? {'tahun_akademik_id': tahunAkademikId}
          : null;
      
      final response = await remoteDataSource.getNilai(queries);
      final nilaiList = response.data?.map((model) => model.toEntity()).toList() ?? [];
      return Right(nilaiList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, KHS>> getKHS(int tahunAkademikId) async {
    try {
      final response = await remoteDataSource.getKHS(tahunAkademikId);
      return Right(response.data.toEntity());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Transkrip>> getTranskrip() async {
    try {
      final response = await remoteDataSource.getTranskrip();
      return Right(response.data.toEntity());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Failure _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return NetworkFailure('Connection timeout');
    }

    if (e.response != null) {
      final statusCode = e.response!.statusCode;
      final data = e.response!.data;

      if (statusCode == 404) {
        return NotFoundFailure('Data tidak ditemukan');
      }

      if (data is Map && data.containsKey('message')) {
        return ServerFailure(data['message']);
      }

      return ServerFailure('Server error: $statusCode');
    }

    return NetworkFailure('Koneksi gagal');
  }
}
