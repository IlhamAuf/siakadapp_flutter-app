import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/absensi.dart';

abstract class AbsensiRepository {
  Future<Either<Failure, void>> absenMasuk(Absensi absensi);
}
