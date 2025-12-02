import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/krs_repository.dart';

@lazySingleton
class DeleteStudentKrs implements UseCase<void, DeleteStudentKrsParams> {
  final KrsRepository repository;

  DeleteStudentKrs(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteStudentKrsParams params) async {
    return await repository.deleteStudentKrs(params.id);
  }
}

class DeleteStudentKrsParams {
  final int id;

  const DeleteStudentKrsParams({required this.id});
}
