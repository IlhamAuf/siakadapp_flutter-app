import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/tagihan.dart';

abstract class TagihanRepository {
  Future<Either<Failure, List<Tagihan>>> getTagihan();
  Future<Either<Failure, List<PembayaranHistory>>> getPembayaranHistory();
}
