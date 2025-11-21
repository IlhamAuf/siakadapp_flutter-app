import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/tagihan.dart';
import '../repositories/tagihan_repository.dart';

@lazySingleton
class GetTagihan implements UseCase<List<Tagihan>, NoParams> {
  final TagihanRepository repository;

  GetTagihan(this.repository);

  @override
  Future<Either<Failure, List<Tagihan>>> call(NoParams params) async {
    return await repository.getAllTagihan();
  }
}
