import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/kelas.dart';
import '../repositories/kelas_repository.dart';

@lazySingleton
class GetKelas implements UseCase<List<Kelas>, NoParams> {
  final KelasRepository repository;

  GetKelas(this.repository);

  @override
  Future<Either<Failure, List<Kelas>>> call(NoParams params) async {
    return await repository.getKelas();
  }
}
