import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/krs.dart';
import '../repositories/krs_repository.dart';

@lazySingleton
class ApproveKrs implements UseCase<Krs, ApproveKrsParams> {
  final KrsRepository repository;

  ApproveKrs(this.repository);

  @override
  Future<Either<Failure, Krs>> call(ApproveKrsParams params) async {
    return await repository.approveKrs(
      params.id,
      params.statusPersetujuan,
      params.disetujuiOlehDosenPa,
    );
  }
}

class ApproveKrsParams extends Equatable {
  final int id;
  final String statusPersetujuan;
  final bool disetujuiOlehDosenPa;

  const ApproveKrsParams({
    required this.id,
    required this.statusPersetujuan,
    required this.disetujuiOlehDosenPa,
  });

  @override
  List<Object> get props => [id, statusPersetujuan, disetujuiOlehDosenPa];
}
