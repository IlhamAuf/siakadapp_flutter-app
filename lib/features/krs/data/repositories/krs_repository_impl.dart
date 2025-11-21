import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/krs.dart';
import '../../domain/repositories/krs_repository.dart';
import '../datasources/krs_remote_datasource.dart';

@LazySingleton(as: KrsRepository)
class KrsRepositoryImpl implements KrsRepository {
  final KrsRemoteDataSource remoteDataSource;

  KrsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Krs>>> getAllKrs() async {
    try {
      final response = await remoteDataSource.getAllKrs();
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Krs>.from(response.data!));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Krs>> getKrsById(int id) async {
    try {
      final response = await remoteDataSource.getKrsById(id);
      return Right(response.data!);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Krs>>> getKrsByMahasiswa(int mahasiswaId) async {
    try {
      final response = await remoteDataSource.getKrsByMahasiswa(mahasiswaId);
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Krs>.from(response.data!));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Krs>> createKrs(Krs krs) async {
    try {
      final response = await remoteDataSource.createKrs({
        'mahasiswa_id': krs.mahasiswaId,
        'kelas_id': krs.kelasId,
        'tahun_akademik_id': krs.tahunAkademikId,
      });
      return Right(response.data!);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Krs>> approveKrs(int id, String statusPersetujuan, bool disetujuiOlehDosenPa) async {
    try {
      final response = await remoteDataSource.approveKrs(id, {
        'status_persetujuan': statusPersetujuan,
        'disetujui_oleh_dosen_pa': disetujuiOlehDosenPa,
      });
      return Right(response.data!);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> deleteKrs(int id) async {
    try {
      await remoteDataSource.deleteKrs(id);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
