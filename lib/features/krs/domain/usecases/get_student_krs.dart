import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/krs.dart';
import '../repositories/krs_repository.dart';

@lazySingleton
class GetStudentKrs implements UseCase<List<Krs>, GetStudentKrsParams> {
  final KrsRepository repository;

  GetStudentKrs(this.repository);

  @override
  Future<Either<Failure, List<Krs>>> call(GetStudentKrsParams params) async {
    return await repository.getStudentKrs(params.mahasiswaId);
  }
}

class GetStudentKrsParams {
  final int mahasiswaId;

  const GetStudentKrsParams({required this.mahasiswaId});
}
