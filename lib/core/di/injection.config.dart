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
import 'package:siakadapp/core/di/register_module.dart' as _i30;
import 'package:siakadapp/core/network/dio_client.dart' as _i4;
import 'package:siakadapp/features/auth/data/datasources/auth_local_datasource.dart'
    as _i3;
import 'package:siakadapp/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i27;
import 'package:siakadapp/features/auth/data/repositories/auth_repository_impl.dart'
    as _i29;
import 'package:siakadapp/features/auth/domain/repositories/auth_repository.dart'
    as _i28;
import 'package:siakadapp/features/dosen/data/datasources/dosen_remote_datasource.dart'
    as _i6;
import 'package:siakadapp/features/dosen/data/repositories/dosen_repository_impl.dart'
    as _i8;
import 'package:siakadapp/features/dosen/domain/repositories/dosen_repository.dart'
    as _i7;
import 'package:siakadapp/features/fakultas/data/datasources/fakultas_remote_datasource.dart'
    as _i9;
import 'package:siakadapp/features/fakultas/data/repositories/fakultas_repository_impl.dart'
    as _i11;
import 'package:siakadapp/features/fakultas/domain/repositories/fakultas_repository.dart'
    as _i10;
import 'package:siakadapp/features/kurikulum/data/datasources/kurikulum_remote_datasource.dart'
    as _i12;
import 'package:siakadapp/features/kurikulum/data/repositories/kurikulum_repository_impl.dart'
    as _i14;
import 'package:siakadapp/features/kurikulum/domain/repositories/kurikulum_repository.dart'
    as _i13;
import 'package:siakadapp/features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart'
    as _i15;
import 'package:siakadapp/features/mahasiswa/data/repositories/mahasiswa_repository_impl.dart'
    as _i17;
import 'package:siakadapp/features/mahasiswa/domain/repositories/mahasiswa_repository.dart'
    as _i16;
import 'package:siakadapp/features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart'
    as _i18;
import 'package:siakadapp/features/mata_kuliah/data/repositories/mata_kuliah_repository_impl.dart'
    as _i20;
import 'package:siakadapp/features/mata_kuliah/domain/repositories/mata_kuliah_repository.dart'
    as _i19;
import 'package:siakadapp/features/program_studi/data/datasources/program_studi_remote_datasource.dart'
    as _i21;
import 'package:siakadapp/features/program_studi/data/repositories/program_studi_repository_impl.dart'
    as _i23;
import 'package:siakadapp/features/program_studi/domain/repositories/program_studi_repository.dart'
    as _i22;
import 'package:siakadapp/features/tahun_akademik/data/datasources/tahun_akademik_remote_datasource.dart'
    as _i24;
import 'package:siakadapp/features/tahun_akademik/data/repositories/tahun_akademik_repository_impl.dart'
    as _i26;
import 'package:siakadapp/features/tahun_akademik/domain/repositories/tahun_akademik_repository.dart'
    as _i25;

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
    gh.lazySingleton<_i4.DioClient>(
        () => registerModule.dioClient(gh<_i3.AuthLocalDataSource>()));
    gh.factory<_i5.Dio>(
      () => registerModule.dio(gh<_i4.DioClient>()),
      instanceName: 'dio',
    );
    gh.lazySingleton<_i6.DosenRemoteDataSource>(
        () => _i6.DosenRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i7.DosenRepository>(() => _i8.DosenRepositoryImpl(
        remoteDataSource: gh<_i6.DosenRemoteDataSource>()));
    gh.lazySingleton<_i9.FakultasRemoteDataSource>(
        () => _i9.FakultasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i10.FakultasRepository>(() => _i11.FakultasRepositoryImpl(
        remoteDataSource: gh<_i9.FakultasRemoteDataSource>()));
    gh.lazySingleton<_i12.KurikulumRemoteDataSource>(
        () => _i12.KurikulumRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i13.KurikulumRepository>(() =>
        _i14.KurikulumRepositoryImpl(
            remoteDataSource: gh<_i12.KurikulumRemoteDataSource>()));
    gh.lazySingleton<_i15.MahasiswaRemoteDataSource>(
        () => _i15.MahasiswaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i16.MahasiswaRepository>(() =>
        _i17.MahasiswaRepositoryImpl(
            remoteDataSource: gh<_i15.MahasiswaRemoteDataSource>()));
    gh.lazySingleton<_i18.MataKuliahRemoteDataSource>(() =>
        _i18.MataKuliahRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i19.MataKuliahRepository>(() =>
        _i20.MataKuliahRepositoryImpl(
            remoteDataSource: gh<_i18.MataKuliahRemoteDataSource>()));
    gh.lazySingleton<_i21.ProgramStudiRemoteDataSource>(() =>
        _i21.ProgramStudiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i22.ProgramStudiRepository>(() =>
        _i23.ProgramStudiRepositoryImpl(
            remoteDataSource: gh<_i21.ProgramStudiRemoteDataSource>()));
    gh.lazySingleton<_i24.TahunAkademikRemoteDataSource>(() =>
        _i24.TahunAkademikRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i25.TahunAkademikRepository>(() =>
        _i26.TahunAkademikRepositoryImpl(
            remoteDataSource: gh<_i24.TahunAkademikRemoteDataSource>()));
    gh.lazySingleton<_i27.AuthRemoteDataSource>(
        () => _i27.AuthRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i28.AuthRepository>(() => _i29.AuthRepositoryImpl(
          remoteDataSource: gh<_i27.AuthRemoteDataSource>(),
          localDataSource: gh<_i3.AuthLocalDataSource>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i30.RegisterModule {}
