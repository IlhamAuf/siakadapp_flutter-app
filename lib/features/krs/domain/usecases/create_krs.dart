import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/krs.dart';
import '../repositories/krs_repository.dart';

@lazySingleton
class CreateKrs implements UseCase<Krs, CreateKrsParams> {
  final KrsRepository repository;

  CreateKrs(this.repository);

  @override
  Future<Either<Failure, Krs>> call(CreateKrsParams params) async {
    return await repository.createKrs(params.krs);
  }
}

class CreateKrsParams extends Equatable {
  final Krs krs;

  const CreateKrsParams({required this.krs});

  @override
  List<Object> get props => [krs];
}
