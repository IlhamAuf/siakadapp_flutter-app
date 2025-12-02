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
import 'package:siakadapp/core/di/register_module.dart' as _i79;
import 'package:siakadapp/core/network/dio_client.dart' as _i4;
import 'package:siakadapp/features/absensi/data/datasources/absensi_remote_datasource.dart'
    as _i46;
import 'package:siakadapp/features/absensi/data/repositories/absensi_repository_impl.dart'
    as _i48;
import 'package:siakadapp/features/absensi/domain/repositories/absensi_repository.dart'
    as _i47;
import 'package:siakadapp/features/auth/data/datasources/auth_local_datasource.dart'
    as _i3;
import 'package:siakadapp/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i49;
import 'package:siakadapp/features/auth/data/repositories/auth_repository_impl.dart'
    as _i51;
import 'package:siakadapp/features/auth/domain/repositories/auth_repository.dart'
    as _i50;
import 'package:siakadapp/features/berita/data/datasources/berita_remote_datasource.dart'
    as _i52;
import 'package:siakadapp/features/berita/data/repositories/berita_repository_impl.dart'
    as _i54;
import 'package:siakadapp/features/berita/domain/repositories/berita_repository.dart'
    as _i53;
import 'package:siakadapp/features/berita/domain/usecases/create_berita.dart'
    as _i55;
import 'package:siakadapp/features/berita/domain/usecases/update_berita.dart'
    as _i72;
import 'package:siakadapp/features/berita/presentation/bloc/berita_bloc.dart'
    as _i74;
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
import 'package:siakadapp/features/jadwal/data/datasources/jadwal_remote_datasource.dart'
    as _i12;
import 'package:siakadapp/features/jadwal/data/repositories/jadwal_repository_impl.dart'
    as _i14;
import 'package:siakadapp/features/jadwal/domain/repositories/jadwal_repository.dart'
    as _i13;
import 'package:siakadapp/features/jadwal/presentation/bloc/jadwal_bloc.dart'
    as _i63;
import 'package:siakadapp/features/kelas/data/datasources/kelas_remote_datasource.dart'
    as _i15;
import 'package:siakadapp/features/kelas/data/repositories/kelas_repository_impl.dart'
    as _i17;
import 'package:siakadapp/features/kelas/domain/repositories/kelas_repository.dart'
    as _i16;
import 'package:siakadapp/features/kelas/domain/usecases/create_kelas.dart'
    as _i56;
import 'package:siakadapp/features/kelas/domain/usecases/delete_kelas.dart'
    as _i58;
import 'package:siakadapp/features/kelas/domain/usecases/get_kelas.dart'
    as _i60;
import 'package:siakadapp/features/kelas/domain/usecases/update_kelas.dart'
    as _i43;
import 'package:siakadapp/features/kelas/presentation/bloc/kelas_bloc.dart'
    as _i64;
import 'package:siakadapp/features/krs/data/datasources/krs_remote_datasource.dart'
    as _i18;
import 'package:siakadapp/features/krs/data/repositories/krs_repository_impl.dart'
    as _i66;
import 'package:siakadapp/features/krs/domain/repositories/krs_repository.dart'
    as _i65;
import 'package:siakadapp/features/krs/domain/usecases/approve_krs.dart'
    as _i73;
import 'package:siakadapp/features/krs/domain/usecases/create_krs.dart' as _i75;
import 'package:siakadapp/features/krs/domain/usecases/delete_krs.dart' as _i76;
import 'package:siakadapp/features/krs/domain/usecases/get_all_krs.dart'
    as _i77;
import 'package:siakadapp/features/krs/presentation/bloc/krs_bloc.dart' as _i78;
import 'package:siakadapp/features/kurikulum/data/datasources/kurikulum_remote_datasource.dart'
    as _i19;
import 'package:siakadapp/features/kurikulum/data/repositories/kurikulum_repository_impl.dart'
    as _i21;
import 'package:siakadapp/features/kurikulum/domain/repositories/kurikulum_repository.dart'
    as _i20;
import 'package:siakadapp/features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart'
    as _i22;
import 'package:siakadapp/features/mahasiswa/data/repositories/mahasiswa_repository_impl.dart'
    as _i24;
import 'package:siakadapp/features/mahasiswa/domain/repositories/mahasiswa_repository.dart'
    as _i23;
import 'package:siakadapp/features/mahasiswa/presentation/bloc/mahasiswa_bloc.dart'
    as _i67;
import 'package:siakadapp/features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart'
    as _i25;
import 'package:siakadapp/features/mata_kuliah/data/repositories/mata_kuliah_repository_impl.dart'
    as _i27;
import 'package:siakadapp/features/mata_kuliah/domain/repositories/mata_kuliah_repository.dart'
    as _i26;
import 'package:siakadapp/features/mata_kuliah/presentation/bloc/mata_kuliah_bloc.dart'
    as _i68;
import 'package:siakadapp/features/pembayaran/data/datasources/pembayaran_remote_datasource.dart'
    as _i28;
import 'package:siakadapp/features/pembayaran/data/repositories/pembayaran_repository_impl.dart'
    as _i30;
import 'package:siakadapp/features/pembayaran/domain/repositories/pembayaran_repository.dart'
    as _i29;
import 'package:siakadapp/features/pembayaran/domain/usecases/get_pembayaran.dart'
    as _i61;
import 'package:siakadapp/features/pembayaran/presentation/bloc/pembayaran_bloc.dart'
    as _i69;
import 'package:siakadapp/features/program_studi/data/datasources/program_studi_remote_datasource.dart'
    as _i31;
import 'package:siakadapp/features/program_studi/data/repositories/program_studi_repository_impl.dart'
    as _i33;
import 'package:siakadapp/features/program_studi/domain/repositories/program_studi_repository.dart'
    as _i32;
import 'package:siakadapp/features/tagihan/data/datasources/tagihan_remote_datasource.dart'
    as _i34;
import 'package:siakadapp/features/tagihan/data/repositories/tagihan_repository_impl.dart'
    as _i36;
import 'package:siakadapp/features/tagihan/domain/repositories/tagihan_repository.dart'
    as _i35;
import 'package:siakadapp/features/tagihan/domain/usecases/create_tagihan.dart'
    as _i57;
import 'package:siakadapp/features/tagihan/domain/usecases/get_tagihan.dart'
    as _i62;
import 'package:siakadapp/features/tagihan/presentation/bloc/tagihan_bloc.dart'
    as _i70;
import 'package:siakadapp/features/tahun_akademik/data/datasources/tahun_akademik_remote_datasource.dart'
    as _i37;
import 'package:siakadapp/features/tahun_akademik/data/repositories/tahun_akademik_repository_impl.dart'
    as _i39;
import 'package:siakadapp/features/tahun_akademik/domain/repositories/tahun_akademik_repository.dart'
    as _i38;
import 'package:siakadapp/features/tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart'
    as _i71;
import 'package:siakadapp/features/tugas/data/datasources/tugas_remote_datasource.dart'
    as _i40;
import 'package:siakadapp/features/tugas/data/repositories/tugas_repository_impl.dart'
    as _i42;
import 'package:siakadapp/features/tugas/domain/repositories/tugas_repository.dart'
    as _i41;
import 'package:siakadapp/features/upload/data/datasources/upload_remote_datasource.dart'
    as _i44;
import 'package:siakadapp/features/upload/data/repositories/upload_repository_impl.dart'
    as _i45;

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
    gh.lazySingleton<_i12.JadwalRemoteDataSource>(
        () => _i12.JadwalRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i13.JadwalRepository>(
        () => _i14.JadwalRepositoryImpl(gh<_i12.JadwalRemoteDataSource>()));
    gh.lazySingleton<_i15.KelasRemoteDataSource>(
        () => _i15.KelasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i16.KelasRepository>(
        () => _i17.KelasRepositoryImpl(gh<_i15.KelasRemoteDataSource>()));
    gh.lazySingleton<_i18.KrsRemoteDataSource>(
        () => _i18.KrsRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i19.KurikulumRemoteDataSource>(
        () => _i19.KurikulumRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i20.KurikulumRepository>(() =>
        _i21.KurikulumRepositoryImpl(
            remoteDataSource: gh<_i19.KurikulumRemoteDataSource>()));
    gh.lazySingleton<_i22.MahasiswaRemoteDataSource>(
        () => _i22.MahasiswaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i23.MahasiswaRepository>(() =>
        _i24.MahasiswaRepositoryImpl(
            remoteDataSource: gh<_i22.MahasiswaRemoteDataSource>()));
    gh.lazySingleton<_i25.MataKuliahRemoteDataSource>(() =>
        _i25.MataKuliahRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i26.MataKuliahRepository>(() =>
        _i27.MataKuliahRepositoryImpl(
            remoteDataSource: gh<_i25.MataKuliahRemoteDataSource>()));
    gh.lazySingleton<_i28.PembayaranRemoteDataSource>(() =>
        _i28.PembayaranRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i29.PembayaranRepository>(() =>
        _i30.PembayaranRepositoryImpl(gh<_i28.PembayaranRemoteDataSource>()));
    gh.lazySingleton<_i31.ProgramStudiRemoteDataSource>(() =>
        _i31.ProgramStudiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i32.ProgramStudiRepository>(() =>
        _i33.ProgramStudiRepositoryImpl(
            remoteDataSource: gh<_i31.ProgramStudiRemoteDataSource>()));
    gh.lazySingleton<_i34.TagihanRemoteDataSource>(
        () => _i34.TagihanRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i35.TagihanRepository>(
        () => _i36.TagihanRepositoryImpl(gh<_i34.TagihanRemoteDataSource>()));
    gh.lazySingleton<_i37.TahunAkademikRemoteDataSource>(() =>
        _i37.TahunAkademikRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i38.TahunAkademikRepository>(() =>
        _i39.TahunAkademikRepositoryImpl(
            remoteDataSource: gh<_i37.TahunAkademikRemoteDataSource>()));
    gh.lazySingleton<_i40.TugasRemoteDataSource>(
        () => _i40.TugasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i41.TugasRepository>(
        () => _i42.TugasRepositoryImpl(gh<_i40.TugasRemoteDataSource>()));
    gh.lazySingleton<_i43.UpdateKelas>(
        () => _i43.UpdateKelas(gh<_i16.KelasRepository>()));
    gh.lazySingleton<_i44.UploadRemoteDataSource>(
        () => _i44.UploadRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i45.UploadRepository>(
        () => _i45.UploadRepositoryImpl(gh<_i44.UploadRemoteDataSource>()));
    gh.lazySingleton<_i46.AbsensiRemoteDataSource>(
        () => _i46.AbsensiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i47.AbsensiRepository>(
        () => _i48.AbsensiRepositoryImpl(gh<_i46.AbsensiRemoteDataSource>()));
    gh.lazySingleton<_i49.AuthRemoteDataSource>(
        () => _i49.AuthRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i50.AuthRepository>(() => _i51.AuthRepositoryImpl(
          remoteDataSource: gh<_i49.AuthRemoteDataSource>(),
          localDataSource: gh<_i3.AuthLocalDataSource>(),
        ));
    gh.lazySingleton<_i52.BeritaRemoteDataSource>(
        () => _i52.BeritaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i53.BeritaRepository>(
        () => _i54.BeritaRepositoryImpl(gh<_i52.BeritaRemoteDataSource>()));
    gh.lazySingleton<_i55.CreateBerita>(
        () => _i55.CreateBerita(gh<_i53.BeritaRepository>()));
    gh.lazySingleton<_i56.CreateKelas>(
        () => _i56.CreateKelas(gh<_i16.KelasRepository>()));
    gh.lazySingleton<_i57.CreateTagihan>(
        () => _i57.CreateTagihan(gh<_i35.TagihanRepository>()));
    gh.lazySingleton<_i58.DeleteKelas>(
        () => _i58.DeleteKelas(gh<_i16.KelasRepository>()));
    gh.factory<_i59.DosenBloc>(() => _i59.DosenBloc(
          repository: gh<_i7.DosenRepository>(),
          prodiRepository: gh<_i32.ProgramStudiRepository>(),
        ));
    gh.lazySingleton<_i60.GetKelas>(
        () => _i60.GetKelas(gh<_i16.KelasRepository>()));
    gh.lazySingleton<_i61.GetPembayaran>(
        () => _i61.GetPembayaran(gh<_i29.PembayaranRepository>()));
    gh.lazySingleton<_i62.GetTagihan>(
        () => _i62.GetTagihan(gh<_i35.TagihanRepository>()));
    gh.factory<_i63.JadwalBloc>(
        () => _i63.JadwalBloc(gh<_i13.JadwalRepository>()));
    gh.factory<_i64.KelasBloc>(() => _i64.KelasBloc(
          getKelas: gh<_i60.GetKelas>(),
          createKelas: gh<_i56.CreateKelas>(),
          updateKelas: gh<_i43.UpdateKelas>(),
          deleteKelas: gh<_i58.DeleteKelas>(),
          mataKuliahRepository: gh<_i26.MataKuliahRepository>(),
          dosenRepository: gh<_i7.DosenRepository>(),
        ));
    gh.lazySingleton<_i65.KrsRepository>(() => _i66.KrsRepositoryImpl(
          gh<_i18.KrsRemoteDataSource>(),
          gh<_i22.MahasiswaRemoteDataSource>(),
          gh<_i15.KelasRemoteDataSource>(),
          gh<_i25.MataKuliahRemoteDataSource>(),
        ));
    gh.factory<_i67.MahasiswaBloc>(() => _i67.MahasiswaBloc(
          repository: gh<_i23.MahasiswaRepository>(),
          prodiRepository: gh<_i32.ProgramStudiRepository>(),
          dosenRepository: gh<_i7.DosenRepository>(),
          uploadRepository: gh<_i45.UploadRepository>(),
        ));
    gh.factory<_i68.MataKuliahBloc>(() => _i68.MataKuliahBloc(
          repository: gh<_i26.MataKuliahRepository>(),
          kurikulumRepository: gh<_i20.KurikulumRepository>(),
        ));
    gh.factory<_i69.PembayaranBloc>(() => _i69.PembayaranBloc(
          getPembayaran: gh<_i61.GetPembayaran>(),
          pembayaranRepository: gh<_i29.PembayaranRepository>(),
          mahasiswaRepository: gh<_i23.MahasiswaRepository>(),
          tagihanRepository: gh<_i35.TagihanRepository>(),
        ));
    gh.factory<_i70.TagihanBloc>(() => _i70.TagihanBloc(
          getTagihan: gh<_i62.GetTagihan>(),
          createTagihan: gh<_i57.CreateTagihan>(),
        ));
    gh.factory<_i71.TahunAkademikBloc>(() =>
        _i71.TahunAkademikBloc(repository: gh<_i38.TahunAkademikRepository>()));
    gh.lazySingleton<_i72.UpdateBerita>(
        () => _i72.UpdateBerita(gh<_i53.BeritaRepository>()));
    gh.lazySingleton<_i73.ApproveKrs>(
        () => _i73.ApproveKrs(gh<_i65.KrsRepository>()));
    gh.factory<_i74.BeritaBloc>(() => _i74.BeritaBloc(
          repository: gh<_i53.BeritaRepository>(),
          createBerita: gh<_i55.CreateBerita>(),
          updateBerita: gh<_i72.UpdateBerita>(),
        ));
    gh.lazySingleton<_i75.CreateKrs>(
        () => _i75.CreateKrs(gh<_i65.KrsRepository>()));
    gh.lazySingleton<_i76.DeleteKrs>(
        () => _i76.DeleteKrs(gh<_i65.KrsRepository>()));
    gh.lazySingleton<_i77.GetAllKrs>(
        () => _i77.GetAllKrs(gh<_i65.KrsRepository>()));
    gh.factory<_i78.KrsBloc>(() => _i78.KrsBloc(
          getAllKrs: gh<_i77.GetAllKrs>(),
          createKrs: gh<_i75.CreateKrs>(),
          approveKrs: gh<_i73.ApproveKrs>(),
          deleteKrs: gh<_i76.DeleteKrs>(),
          mahasiswaRepository: gh<_i23.MahasiswaRepository>(),
          kelasRepository: gh<_i16.KelasRepository>(),
          tahunAkademikRepository: gh<_i38.TahunAkademikRepository>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i79.RegisterModule {}
