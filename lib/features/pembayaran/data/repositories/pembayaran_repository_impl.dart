import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/pembayaran.dart';
import '../../domain/repositories/pembayaran_repository.dart';
import '../datasources/pembayaran_remote_datasource.dart';

@LazySingleton(as: PembayaranRepository)
class PembayaranRepositoryImpl implements PembayaranRepository {
  final PembayaranRemoteDataSource remoteDataSource;

  PembayaranRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Pembayaran>>> getAllPembayaran() async {
    try {
      final response = await remoteDataSource.getAllPembayaran();
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Pembayaran>.from(response.data!));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Pembayaran>> getPembayaranById(int id) async {
    try {
      final response = await remoteDataSource.getPembayaranById(id);
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Pembayaran>>> getPembayaranByTagihan(int tagihanId) async {
    try {
      final response = await remoteDataSource.getPembayaranByTagihan(tagihanId);
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Pembayaran>.from(response.data!));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Pembayaran>>> getPembayaranByMahasiswa(int mahasiswaId) async {
    try {
      final response = await remoteDataSource.getPembayaranByMahasiswa(mahasiswaId);
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Pembayaran>.from(response.data!));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Pembayaran>> createPembayaran(Pembayaran pembayaran) async {
    try {
      final response = await remoteDataSource.createPembayaran({
        'tagihan_id': pembayaran.tagihanId,
        'mahasiswa_id': pembayaran.mahasiswaId,
        'jumlah_bayar': pembayaran.jumlahBayar,
        'tanggal_bayar': pembayaran.tanggalBayar,
        'metode_bayar': pembayaran.metodeBayar,
        'bukti_bayar': pembayaran.buktiBayar,
      });
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deletePembayaran(int id) async {
    try {
      await remoteDataSource.deletePembayaran(id);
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
