import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/krs.dart';
import '../repositories/krs_repository.dart';

@lazySingleton
class CreateStudentKrs implements UseCase<Krs, CreateStudentKrsParams> {
  final KrsRepository repository;

  CreateStudentKrs(this.repository);

  @override
  Future<Either<Failure, Krs>> call(CreateStudentKrsParams params) async {
    return await repository.createStudentKrs(params.krs);
  }
}

class CreateStudentKrsParams {
  final Krs krs;

  const CreateStudentKrsParams({required this.krs});
}
