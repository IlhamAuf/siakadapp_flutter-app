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
import 'package:siakadapp/core/di/register_module.dart' as _i73;
import 'package:siakadapp/core/network/dio_client.dart' as _i4;
import 'package:siakadapp/features/absensi/data/datasources/absensi_remote_datasource.dart'
    as _i43;
import 'package:siakadapp/features/absensi/data/repositories/absensi_repository_impl.dart'
    as _i45;
import 'package:siakadapp/features/absensi/domain/repositories/absensi_repository.dart'
    as _i44;
import 'package:siakadapp/features/auth/data/datasources/auth_local_datasource.dart'
    as _i3;
import 'package:siakadapp/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i47;
import 'package:siakadapp/features/auth/data/repositories/auth_repository_impl.dart'
    as _i49;
import 'package:siakadapp/features/auth/domain/repositories/auth_repository.dart'
    as _i48;
import 'package:siakadapp/features/berita/data/datasources/berita_remote_datasource.dart'
    as _i50;
import 'package:siakadapp/features/berita/data/repositories/berita_repository_impl.dart'
    as _i52;
import 'package:siakadapp/features/berita/domain/repositories/berita_repository.dart'
    as _i51;
import 'package:siakadapp/features/berita/domain/usecases/create_berita.dart'
    as _i53;
import 'package:siakadapp/features/berita/domain/usecases/update_berita.dart'
    as _i71;
import 'package:siakadapp/features/berita/presentation/bloc/berita_bloc.dart'
    as _i72;
import 'package:siakadapp/features/dosen/data/datasources/dosen_remote_datasource.dart'
    as _i6;
import 'package:siakadapp/features/dosen/data/repositories/dosen_repository_impl.dart'
    as _i8;
import 'package:siakadapp/features/dosen/domain/repositories/dosen_repository.dart'
    as _i7;
import 'package:siakadapp/features/dosen/presentation/bloc/dosen_bloc.dart'
    as _i59;
import 'package:siakadapp/features/fakultas/data/datasources/fakultas_remote_datasource.dart'
    as _i9;
import 'package:siakadapp/features/fakultas/data/repositories/fakultas_repository_impl.dart'
    as _i11;
import 'package:siakadapp/features/fakultas/domain/repositories/fakultas_repository.dart'
    as _i10;
import 'package:siakadapp/features/kelas/data/datasources/kelas_remote_datasource.dart'
    as _i12;
import 'package:siakadapp/features/kelas/data/repositories/kelas_repository_impl.dart'
    as _i14;
import 'package:siakadapp/features/kelas/domain/repositories/kelas_repository.dart'
    as _i13;
import 'package:siakadapp/features/kelas/domain/usecases/create_kelas.dart'
    as _i54;
import 'package:siakadapp/features/kelas/domain/usecases/delete_kelas.dart'
    as _i57;
import 'package:siakadapp/features/kelas/domain/usecases/get_kelas.dart'
    as _i61;
import 'package:siakadapp/features/kelas/domain/usecases/update_kelas.dart'
    as _i42;
import 'package:siakadapp/features/kelas/presentation/bloc/kelas_bloc.dart'
    as _i64;
import 'package:siakadapp/features/krs/data/datasources/krs_remote_datasource.dart'
    as _i15;
import 'package:siakadapp/features/krs/data/repositories/krs_repository_impl.dart'
    as _i17;
import 'package:siakadapp/features/krs/domain/repositories/krs_repository.dart'
    as _i16;
import 'package:siakadapp/features/krs/domain/usecases/approve_krs.dart'
    as _i46;
import 'package:siakadapp/features/krs/domain/usecases/create_krs.dart' as _i55;
import 'package:siakadapp/features/krs/domain/usecases/delete_krs.dart' as _i58;
import 'package:siakadapp/features/krs/domain/usecases/get_all_krs.dart'
    as _i60;
import 'package:siakadapp/features/krs/presentation/bloc/krs_bloc.dart' as _i65;
import 'package:siakadapp/features/kurikulum/data/datasources/kurikulum_remote_datasource.dart'
    as _i18;
import 'package:siakadapp/features/kurikulum/data/repositories/kurikulum_repository_impl.dart'
    as _i20;
import 'package:siakadapp/features/kurikulum/domain/repositories/kurikulum_repository.dart'
    as _i19;
import 'package:siakadapp/features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart'
    as _i21;
import 'package:siakadapp/features/mahasiswa/data/repositories/mahasiswa_repository_impl.dart'
    as _i23;
import 'package:siakadapp/features/mahasiswa/domain/repositories/mahasiswa_repository.dart'
    as _i22;
import 'package:siakadapp/features/mahasiswa/presentation/bloc/mahasiswa_bloc.dart'
    as _i66;
import 'package:siakadapp/features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart'
    as _i24;
import 'package:siakadapp/features/mata_kuliah/data/repositories/mata_kuliah_repository_impl.dart'
    as _i26;
import 'package:siakadapp/features/mata_kuliah/domain/repositories/mata_kuliah_repository.dart'
    as _i25;
import 'package:siakadapp/features/mata_kuliah/presentation/bloc/mata_kuliah_bloc.dart'
    as _i67;
import 'package:siakadapp/features/pembayaran/data/datasources/pembayaran_remote_datasource.dart'
    as _i27;
import 'package:siakadapp/features/pembayaran/data/repositories/pembayaran_repository_impl.dart'
    as _i29;
import 'package:siakadapp/features/pembayaran/domain/repositories/pembayaran_repository.dart'
    as _i28;
import 'package:siakadapp/features/pembayaran/domain/usecases/get_pembayaran.dart'
    as _i62;
import 'package:siakadapp/features/pembayaran/presentation/bloc/pembayaran_bloc.dart'
    as _i68;
import 'package:siakadapp/features/program_studi/data/datasources/program_studi_remote_datasource.dart'
    as _i30;
import 'package:siakadapp/features/program_studi/data/repositories/program_studi_repository_impl.dart'
    as _i32;
import 'package:siakadapp/features/program_studi/domain/repositories/program_studi_repository.dart'
    as _i31;
import 'package:siakadapp/features/tagihan/data/datasources/tagihan_remote_datasource.dart'
    as _i33;
import 'package:siakadapp/features/tagihan/data/repositories/tagihan_repository_impl.dart'
    as _i35;
import 'package:siakadapp/features/tagihan/domain/repositories/tagihan_repository.dart'
    as _i34;
import 'package:siakadapp/features/tagihan/domain/usecases/create_tagihan.dart'
    as _i56;
import 'package:siakadapp/features/tagihan/domain/usecases/get_tagihan.dart'
    as _i63;
import 'package:siakadapp/features/tagihan/presentation/bloc/tagihan_bloc.dart'
    as _i69;
import 'package:siakadapp/features/tahun_akademik/data/datasources/tahun_akademik_remote_datasource.dart'
    as _i36;
import 'package:siakadapp/features/tahun_akademik/data/repositories/tahun_akademik_repository_impl.dart'
    as _i38;
import 'package:siakadapp/features/tahun_akademik/domain/repositories/tahun_akademik_repository.dart'
    as _i37;
import 'package:siakadapp/features/tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart'
    as _i70;
import 'package:siakadapp/features/tugas/data/datasources/tugas_remote_datasource.dart'
    as _i39;
import 'package:siakadapp/features/tugas/data/repositories/tugas_repository_impl.dart'
    as _i41;
import 'package:siakadapp/features/tugas/domain/repositories/tugas_repository.dart'
    as _i40;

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
    gh.lazySingleton<_i12.KelasRemoteDataSource>(
        () => _i12.KelasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i13.KelasRepository>(
        () => _i14.KelasRepositoryImpl(gh<_i12.KelasRemoteDataSource>()));
    gh.lazySingleton<_i15.KrsRemoteDataSource>(
        () => _i15.KrsRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i16.KrsRepository>(
        () => _i17.KrsRepositoryImpl(gh<_i15.KrsRemoteDataSource>()));
    gh.lazySingleton<_i18.KurikulumRemoteDataSource>(
        () => _i18.KurikulumRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i19.KurikulumRepository>(() =>
        _i20.KurikulumRepositoryImpl(
            remoteDataSource: gh<_i18.KurikulumRemoteDataSource>()));
    gh.lazySingleton<_i21.MahasiswaRemoteDataSource>(
        () => _i21.MahasiswaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i22.MahasiswaRepository>(() =>
        _i23.MahasiswaRepositoryImpl(
            remoteDataSource: gh<_i21.MahasiswaRemoteDataSource>()));
    gh.lazySingleton<_i24.MataKuliahRemoteDataSource>(() =>
        _i24.MataKuliahRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i25.MataKuliahRepository>(() =>
        _i26.MataKuliahRepositoryImpl(
            remoteDataSource: gh<_i24.MataKuliahRemoteDataSource>()));
    gh.lazySingleton<_i27.PembayaranRemoteDataSource>(() =>
        _i27.PembayaranRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i28.PembayaranRepository>(() =>
        _i29.PembayaranRepositoryImpl(gh<_i27.PembayaranRemoteDataSource>()));
    gh.lazySingleton<_i30.ProgramStudiRemoteDataSource>(() =>
        _i30.ProgramStudiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i31.ProgramStudiRepository>(() =>
        _i32.ProgramStudiRepositoryImpl(
            remoteDataSource: gh<_i30.ProgramStudiRemoteDataSource>()));
    gh.lazySingleton<_i33.TagihanRemoteDataSource>(
        () => _i33.TagihanRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i34.TagihanRepository>(
        () => _i35.TagihanRepositoryImpl(gh<_i33.TagihanRemoteDataSource>()));
    gh.lazySingleton<_i36.TahunAkademikRemoteDataSource>(() =>
        _i36.TahunAkademikRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i37.TahunAkademikRepository>(() =>
        _i38.TahunAkademikRepositoryImpl(
            remoteDataSource: gh<_i36.TahunAkademikRemoteDataSource>()));
    gh.lazySingleton<_i39.TugasRemoteDataSource>(
        () => _i39.TugasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i40.TugasRepository>(
        () => _i41.TugasRepositoryImpl(gh<_i39.TugasRemoteDataSource>()));
    gh.lazySingleton<_i42.UpdateKelas>(
        () => _i42.UpdateKelas(gh<_i13.KelasRepository>()));
    gh.lazySingleton<_i43.AbsensiRemoteDataSource>(
        () => _i43.AbsensiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i44.AbsensiRepository>(
        () => _i45.AbsensiRepositoryImpl(gh<_i43.AbsensiRemoteDataSource>()));
    gh.lazySingleton<_i46.ApproveKrs>(
        () => _i46.ApproveKrs(gh<_i16.KrsRepository>()));
    gh.lazySingleton<_i47.AuthRemoteDataSource>(
        () => _i47.AuthRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i48.AuthRepository>(() => _i49.AuthRepositoryImpl(
          remoteDataSource: gh<_i47.AuthRemoteDataSource>(),
          localDataSource: gh<_i3.AuthLocalDataSource>(),
        ));
    gh.lazySingleton<_i50.BeritaRemoteDataSource>(
        () => _i50.BeritaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i51.BeritaRepository>(
        () => _i52.BeritaRepositoryImpl(gh<_i50.BeritaRemoteDataSource>()));
    gh.lazySingleton<_i53.CreateBerita>(
        () => _i53.CreateBerita(gh<_i51.BeritaRepository>()));
    gh.lazySingleton<_i54.CreateKelas>(
        () => _i54.CreateKelas(gh<_i13.KelasRepository>()));
    gh.lazySingleton<_i55.CreateKrs>(
        () => _i55.CreateKrs(gh<_i16.KrsRepository>()));
    gh.lazySingleton<_i56.CreateTagihan>(
        () => _i56.CreateTagihan(gh<_i34.TagihanRepository>()));
    gh.lazySingleton<_i57.DeleteKelas>(
        () => _i57.DeleteKelas(gh<_i13.KelasRepository>()));
    gh.lazySingleton<_i58.DeleteKrs>(
        () => _i58.DeleteKrs(gh<_i16.KrsRepository>()));
    gh.factory<_i59.DosenBloc>(() => _i59.DosenBloc(
          repository: gh<_i7.DosenRepository>(),
          prodiRepository: gh<_i31.ProgramStudiRepository>(),
        ));
    gh.lazySingleton<_i60.GetAllKrs>(
        () => _i60.GetAllKrs(gh<_i16.KrsRepository>()));
    gh.lazySingleton<_i61.GetKelas>(
        () => _i61.GetKelas(gh<_i13.KelasRepository>()));
    gh.lazySingleton<_i62.GetPembayaran>(
        () => _i62.GetPembayaran(gh<_i28.PembayaranRepository>()));
    gh.lazySingleton<_i63.GetTagihan>(
        () => _i63.GetTagihan(gh<_i34.TagihanRepository>()));
    gh.factory<_i64.KelasBloc>(() => _i64.KelasBloc(
          getKelas: gh<_i61.GetKelas>(),
          createKelas: gh<_i54.CreateKelas>(),
          updateKelas: gh<_i42.UpdateKelas>(),
          deleteKelas: gh<_i57.DeleteKelas>(),
          mataKuliahRepository: gh<_i25.MataKuliahRepository>(),
          dosenRepository: gh<_i7.DosenRepository>(),
        ));
    gh.factory<_i65.KrsBloc>(() => _i65.KrsBloc(
          getAllKrs: gh<_i60.GetAllKrs>(),
          createKrs: gh<_i55.CreateKrs>(),
          approveKrs: gh<_i46.ApproveKrs>(),
          deleteKrs: gh<_i58.DeleteKrs>(),
          mahasiswaRepository: gh<_i22.MahasiswaRepository>(),
          kelasRepository: gh<_i13.KelasRepository>(),
          tahunAkademikRepository: gh<_i37.TahunAkademikRepository>(),
        ));
    gh.factory<_i66.MahasiswaBloc>(() => _i66.MahasiswaBloc(
          repository: gh<_i22.MahasiswaRepository>(),
          prodiRepository: gh<_i31.ProgramStudiRepository>(),
          dosenRepository: gh<_i7.DosenRepository>(),
        ));
    gh.factory<_i67.MataKuliahBloc>(() => _i67.MataKuliahBloc(
          repository: gh<_i25.MataKuliahRepository>(),
          kurikulumRepository: gh<_i19.KurikulumRepository>(),
        ));
    gh.factory<_i68.PembayaranBloc>(() => _i68.PembayaranBloc(
          getPembayaran: gh<_i62.GetPembayaran>(),
          pembayaranRepository: gh<_i28.PembayaranRepository>(),
          mahasiswaRepository: gh<_i22.MahasiswaRepository>(),
          tagihanRepository: gh<_i34.TagihanRepository>(),
        ));
    gh.factory<_i69.TagihanBloc>(() => _i69.TagihanBloc(
          getTagihan: gh<_i63.GetTagihan>(),
          createTagihan: gh<_i56.CreateTagihan>(),
        ));
    gh.factory<_i70.TahunAkademikBloc>(() =>
        _i70.TahunAkademikBloc(repository: gh<_i37.TahunAkademikRepository>()));
    gh.lazySingleton<_i71.UpdateBerita>(
        () => _i71.UpdateBerita(gh<_i51.BeritaRepository>()));
    gh.factory<_i72.BeritaBloc>(() => _i72.BeritaBloc(
          repository: gh<_i51.BeritaRepository>(),
          createBerita: gh<_i53.CreateBerita>(),
          updateBerita: gh<_i71.UpdateBerita>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i73.RegisterModule {}
