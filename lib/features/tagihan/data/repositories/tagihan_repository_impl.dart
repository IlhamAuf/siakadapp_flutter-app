import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/tagihan.dart';
import '../../domain/repositories/tagihan_repository.dart';
import '../datasources/tagihan_remote_datasource.dart';

@LazySingleton(as: TagihanRepository)
class TagihanRepositoryImpl implements TagihanRepository {
  final TagihanRemoteDataSource remoteDataSource;

  TagihanRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Tagihan>>> getAllTagihan() async {
    try {
      final response = await remoteDataSource.getAllTagihan();
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Tagihan>.from(response.data!));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Tagihan>> getTagihanById(int id) async {
    try {
      final response = await remoteDataSource.getTagihanById(id);
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Tagihan>>> getTagihanByMahasiswa(int mahasiswaId) async {
    try {
      final response = await remoteDataSource.getTagihanByMahasiswa(mahasiswaId);
      if (response.data == null) {
        return const Right([]);
      }
      return Right(List<Tagihan>.from(response.data!));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Tagihan>> createTagihan(Tagihan tagihan) async {
    try {
      final response = await remoteDataSource.createTagihan({
        'mahasiswa_id': tagihan.mahasiswaId,
        'tahun_akademik_id': tagihan.tahunAkademikId,
        'jumlah_tagihan': tagihan.jumlahTagihan,
        'deskripsi': tagihan.deskripsi,
        'tanggal_terbit': tagihan.tanggalTerbit,
        'tanggal_jatuh_tempo': tagihan.tanggalJatuhTempo,
      });
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Tagihan>> updateTagihan(Tagihan tagihan) async {
    try {
      final response = await remoteDataSource.updateTagihan(tagihan.tagihanId, {
        'mahasiswa_id': tagihan.mahasiswaId,
        'tahun_akademik_id': tagihan.tahunAkademikId,
        'jumlah_tagihan': tagihan.jumlahTagihan,
        'deskripsi': tagihan.deskripsi,
        'tanggal_terbit': tagihan.tanggalTerbit,
        'tanggal_jatuh_tempo': tagihan.tanggalJatuhTempo,
        'status_pembayaran': tagihan.statusPembayaran,
      });
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTagihan(int id) async {
    try {
      await remoteDataSource.deleteTagihan(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Failure _handleDioError(DioException e) {
    if (e.response?.statusCode == 401) {
      return const UnauthorizedFailure();
    } else if (e.response?.statusCode == 404) {
      return const NotFoundFailure();
    } else if (e.response?.statusCode == 400) {
      return ValidationFailure(
        (e.response?.data?['message'] as String?) ?? 'Data tidak valid',
      );
    } else if (e.error is NetworkException) {
      return const NetworkFailure();
    }
    return ServerFailure(
      (e.response?.data?['message'] as String?) ?? 'Terjadi kesalahan pada server',
    );
  }
}
