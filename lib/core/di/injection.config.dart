// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i5;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:siakadapp/core/di/register_module.dart' as _i16;
import 'package:siakadapp/core/network/dio_client.dart' as _i4;
import 'package:siakadapp/features/auth/data/datasources/auth_local_datasource.dart'
    as _i3;
import 'package:siakadapp/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i13;
import 'package:siakadapp/features/auth/data/repositories/auth_repository_impl.dart'
    as _i15;
import 'package:siakadapp/features/auth/domain/repositories/auth_repository.dart'
    as _i14;
import 'package:siakadapp/features/dosen/data/datasources/dosen_remote_datasource.dart'
    as _i6;
import 'package:siakadapp/features/fakultas/data/datasources/fakultas_remote_datasource.dart'
    as _i7;
import 'package:siakadapp/features/kurikulum/data/datasources/kurikulum_remote_datasource.dart'
    as _i8;
import 'package:siakadapp/features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart'
    as _i9;
import 'package:siakadapp/features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart'
    as _i10;
import 'package:siakadapp/features/program_studi/data/datasources/program_studi_remote_datasource.dart'
    as _i11;
import 'package:siakadapp/features/tahun_akademik/data/datasources/tahun_akademik_remote_datasource.dart'
    as _i12;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i3.AuthLocalDataSource>(() => _i3.AuthLocalDataSource());
    gh.lazySingleton<_i4.DioClient>(() => registerModule.dioClient);
    gh.factory<_i5.Dio>(
      () => registerModule.dio(gh<_i4.DioClient>()),
      instanceName: 'dio',
    );
    gh.lazySingleton<_i6.DosenRemoteDataSource>(
        () => _i6.DosenRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i7.FakultasRemoteDataSource>(
        () => _i7.FakultasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i8.KurikulumRemoteDataSource>(
        () => _i8.KurikulumRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i9.MahasiswaRemoteDataSource>(
        () => _i9.MahasiswaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i10.MataKuliahRemoteDataSource>(() =>
        _i10.MataKuliahRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i11.ProgramStudiRemoteDataSource>(() =>
        _i11.ProgramStudiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i12.TahunAkademikRemoteDataSource>(() =>
        _i12.TahunAkademikRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i13.AuthRemoteDataSource>(
        () => _i13.AuthRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i14.AuthRepository>(() => _i15.AuthRepositoryImpl(
          remoteDataSource: gh<_i13.AuthRemoteDataSource>(),
          localDataSource: gh<_i3.AuthLocalDataSource>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i16.RegisterModule {}
