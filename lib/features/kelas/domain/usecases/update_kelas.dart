import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/kelas.dart';
import '../repositories/kelas_repository.dart';

@lazySingleton
class UpdateKelas implements UseCase<Kelas, Kelas> {
  final KelasRepository repository;

  UpdateKelas(this.repository);

  @override
  Future<Either<Failure, Kelas>> call(Kelas params) async {
    return await repository.updateKelas(params);
  }
}
