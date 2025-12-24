import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/berita.dart';
import '../../domain/repositories/berita_repository.dart';
import '../datasources/berita_remote_datasource.dart';
import '../models/berita_model.dart';

@LazySingleton(as: BeritaRepository)
class BeritaRepositoryImpl implements BeritaRepository {
  final BeritaRemoteDataSource remoteDataSource;

  BeritaRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Berita>>> getAllBerita({
    int? page,
    int? perPage,
    String? query,
  }) async {
    try {
      final response = await remoteDataSource.getAllBerita(
        page: page,
        perPage: perPage,
        query: query,
      );
      if (response.data == null) {
        return const Right([]);
      }
      return Right(response.data!.map((e) => e.toEntity()).toList());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Berita>> createBerita(Berita berita) async {
    try {
      final data = {
        'judul': berita.judul,
        'konten': berita.konten,
        'kategori': berita.kategori,
        'gambar_url': berita.gambarUrl,
        'is_published': berita.isPublished,
      };
      final response = await remoteDataSource.createBerita(data);
      return Right(response.data!.toEntity());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Berita>> updateBerita(Berita berita) async {
    try {
      final data = {
        'judul': berita.judul,
        'konten': berita.konten,
        'kategori': berita.kategori,
        'gambar_url': berita.gambarUrl,
        'is_published': berita.isPublished,
      };
      final response = await remoteDataSource.updateBerita(berita.id, data);
      return Right(response.data!.toEntity());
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
        (e.response?.data?['error'] as String?) ??
        (e.response?.data?['message'] as String?) ??
        'Data tidak valid',
      );
    } else if (e.error is NetworkException) {
      return const NetworkFailure();
    }
    return ServerFailure(
      (e.response?.data?['error'] as String?) ??
      (e.response?.data?['message'] as String?) ??
      'Terjadi kesalahan pada server',
    );
  }
}
