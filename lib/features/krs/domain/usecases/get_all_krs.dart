import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/krs.dart';
import '../repositories/krs_repository.dart';

@lazySingleton
class GetAllKrs implements UseCase<List<Krs>, NoParams> {
  final KrsRepository repository;

  GetAllKrs(this.repository);

  @override
  Future<Either<Failure, List<Krs>>> call(NoParams params) async {
    return await repository.getAllKrs();
  }
}
