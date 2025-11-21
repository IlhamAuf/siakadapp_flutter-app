import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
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
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Pembayaran>> getPembayaranById(int id) async {
    try {
      final response = await remoteDataSource.getPembayaranById(id);
      return Right(response.data!);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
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
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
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
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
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
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> deletePembayaran(int id) async {
    try {
      await remoteDataSource.deletePembayaran(id);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
