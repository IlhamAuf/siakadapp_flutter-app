import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/pembayaran.dart';
import '../repositories/pembayaran_repository.dart';

@lazySingleton
class GetPembayaran implements UseCase<List<Pembayaran>, NoParams> {
  final PembayaranRepository repository;

  GetPembayaran(this.repository);

  @override
  Future<Either<Failure, List<Pembayaran>>> call(NoParams params) async {
    return await repository.getAllPembayaran();
  }
}
