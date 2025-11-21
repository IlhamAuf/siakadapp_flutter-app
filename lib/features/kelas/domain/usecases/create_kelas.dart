import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/kelas.dart';
import '../repositories/kelas_repository.dart';

@lazySingleton
class CreateKelas implements UseCase<Kelas, Kelas> {
  final KelasRepository repository;

  CreateKelas(this.repository);

  @override
  Future<Either<Failure, Kelas>> call(Kelas params) async {
    return await repository.createKelas(params);
  }
}
