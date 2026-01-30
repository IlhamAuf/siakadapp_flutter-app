import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/pengumpulan.dart';
import '../../domain/entities/tugas.dart';
import '../../domain/repositories/tugas_repository.dart';
import '../../../mahasiswa/domain/repositories/mahasiswa_repository.dart';
import '../../../krs/domain/entities/krs.dart';
import '../../../krs/domain/repositories/krs_repository.dart';
import '../datasources/tugas_remote_datasource.dart';
import '../models/pengumpulan_model.dart';
import '../models/tugas_model.dart';

@LazySingleton(as: TugasRepository)
class TugasRepositoryImpl implements TugasRepository {
  final TugasRemoteDataSource remoteDataSource;
  final MahasiswaRepository mahasiswaRepository;
  final KrsRepository krsRepository;

  TugasRepositoryImpl(
    this.remoteDataSource,
    this.mahasiswaRepository,
    this.krsRepository,
  );

  @override
  Future<Either<Failure, List<Tugas>>> getTugasByMahasiswa() async {
    try {
      // 1. Get student profile to get mahasiswa_id
      final profileResult = await mahasiswaRepository.getProfile();
      return await profileResult.fold(
        (failure) async => Left(failure),
        (profile) async {
          // 2. Get student KRS to get list of classes
          final krsResult = await krsRepository.getStudentKrs(profile.mahasiswaId);
          return await krsResult.fold(
            (failure) async => Left(failure),
            (krsList) async {
              if (krsList.isEmpty) return const Right([]);

              // 3. Fetch tasks for each class in parallel
              final List<Tugas> allTugas = [];
              final List<Future<Either<Failure, List<Tugas>>>> futures = [];

              for (final krs in krsList) {
                futures.add(getTugasByKelas(krs.kelasId));
              }

              final results = await Future.wait(futures);

              for (final result in results) {
                result.fold(
                  (failure) {
                    // Log failure but continue with other classes
                    print('Failed to fetch tasks for a class: $failure');
                  },
                  (tugasList) {
                    allTugas.addAll(tugasList);
                  },
                );
              }

              return Right(allTugas);
            },
          );
        },
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Tugas>>> getTugasByKelas(int kelasId) async {
    try {
      final response = await remoteDataSource.getTugasByKelas(kelasId);
      return Right(response.data!.map((e) => e.toEntity()).toList());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Tugas>> getTugasDetail(int id) async {
    try {
      final response = await remoteDataSource.getTugasDetail(id);
      return Right(response.data!.toEntity());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Pengumpulan>>> getTugasSubmissions(int id) async {
    try {
      final response = await remoteDataSource.getTugasSubmissions(id);
      return Right(response.data!.map((e) => e.toEntity()).toList());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Krs>>> getStudentClasses() async {
    try {
      final profileResult = await mahasiswaRepository.getProfile();
      return await profileResult.fold(
        (failure) async => Left(failure),
        (profile) async {
          return await krsRepository.getStudentKrs(profile.mahasiswaId);
        },
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Tugas>> createTugas(Tugas tugas) async {
    try {
      final response = await remoteDataSource.createTugas({
        'kelas_id': tugas.kelasId,
        'judul': tugas.judul,
        'deskripsi': tugas.deskripsi,
        'deadline': tugas.deadline,
        'jenis': tugas.jenis,
        'file_soal': tugas.fileSoal,
      });
      return Right(response.data!.toEntity());
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> submitTugas(int id, String fileTugas, String catatan) async {
    try {
      final profileResult = await mahasiswaRepository.getProfile();
      return await profileResult.fold(
        (failure) async => Left(failure),
        (profile) async {
          print('REPO: Submitting tugas to remote data source. ID: $id');
          await remoteDataSource.submitTugas(id, {
            'mahasiswa_id': profile.mahasiswaId,
            'file_tugas': fileTugas,
            'catatan': catatan,
          });
          print('REPO: Submission successful');
          return const Right(null);
        },
      );
    } on DioException catch (e) {
      print('REPO: DioException during submission: ${e.message}');
      print('REPO: Response data: ${e.response?.data}');
      return Left(_handleDioError(e));
    } catch (e) {
      print('REPO: General Exception during submission: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> gradeTugas(int id, double nilai, String komentarDosen) async {
    try {
      await remoteDataSource.gradeTugas(id, {
        'nilai': nilai,
        'komentar_dosen': komentarDosen,
      });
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
