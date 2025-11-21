import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/pembayaran.dart';

abstract class PembayaranRepository {
  Future<Either<Failure, List<Pembayaran>>> getAllPembayaran();
  Future<Either<Failure, Pembayaran>> getPembayaranById(int id);
  Future<Either<Failure, List<Pembayaran>>> getPembayaranByTagihan(int tagihanId);
  Future<Either<Failure, List<Pembayaran>>> getPembayaranByMahasiswa(int mahasiswaId);
  Future<Either<Failure, Pembayaran>> createPembayaran(Pembayaran pembayaran);
  Future<Either<Failure, void>> deletePembayaran(int id);
}
