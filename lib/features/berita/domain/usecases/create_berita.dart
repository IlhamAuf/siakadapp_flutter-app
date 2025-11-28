import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/berita.dart';
import '../repositories/berita_repository.dart';

@lazySingleton
class CreateBerita implements UseCase<Berita, Berita> {
  final BeritaRepository repository;

  CreateBerita(this.repository);

  @override
  Future<Either<Failure, Berita>> call(Berita params) async {
    return await repository.createBerita(params);
  }
}
