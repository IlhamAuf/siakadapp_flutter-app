import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';

class CreateTagihan {
  Future<Either<Failure, void>> call(dynamic params) async {
    return const Left(ServerFailure('Feature disabled'));
  }
}
