import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/nilai.dart';
import '../../domain/repositories/nilai_repository.dart';
import '../../data/models/grading_policy_model.dart';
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

  // ========== DOSEN METHODS IMPLEMENTATION (NEW v2.0) ==========

  @override
  Future<Either<Failure, List<Nilai>>> inputNilai({
    required int krsId,
    double? nilaiTugas,
    double? nilaiUts,
    double? nilaiUas,
  }) async {
    try {
      final body = {
        'krs_id': krsId,
        if (nilaiTugas != null) 'nilai_tugas': nilaiTugas,
        if (nilaiUts != null) 'nilai_uts': nilaiUts,
        if (nilaiUas != null) 'nilai_uas': nilaiUas,
      };
      
      final response = await remoteDataSource.inputNilai(body);
      final nilaiList = response.data?.map((model) => model.toEntity()).toList() ?? [];
      return Right(nilaiList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Nilai>>> updateNilai({
    required int krsId,
    double? nilaiTugas,
    double? nilaiUts,
    double? nilaiUas,
  }) async {
    try {
      final body = {
        if (nilaiTugas != null) 'nilai_tugas': nilaiTugas,
        if (nilaiUts != null) 'nilai_uts': nilaiUts,
        if (nilaiUas != null) 'nilai_uas': nilaiUas,
      };
      
      final response = await remoteDataSource.updateNilai(krsId, body);
      final nilaiList = response.data?.map((model) => model.toEntity()).toList() ?? [];
      return Right(nilaiList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<NilaiKelas>>> getNilaiByKelas(int kelasId) async {
    try {
      final response = await remoteDataSource.getNilaiByKelas(kelasId);
      final nilaiKelasList = response.data.map((model) => NilaiKelas(
        krsId: model.krsId,
        mahasiswaId: model.mahasiswaId,
        namaMahasiswa: model.namaMahasiswa,
        nim: model.nim,
        kodeMk: model.kodeMk,
        namaMk: model.namaMk,
        sks: model.sks,
        nilaiTugas: model.nilaiTugas,
        nilaiUts: model.nilaiUts,
        nilaiUas: model.nilaiUas,
        nilaiAkhir: model.nilaiAkhir,
        nilaiHuruf: model.nilaiHuruf,
        sudahDiproses: model.sudahDiproses,
      )).toList();
      return Right(nilaiKelasList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BulkNilaiResult>> bulkInputNilai({
    required List<NilaiInputData> nilaiList,
  }) async {
    try {
      // Send array directly without wrapper - backend expects []
      final body = nilaiList.map((data) => data.toJson()).toList();
      
      final response = await remoteDataSource.bulkInputNilai(body);
      
      // Extract counts from data map
      final successCount = response.data['success_count'] as int? ?? 0;
      final failedCount = response.data['failed_count'] as int? ?? 0;
      
      return Right(BulkNilaiResult(
        data: [], // Backend doesn't return nilai list, just counts
        successCount: successCount,
        failedCount: failedCount,
      ));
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

  @override
  Future<Either<Failure, GradingPolicyModel>> getGradingPolicy(int kelasId) async {
    try {
      final response = await remoteDataSource.getGradingPolicy(kelasId);
      if (response.data == null) {
        return Left(NotFoundFailure('Data tidak ditemukan'));
      }
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, GradingPolicyModel>> updateGradingPolicy({required int kelasId, required GradingPolicyModel policy}) async {
    try {
      final response = await remoteDataSource.updateGradingPolicy(kelasId, policy.toJson());
      if (response.data == null) {
         return Left(ServerFailure('Gagal menyimpan data'));
      }
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

