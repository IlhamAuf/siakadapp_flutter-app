import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/tagihan.dart';

abstract class TagihanRepository {
  Future<Either<Failure, List<Tagihan>>> getTagihan();
  Future<Either<Failure, List<PembayaranHistory>>> getPembayaranHistory();
  
  // Admin
  Future<Either<Failure, List<Tagihan>>> getAllTagihan();
  Future<Either<Failure, Tagihan>> createTagihan(Tagihan tagihan);
  Future<Either<Failure, Tagihan>> updateTagihan(Tagihan tagihan);
  Future<Either<Failure, void>> deleteTagihan(int id);
  
  Future<Either<Failure, List<PembayaranHistory>>> getAllPembayaran();
  Future<Either<Failure, void>> verifyPembayaran(int id, bool isApproved);
}
