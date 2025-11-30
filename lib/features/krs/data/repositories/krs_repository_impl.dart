import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/krs.dart';
import '../../domain/repositories/krs_repository.dart';
import '../../../../core/network/api_response.dart';
import '../../../../features/kelas/data/datasources/kelas_remote_datasource.dart';
import '../../../../features/kelas/data/models/kelas_model.dart';
import '../../../../features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart';
import '../../../../features/mahasiswa/data/models/mahasiswa_model.dart';
import '../../../../features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart';
import '../../../../features/mata_kuliah/data/models/mata_kuliah_model.dart';
import '../datasources/krs_remote_datasource.dart';
import '../models/krs_model.dart';

@LazySingleton(as: KrsRepository)
class KrsRepositoryImpl implements KrsRepository {
  final KrsRemoteDataSource remoteDataSource;
  final MahasiswaRemoteDataSource mahasiswaRemoteDataSource;
  final KelasRemoteDataSource kelasRemoteDataSource;
  final MataKuliahRemoteDataSource mataKuliahRemoteDataSource;

  KrsRepositoryImpl(
    this.remoteDataSource,
    this.mahasiswaRemoteDataSource,
    this.kelasRemoteDataSource,
    this.mataKuliahRemoteDataSource,
  );

  @override
  Future<Either<Failure, List<Krs>>> getAllKrs() async {
    try {
      final response = await remoteDataSource.getAllKrs();
      if (response.data == null) {
        return const Right([]);
      }
      
      var krsList = List<KrsModel>.from(response.data!);
        
      // Hydrate data
      try {
        // Fetch related data in parallel
        final results = await Future.wait([
          mahasiswaRemoteDataSource.getAllMahasiswa(perPage: 1000),
          kelasRemoteDataSource.getKelas(perPage: 1000),
          mataKuliahRemoteDataSource.getAllMataKuliah(perPage: 1000),
        ]);

        final mahasiswaResponse = results[0] as MahasiswaResponse;
        final kelasResponse = results[1] as ApiResponse<List<KelasModel>>;
        final mataKuliahResponse = results[2] as MataKuliahResponse;
        
        
        print('=' * 80);
        print('MAHASISWA COUNT: ${mahasiswaResponse.data.length} students');
        print('COURSES COUNT: ${mataKuliahResponse.data.length} courses');
        print('=' * 80);
        if (mataKuliahResponse.data.isNotEmpty) {
          print('Hydration Debug: First course ID: ${mataKuliahResponse.data.first.matakuliahId}');
        }

        final mahasiswaMap = {
          for (var m in mahasiswaResponse.data) m.mahasiswaId: m
        };
        
        final kelasMap = {
          for (var k in kelasResponse.data!) k.kelasId: k
        };

        final mataKuliahMap = {
          for (var mk in mataKuliahResponse.data) mk.matakuliahId: mk
        };

        // Map KRS with related data
        krsList = krsList.map((krs) {
          final mahasiswa = mahasiswaMap[krs.mahasiswaId];
          var kelas = kelasMap[krs.kelasId];
          
          // Hydrate Kelas with MataKuliah
          if (kelas != null) {
            final mataKuliah = mataKuliahMap[kelas.matakuliahId];
            if (mataKuliah == null) {
               print('Hydration Debug: MataKuliah not found for Kelas ${kelas.kelasId} with MK ID ${kelas.matakuliahId}');
            } else {
               // print('Hydration Debug: Found MataKuliah ${mataKuliah.namaMk} for Kelas ${kelas.kelasId}');
            }
            kelas = kelas.copyWith(mataKuliah: mataKuliah?.toEntity());
          } else {
             print('Hydration Debug: Kelas not found for KRS ${krs.krsId} with Kelas ID ${krs.kelasId}');
          }
          
          final hydratedKrs = krs.copyWith(
            mahasiswa: mahasiswa?.toEntity(),
            kelas: kelas,
            mataKuliah: kelas?.mataKuliah,
          ) as KrsModel;

          if (hydratedKrs.mataKuliah == null) {
             print('Hydration Debug: FAILED to set mataKuliah for KRS ${krs.krsId}. Kelas MK: ${kelas?.mataKuliah?.namaMk}');
          } else {
             print('Hydration Debug: SUCCESS setting mataKuliah ${hydratedKrs.mataKuliah?.namaMk} for KRS ${krs.krsId}');
          }

          return hydratedKrs;
        }).toList();
        
      } catch (e) {
        // If hydration fails, return original list but log error
        print('Hydration failed: $e');
      }

      return Right(krsList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Krs>> getKrsById(int id) async {
    try {
      final response = await remoteDataSource.getKrsById(id);
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Krs>>> getKrsByMahasiswa(int mahasiswaId) async {
    try {
      final response = await remoteDataSource.getKrsByMahasiswa(mahasiswaId);
      if (response.data == null) {
        return const Right([]);
      }
      
      var krsList = List<KrsModel>.from(response.data!);

      // Hydrate data
      try {
        final results = await Future.wait([
          mahasiswaRemoteDataSource.getMahasiswaById(mahasiswaId),
          kelasRemoteDataSource.getKelas(),
          mataKuliahRemoteDataSource.getAllMataKuliah(perPage: 1000),
        ]);

        final mahasiswa = results[0] as MahasiswaModel;
        final kelasResponse = results[1] as ApiResponse<List<KelasModel>>;
        final mataKuliahResponse = results[2] as MataKuliahResponse;
        
        final kelasMap = {
          for (var k in kelasResponse.data!) k.kelasId: k
        };

        final mataKuliahMap = {
          for (var mk in mataKuliahResponse.data) mk.matakuliahId: mk
        };

        krsList = krsList.map((krs) {
          var kelas = kelasMap[krs.kelasId];
          
          // Hydrate Kelas with MataKuliah
          if (kelas != null) {
            final mataKuliah = mataKuliahMap[kelas.matakuliahId];
            kelas = kelas.copyWith(mataKuliah: mataKuliah?.toEntity());
          }
          
          return krs.copyWith(
            mahasiswa: mahasiswa.toEntity(),
            kelas: kelas,
            mataKuliah: kelas?.mataKuliah,
          ) as KrsModel;
        }).toList();

      } catch (e) {
        print('Hydration failed: $e');
      }

      return Right(krsList);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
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
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Krs>> approveKrs(int id, String statusPersetujuan, bool disetujuiOlehDosenPa) async {
    try {
      final response = await remoteDataSource.approveKrs(id, {});
      return Right(response.data!);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteKrs(int id) async {
    try {
      await remoteDataSource.deleteKrs(id);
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
      (e.response?.data?['message'] as String?) ?? 'Terjadi kesalahan pada server',
    );
  }
}
