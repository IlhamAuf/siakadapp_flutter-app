import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/tagihan.dart';
import '../repositories/tagihan_repository.dart';

@lazySingleton
class CreateTagihan implements UseCase<Tagihan, CreateTagihanParams> {
  final TagihanRepository repository;

  CreateTagihan(this.repository);

  @override
  Future<Either<Failure, Tagihan>> call(CreateTagihanParams params) async {
    return await repository.createTagihan(params.tagihan);
  }
}

class CreateTagihanParams extends Equatable {
  final Tagihan tagihan;

  const CreateTagihanParams({required this.tagihan});

  @override
  List<Object> get props => [tagihan];
}
