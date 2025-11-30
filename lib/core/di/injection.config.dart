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
    as _i41;
import 'package:siakadapp/features/absensi/data/repositories/absensi_repository_impl.dart'
    as _i43;
import 'package:siakadapp/features/absensi/domain/repositories/absensi_repository.dart'
    as _i42;
import 'package:siakadapp/features/auth/data/datasources/auth_local_datasource.dart'
    as _i3;
import 'package:siakadapp/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i44;
import 'package:siakadapp/features/auth/data/repositories/auth_repository_impl.dart'
    as _i46;
import 'package:siakadapp/features/auth/domain/repositories/auth_repository.dart'
    as _i45;
import 'package:siakadapp/features/berita/data/datasources/berita_remote_datasource.dart'
    as _i47;
import 'package:siakadapp/features/berita/data/repositories/berita_repository_impl.dart'
    as _i49;
import 'package:siakadapp/features/berita/domain/repositories/berita_repository.dart'
    as _i48;
import 'package:siakadapp/features/berita/domain/usecases/create_berita.dart'
    as _i50;
import 'package:siakadapp/features/berita/domain/usecases/update_berita.dart'
    as _i66;
import 'package:siakadapp/features/berita/presentation/bloc/berita_bloc.dart'
    as _i68;
import 'package:siakadapp/features/dosen/data/datasources/dosen_remote_datasource.dart'
    as _i6;
import 'package:siakadapp/features/dosen/data/repositories/dosen_repository_impl.dart'
    as _i8;
import 'package:siakadapp/features/dosen/domain/repositories/dosen_repository.dart'
    as _i7;
import 'package:siakadapp/features/dosen/presentation/bloc/dosen_bloc.dart'
    as _i54;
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
    as _i51;
import 'package:siakadapp/features/kelas/domain/usecases/delete_kelas.dart'
    as _i53;
import 'package:siakadapp/features/kelas/domain/usecases/get_kelas.dart'
    as _i55;
import 'package:siakadapp/features/kelas/domain/usecases/update_kelas.dart'
    as _i40;
import 'package:siakadapp/features/kelas/presentation/bloc/kelas_bloc.dart'
    as _i58;
import 'package:siakadapp/features/krs/data/datasources/krs_remote_datasource.dart'
    as _i15;
import 'package:siakadapp/features/krs/data/repositories/krs_repository_impl.dart'
    as _i60;
import 'package:siakadapp/features/krs/domain/repositories/krs_repository.dart'
    as _i59;
import 'package:siakadapp/features/krs/domain/usecases/approve_krs.dart'
    as _i67;
import 'package:siakadapp/features/krs/domain/usecases/create_krs.dart' as _i69;
import 'package:siakadapp/features/krs/domain/usecases/delete_krs.dart' as _i70;
import 'package:siakadapp/features/krs/domain/usecases/get_all_krs.dart'
    as _i71;
import 'package:siakadapp/features/krs/presentation/bloc/krs_bloc.dart' as _i72;
import 'package:siakadapp/features/kurikulum/data/datasources/kurikulum_remote_datasource.dart'
    as _i16;
import 'package:siakadapp/features/kurikulum/data/repositories/kurikulum_repository_impl.dart'
    as _i18;
import 'package:siakadapp/features/kurikulum/domain/repositories/kurikulum_repository.dart'
    as _i17;
import 'package:siakadapp/features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart'
    as _i19;
import 'package:siakadapp/features/mahasiswa/data/repositories/mahasiswa_repository_impl.dart'
    as _i21;
import 'package:siakadapp/features/mahasiswa/domain/repositories/mahasiswa_repository.dart'
    as _i20;
import 'package:siakadapp/features/mahasiswa/presentation/bloc/mahasiswa_bloc.dart'
    as _i61;
import 'package:siakadapp/features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart'
    as _i22;
import 'package:siakadapp/features/mata_kuliah/data/repositories/mata_kuliah_repository_impl.dart'
    as _i24;
import 'package:siakadapp/features/mata_kuliah/domain/repositories/mata_kuliah_repository.dart'
    as _i23;
import 'package:siakadapp/features/mata_kuliah/presentation/bloc/mata_kuliah_bloc.dart'
    as _i62;
import 'package:siakadapp/features/pembayaran/data/datasources/pembayaran_remote_datasource.dart'
    as _i25;
import 'package:siakadapp/features/pembayaran/data/repositories/pembayaran_repository_impl.dart'
    as _i27;
import 'package:siakadapp/features/pembayaran/domain/repositories/pembayaran_repository.dart'
    as _i26;
import 'package:siakadapp/features/pembayaran/domain/usecases/get_pembayaran.dart'
    as _i56;
import 'package:siakadapp/features/pembayaran/presentation/bloc/pembayaran_bloc.dart'
    as _i63;
import 'package:siakadapp/features/program_studi/data/datasources/program_studi_remote_datasource.dart'
    as _i28;
import 'package:siakadapp/features/program_studi/data/repositories/program_studi_repository_impl.dart'
    as _i30;
import 'package:siakadapp/features/program_studi/domain/repositories/program_studi_repository.dart'
    as _i29;
import 'package:siakadapp/features/tagihan/data/datasources/tagihan_remote_datasource.dart'
    as _i31;
import 'package:siakadapp/features/tagihan/data/repositories/tagihan_repository_impl.dart'
    as _i33;
import 'package:siakadapp/features/tagihan/domain/repositories/tagihan_repository.dart'
    as _i32;
import 'package:siakadapp/features/tagihan/domain/usecases/create_tagihan.dart'
    as _i52;
import 'package:siakadapp/features/tagihan/domain/usecases/get_tagihan.dart'
    as _i57;
import 'package:siakadapp/features/tagihan/presentation/bloc/tagihan_bloc.dart'
    as _i64;
import 'package:siakadapp/features/tahun_akademik/data/datasources/tahun_akademik_remote_datasource.dart'
    as _i34;
import 'package:siakadapp/features/tahun_akademik/data/repositories/tahun_akademik_repository_impl.dart'
    as _i36;
import 'package:siakadapp/features/tahun_akademik/domain/repositories/tahun_akademik_repository.dart'
    as _i35;
import 'package:siakadapp/features/tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart'
    as _i65;
import 'package:siakadapp/features/tugas/data/datasources/tugas_remote_datasource.dart'
    as _i37;
import 'package:siakadapp/features/tugas/data/repositories/tugas_repository_impl.dart'
    as _i39;
import 'package:siakadapp/features/tugas/domain/repositories/tugas_repository.dart'
    as _i38;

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
    gh.lazySingleton<_i16.KurikulumRemoteDataSource>(
        () => _i16.KurikulumRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i17.KurikulumRepository>(() =>
        _i18.KurikulumRepositoryImpl(
            remoteDataSource: gh<_i16.KurikulumRemoteDataSource>()));
    gh.lazySingleton<_i19.MahasiswaRemoteDataSource>(
        () => _i19.MahasiswaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i20.MahasiswaRepository>(() =>
        _i21.MahasiswaRepositoryImpl(
            remoteDataSource: gh<_i19.MahasiswaRemoteDataSource>()));
    gh.lazySingleton<_i22.MataKuliahRemoteDataSource>(() =>
        _i22.MataKuliahRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i23.MataKuliahRepository>(() =>
        _i24.MataKuliahRepositoryImpl(
            remoteDataSource: gh<_i22.MataKuliahRemoteDataSource>()));
    gh.lazySingleton<_i25.PembayaranRemoteDataSource>(() =>
        _i25.PembayaranRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i26.PembayaranRepository>(() =>
        _i27.PembayaranRepositoryImpl(gh<_i25.PembayaranRemoteDataSource>()));
    gh.lazySingleton<_i28.ProgramStudiRemoteDataSource>(() =>
        _i28.ProgramStudiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i29.ProgramStudiRepository>(() =>
        _i30.ProgramStudiRepositoryImpl(
            remoteDataSource: gh<_i28.ProgramStudiRemoteDataSource>()));
    gh.lazySingleton<_i31.TagihanRemoteDataSource>(
        () => _i31.TagihanRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i32.TagihanRepository>(
        () => _i33.TagihanRepositoryImpl(gh<_i31.TagihanRemoteDataSource>()));
    gh.lazySingleton<_i34.TahunAkademikRemoteDataSource>(() =>
        _i34.TahunAkademikRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i35.TahunAkademikRepository>(() =>
        _i36.TahunAkademikRepositoryImpl(
            remoteDataSource: gh<_i34.TahunAkademikRemoteDataSource>()));
    gh.lazySingleton<_i37.TugasRemoteDataSource>(
        () => _i37.TugasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i38.TugasRepository>(
        () => _i39.TugasRepositoryImpl(gh<_i37.TugasRemoteDataSource>()));
    gh.lazySingleton<_i40.UpdateKelas>(
        () => _i40.UpdateKelas(gh<_i13.KelasRepository>()));
    gh.lazySingleton<_i41.AbsensiRemoteDataSource>(
        () => _i41.AbsensiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i42.AbsensiRepository>(
        () => _i43.AbsensiRepositoryImpl(gh<_i41.AbsensiRemoteDataSource>()));
    gh.lazySingleton<_i44.AuthRemoteDataSource>(
        () => _i44.AuthRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i45.AuthRepository>(() => _i46.AuthRepositoryImpl(
          remoteDataSource: gh<_i44.AuthRemoteDataSource>(),
          localDataSource: gh<_i3.AuthLocalDataSource>(),
        ));
    gh.lazySingleton<_i47.BeritaRemoteDataSource>(
        () => _i47.BeritaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i48.BeritaRepository>(
        () => _i49.BeritaRepositoryImpl(gh<_i47.BeritaRemoteDataSource>()));
    gh.lazySingleton<_i50.CreateBerita>(
        () => _i50.CreateBerita(gh<_i48.BeritaRepository>()));
    gh.lazySingleton<_i51.CreateKelas>(
        () => _i51.CreateKelas(gh<_i13.KelasRepository>()));
    gh.lazySingleton<_i52.CreateTagihan>(
        () => _i52.CreateTagihan(gh<_i32.TagihanRepository>()));
    gh.lazySingleton<_i53.DeleteKelas>(
        () => _i53.DeleteKelas(gh<_i13.KelasRepository>()));
    gh.factory<_i54.DosenBloc>(() => _i54.DosenBloc(
          repository: gh<_i7.DosenRepository>(),
          prodiRepository: gh<_i29.ProgramStudiRepository>(),
        ));
    gh.lazySingleton<_i55.GetKelas>(
        () => _i55.GetKelas(gh<_i13.KelasRepository>()));
    gh.lazySingleton<_i56.GetPembayaran>(
        () => _i56.GetPembayaran(gh<_i26.PembayaranRepository>()));
    gh.lazySingleton<_i57.GetTagihan>(
        () => _i57.GetTagihan(gh<_i32.TagihanRepository>()));
    gh.factory<_i58.KelasBloc>(() => _i58.KelasBloc(
          getKelas: gh<_i55.GetKelas>(),
          createKelas: gh<_i51.CreateKelas>(),
          updateKelas: gh<_i40.UpdateKelas>(),
          deleteKelas: gh<_i53.DeleteKelas>(),
          mataKuliahRepository: gh<_i23.MataKuliahRepository>(),
          dosenRepository: gh<_i7.DosenRepository>(),
        ));
    gh.lazySingleton<_i59.KrsRepository>(() => _i60.KrsRepositoryImpl(
          gh<_i15.KrsRemoteDataSource>(),
          gh<_i19.MahasiswaRemoteDataSource>(),
          gh<_i12.KelasRemoteDataSource>(),
          gh<_i22.MataKuliahRemoteDataSource>(),
        ));
    gh.factory<_i61.MahasiswaBloc>(() => _i61.MahasiswaBloc(
          repository: gh<_i20.MahasiswaRepository>(),
          prodiRepository: gh<_i29.ProgramStudiRepository>(),
          dosenRepository: gh<_i7.DosenRepository>(),
        ));
    gh.factory<_i62.MataKuliahBloc>(() => _i62.MataKuliahBloc(
          repository: gh<_i23.MataKuliahRepository>(),
          kurikulumRepository: gh<_i17.KurikulumRepository>(),
        ));
    gh.factory<_i63.PembayaranBloc>(() => _i63.PembayaranBloc(
          getPembayaran: gh<_i56.GetPembayaran>(),
          pembayaranRepository: gh<_i26.PembayaranRepository>(),
          mahasiswaRepository: gh<_i20.MahasiswaRepository>(),
          tagihanRepository: gh<_i32.TagihanRepository>(),
        ));
    gh.factory<_i64.TagihanBloc>(() => _i64.TagihanBloc(
          getTagihan: gh<_i57.GetTagihan>(),
          createTagihan: gh<_i52.CreateTagihan>(),
        ));
    gh.factory<_i65.TahunAkademikBloc>(() =>
        _i65.TahunAkademikBloc(repository: gh<_i35.TahunAkademikRepository>()));
    gh.lazySingleton<_i66.UpdateBerita>(
        () => _i66.UpdateBerita(gh<_i48.BeritaRepository>()));
    gh.lazySingleton<_i67.ApproveKrs>(
        () => _i67.ApproveKrs(gh<_i59.KrsRepository>()));
    gh.factory<_i68.BeritaBloc>(() => _i68.BeritaBloc(
          repository: gh<_i48.BeritaRepository>(),
          createBerita: gh<_i50.CreateBerita>(),
          updateBerita: gh<_i66.UpdateBerita>(),
        ));
    gh.lazySingleton<_i69.CreateKrs>(
        () => _i69.CreateKrs(gh<_i59.KrsRepository>()));
    gh.lazySingleton<_i70.DeleteKrs>(
        () => _i70.DeleteKrs(gh<_i59.KrsRepository>()));
    gh.lazySingleton<_i71.GetAllKrs>(
        () => _i71.GetAllKrs(gh<_i59.KrsRepository>()));
    gh.factory<_i72.KrsBloc>(() => _i72.KrsBloc(
          getAllKrs: gh<_i71.GetAllKrs>(),
          createKrs: gh<_i69.CreateKrs>(),
          approveKrs: gh<_i67.ApproveKrs>(),
          deleteKrs: gh<_i70.DeleteKrs>(),
          mahasiswaRepository: gh<_i20.MahasiswaRepository>(),
          kelasRepository: gh<_i13.KelasRepository>(),
          tahunAkademikRepository: gh<_i35.TahunAkademikRepository>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i73.RegisterModule {}
