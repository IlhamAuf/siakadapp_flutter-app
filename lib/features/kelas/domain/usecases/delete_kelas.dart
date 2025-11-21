import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/kelas_repository.dart';

@lazySingleton
class DeleteKelas implements UseCase<void, int> {
  final KelasRepository repository;

  DeleteKelas(this.repository);

  @override
  Future<Either<Failure, void>> call(int params) async {
    return await repository.deleteKelas(params);
  }
}
