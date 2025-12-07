import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';

class GetPembayaran {
  Future<Either<Failure, List<dynamic>>> call(dynamic params) async {
    return const Left(ServerFailure('Feature disabled'));
  }
}
