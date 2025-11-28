import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/berita.dart';
import '../repositories/berita_repository.dart';

@lazySingleton
class UpdateBerita implements UseCase<Berita, Berita> {
  final BeritaRepository repository;

  UpdateBerita(this.repository);

  @override
  Future<Either<Failure, Berita>> call(Berita params) async {
    return await repository.updateBerita(params);
  }
}
