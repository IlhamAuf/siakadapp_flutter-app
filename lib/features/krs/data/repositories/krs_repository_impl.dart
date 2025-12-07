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
        
      try {
        // Fetch ALL Mahasiswa data by looping through pages
        // Backend enforces 10 items per page regardless of per_page parameter
        List<MahasiswaModel> allMahasiswa = [];
        int currentPage = 1;
        int totalPages = 1;
        
        print('==== Fetching Mahasiswa data (paginated) ====');
        
        do {
          final mahasiswaResponse = await mahasiswaRemoteDataSource.getAllMahasiswa(
            page: currentPage,
            perPage: 1000,
          );
          
          allMahasiswa.addAll(mahasiswaResponse.data);
          
          // Calculate total pages from first response
          if (currentPage == 1 && mahasiswaResponse.pagination != null) {
            final totalData = mahasiswaResponse.pagination!.totalData ?? 0;
            final perPage = mahasiswaResponse.pagination!.perPage ?? 10;
            totalPages = (totalData / perPage).ceil();
            print('Total students: $totalData, Pages: $totalPages');
          }
          
          currentPage++;
        } while (currentPage <= totalPages);
        
        print('✓ Fetched ${allMahasiswa.length} students from $totalPages pages');
        
        // Fetch Kelas and MataKuliah in parallel
        final results = await Future.wait([
          kelasRemoteDataSource.getKelas(perPage: 1000),
          mataKuliahRemoteDataSource.getAllMataKuliah(perPage: 1000),
        ]);
        
        final kelasResponse = results[0] as ApiResponse<List<KelasModel>>;
        final mataKuliahResponse = results[1] as MataKuliahResponse;
        
        print('✓ Fetched ${mataKuliahResponse.data.length} courses');
        print('=' * 50);
        
        // Create maps for quick lookup
        final mahasiswaMap = {
          for (var m in allMahasiswa) m.mahasiswaId: m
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
            kelas = kelas.copyWith(mataKuliah: mataKuliah?.toEntity());
          }
          
          return krs.copyWith(
            mahasiswa: mahasiswa?.toEntity(),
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
  Future<Either<Failure, List<Krs>>> getStudentKrs(int mahasiswaId) async {
    try {
      final response = await remoteDataSource.getStudentKrs(mahasiswaId);
      if (response.data == null) {
        return const Right([]);
      }
      
      var krsList = List<KrsModel>.from(response.data!);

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
  Future<Either<Failure, List<Krs>>> getKrsByMahasiswa(int mahasiswaId) async {
    try {
      final response = await remoteDataSource.getKrsByMahasiswa(mahasiswaId);
      if (response.data == null) {
        return const Right([]);
      }
      
      var krsList = List<KrsModel>.from(response.data!);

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
  Future<Either<Failure, Krs>> createStudentKrs(Krs krs) async {
    try {
      final response = await remoteDataSource.createStudentKrs({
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

  @override
  Future<Either<Failure, void>> deleteStudentKrs(int id) async {
    try {
      await remoteDataSource.deleteStudentKrs(id);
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
