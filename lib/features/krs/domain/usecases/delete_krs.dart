import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/krs_repository.dart';

@lazySingleton
class DeleteKrs implements UseCase<void, DeleteKrsParams> {
  final KrsRepository repository;

  DeleteKrs(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteKrsParams params) async {
    return await repository.deleteKrs(params.id);
  }
}

class DeleteKrsParams extends Equatable {
  final int id;

  const DeleteKrsParams({required this.id});

  @override
  List<Object> get props => [id];
}
