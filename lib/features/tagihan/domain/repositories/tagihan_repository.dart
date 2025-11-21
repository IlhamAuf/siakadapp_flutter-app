import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/tagihan.dart';

abstract class TagihanRepository {
  Future<Either<Failure, List<Tagihan>>> getAllTagihan();
  Future<Either<Failure, Tagihan>> getTagihanById(int id);
  Future<Either<Failure, List<Tagihan>>> getTagihanByMahasiswa(int mahasiswaId);
  Future<Either<Failure, Tagihan>> createTagihan(Tagihan tagihan);
  Future<Either<Failure, Tagihan>> updateTagihan(Tagihan tagihan);
  Future<Either<Failure, void>> deleteTagihan(int id);
}
