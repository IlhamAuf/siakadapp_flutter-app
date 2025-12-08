import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/tagihan.dart';
import '../../domain/repositories/tagihan_repository.dart';
import '../datasources/tagihan_remote_datasource.dart';

@LazySingleton(as: TagihanRepository)
class TagihanRepositoryImpl implements TagihanRepository {
  final TagihanRemoteDataSource remoteDataSource;

  TagihanRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Tagihan>>> getTagihan() async {
    try {
      final response = await remoteDataSource.getTagihan();
      final tagihanList = response.data?.map((model) => model.toEntity()).toList() ?? [];
      return Right(tagihanList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PembayaranHistory>>> getPembayaranHistory() async {
    try {
      final response = await remoteDataSource.getPembayaranHistory();
      final historyList = response.data?.map((model) => model.toEntity()).toList() ?? [];
      return Right(historyList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // Admin Implementation
  @override
  Future<Either<Failure, List<Tagihan>>> getAllTagihan() async {
    try {
      final response = await remoteDataSource.getAllTagihan();
      final tagihanList = response.data?.map((model) => model.toEntity()).toList() ?? [];
      return Right(tagihanList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Tagihan>> createTagihan(Tagihan tagihan) async {
    try {
      final body = {
        'mahasiswa_id': tagihan.mahasiswaId,
        'tahun_akademik_id': tagihan.tahunAkademikId,
        'jumlah_tagihan': tagihan.jumlah,
        'deskripsi': "${tagihan.jenisTagihan} Semester ${tagihan.semester}",
        'tanggal_terbit': DateTime.now().toIso8601String().substring(0, 10), // yyyy-MM-dd
        'tanggal_jatuh_tempo': tagihan.tanggalJatuhTempo.toIso8601String().substring(0, 10), // yyyy-MM-dd
        'status_pembayaran': tagihan.statusBayar,
      };
      
      final response = await remoteDataSource.createTagihan(body);
      return Right(response.data!.toEntity());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Tagihan>> updateTagihan(Tagihan tagihan) async {
    try {
         final body = {
        'mahasiswa_id': tagihan.mahasiswaId,
        'tahun_akademik_id': tagihan.tahunAkademikId,
        'deskripsi': "${tagihan.jenisTagihan} Semester ${tagihan.semester}",
        'jumlah_tagihan': tagihan.jumlah,
        'status_pembayaran': tagihan.statusBayar,
        'tanggal_jatuh_tempo': tagihan.tanggalJatuhTempo.toIso8601String(),
        'tanggal_terbit': tagihan.tanggalTerbit?.toIso8601String() ?? DateTime.now().toIso8601String(),
      };

      final response = await remoteDataSource.updateTagihan(tagihan.tagihanId, body);
      return Right(response.data!.toEntity());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTagihan(int id) async {
    try {
      await remoteDataSource.deleteTagihan(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PembayaranHistory>>> getAllPembayaran() async {
    try {
      final response = await remoteDataSource.getAllPembayaran();
      final historyList = response.data?.map((model) => model.toEntity()).toList() ?? [];
      return Right(historyList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> verifyPembayaran(int id, bool isApproved) async {
    try {
      await remoteDataSource.verifyPembayaran(id, {'status': isApproved ? 'approved' : 'rejected'});
      return const Right(null);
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
