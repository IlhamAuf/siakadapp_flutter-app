import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/kelas.dart';
import '../../domain/repositories/kelas_repository.dart';
import '../datasources/kelas_remote_datasource.dart';
import '../models/kelas_model.dart';

@LazySingleton(as: KelasRepository)
class KelasRepositoryImpl implements KelasRepository {
  final KelasRemoteDataSource remoteDataSource;

  KelasRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Kelas>>> getKelas() async {
    try {
      final response = await remoteDataSource.getKelas();
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Kelas>.from(response.data!));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Kelas>> getKelasById(int id) async {
    try {
      final response = await remoteDataSource.getKelasById(id);
      return Right(response.data!);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Kelas>> createKelas(Kelas kelas) async {
    try {
      final model = KelasModel(
        kelasId: kelas.kelasId,
        matakuliahId: kelas.matakuliahId,
        tahunAkademikId: kelas.tahunAkademikId,
        dosenId: kelas.dosenId,
        namaKelas: kelas.namaKelas,
        kuota: kelas.kuota,
      );
      final response = await remoteDataSource.createKelas(model.toJson());
      return Right(response.data!);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Kelas>> updateKelas(Kelas kelas) async {
    try {
      final model = KelasModel(
        kelasId: kelas.kelasId,
        matakuliahId: kelas.matakuliahId,
        tahunAkademikId: kelas.tahunAkademikId,
        dosenId: kelas.dosenId,
        namaKelas: kelas.namaKelas,
        kuota: kelas.kuota,
      );
      final response = await remoteDataSource.updateKelas(kelas.kelasId, model.toJson());
      return Right(response.data!);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteKelas(int id) async {
    try {
      await remoteDataSource.deleteKelas(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
