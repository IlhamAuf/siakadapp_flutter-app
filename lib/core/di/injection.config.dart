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
import 'package:siakadapp/core/di/register_module.dart' as _i86;
import 'package:siakadapp/core/network/dio_client.dart' as _i4;
import 'package:siakadapp/features/absensi/data/datasources/absensi_remote_datasource.dart'
    as _i49;
import 'package:siakadapp/features/absensi/data/repositories/absensi_repository_impl.dart'
    as _i51;
import 'package:siakadapp/features/absensi/domain/repositories/absensi_repository.dart'
    as _i50;
import 'package:siakadapp/features/auth/data/datasources/auth_local_datasource.dart'
    as _i3;
import 'package:siakadapp/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i52;
import 'package:siakadapp/features/auth/data/repositories/auth_repository_impl.dart'
    as _i54;
import 'package:siakadapp/features/auth/domain/repositories/auth_repository.dart'
    as _i53;
import 'package:siakadapp/features/berita/data/datasources/berita_remote_datasource.dart'
    as _i55;
import 'package:siakadapp/features/berita/data/repositories/berita_repository_impl.dart'
    as _i57;
import 'package:siakadapp/features/berita/domain/repositories/berita_repository.dart'
    as _i56;
import 'package:siakadapp/features/berita/domain/usecases/create_berita.dart'
    as _i58;
import 'package:siakadapp/features/berita/domain/usecases/update_berita.dart'
    as _i76;
import 'package:siakadapp/features/berita/presentation/bloc/berita_bloc.dart'
    as _i78;
import 'package:siakadapp/features/dosen/data/datasources/dosen_remote_datasource.dart'
    as _i7;
import 'package:siakadapp/features/dosen/data/repositories/dosen_repository_impl.dart'
    as _i11;
import 'package:siakadapp/features/dosen/domain/repositories/dosen_repository.dart'
    as _i10;
import 'package:siakadapp/features/dosen/presentation/bloc/dosen_bloc.dart'
    as _i62;
import 'package:siakadapp/features/dosen_portal/data/datasources/dosen_remote_datasource.dart'
    as _i6;
import 'package:siakadapp/features/dosen_portal/data/repositories/dosen_repository_impl.dart'
    as _i9;
import 'package:siakadapp/features/dosen_portal/domain/repositories/dosen_repository.dart'
    as _i8;
import 'package:siakadapp/features/dosen_portal/presentation/bloc/dosen_bloc.dart'
    as _i63;
import 'package:siakadapp/features/fakultas/data/datasources/fakultas_remote_datasource.dart'
    as _i12;
import 'package:siakadapp/features/fakultas/data/repositories/fakultas_repository_impl.dart'
    as _i14;
import 'package:siakadapp/features/fakultas/domain/repositories/fakultas_repository.dart'
    as _i13;
import 'package:siakadapp/features/jadwal/data/datasources/jadwal_remote_datasource.dart'
    as _i15;
import 'package:siakadapp/features/jadwal/data/repositories/jadwal_repository_impl.dart'
    as _i17;
import 'package:siakadapp/features/jadwal/domain/repositories/jadwal_repository.dart'
    as _i16;
import 'package:siakadapp/features/jadwal/presentation/bloc/jadwal_bloc.dart'
    as _i67;
import 'package:siakadapp/features/kelas/data/datasources/kelas_remote_datasource.dart'
    as _i18;
import 'package:siakadapp/features/kelas/data/repositories/kelas_repository_impl.dart'
    as _i20;
import 'package:siakadapp/features/kelas/domain/repositories/kelas_repository.dart'
    as _i19;
import 'package:siakadapp/features/kelas/domain/usecases/create_kelas.dart'
    as _i59;
import 'package:siakadapp/features/kelas/domain/usecases/delete_kelas.dart'
    as _i61;
import 'package:siakadapp/features/kelas/domain/usecases/get_kelas.dart'
    as _i64;
import 'package:siakadapp/features/kelas/domain/usecases/update_kelas.dart'
    as _i46;
import 'package:siakadapp/features/kelas/presentation/bloc/kelas_bloc.dart'
    as _i68;
import 'package:siakadapp/features/krs/data/datasources/krs_remote_datasource.dart'
    as _i21;
import 'package:siakadapp/features/krs/data/repositories/krs_repository_impl.dart'
    as _i70;
import 'package:siakadapp/features/krs/domain/repositories/krs_repository.dart'
    as _i69;
import 'package:siakadapp/features/krs/domain/usecases/approve_krs.dart'
    as _i77;
import 'package:siakadapp/features/krs/domain/usecases/create_krs.dart' as _i79;
import 'package:siakadapp/features/krs/domain/usecases/create_student_krs.dart'
    as _i80;
import 'package:siakadapp/features/krs/domain/usecases/delete_krs.dart' as _i81;
import 'package:siakadapp/features/krs/domain/usecases/delete_student_krs.dart'
    as _i82;
import 'package:siakadapp/features/krs/domain/usecases/get_all_krs.dart'
    as _i83;
import 'package:siakadapp/features/krs/domain/usecases/get_student_krs.dart'
    as _i84;
import 'package:siakadapp/features/krs/presentation/bloc/krs_bloc.dart' as _i85;
import 'package:siakadapp/features/kurikulum/data/datasources/kurikulum_remote_datasource.dart'
    as _i22;
import 'package:siakadapp/features/kurikulum/data/repositories/kurikulum_repository_impl.dart'
    as _i24;
import 'package:siakadapp/features/kurikulum/domain/repositories/kurikulum_repository.dart'
    as _i23;
import 'package:siakadapp/features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart'
    as _i25;
import 'package:siakadapp/features/mahasiswa/data/repositories/mahasiswa_repository_impl.dart'
    as _i27;
import 'package:siakadapp/features/mahasiswa/domain/repositories/mahasiswa_repository.dart'
    as _i26;
import 'package:siakadapp/features/mahasiswa/presentation/bloc/mahasiswa_bloc.dart'
    as _i71;
import 'package:siakadapp/features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart'
    as _i28;
import 'package:siakadapp/features/mata_kuliah/data/repositories/mata_kuliah_repository_impl.dart'
    as _i30;
import 'package:siakadapp/features/mata_kuliah/domain/repositories/mata_kuliah_repository.dart'
    as _i29;
import 'package:siakadapp/features/mata_kuliah/presentation/bloc/mata_kuliah_bloc.dart'
    as _i72;
import 'package:siakadapp/features/pembayaran/data/datasources/pembayaran_remote_datasource.dart'
    as _i31;
import 'package:siakadapp/features/pembayaran/data/repositories/pembayaran_repository_impl.dart'
    as _i33;
import 'package:siakadapp/features/pembayaran/domain/repositories/pembayaran_repository.dart'
    as _i32;
import 'package:siakadapp/features/pembayaran/domain/usecases/get_pembayaran.dart'
    as _i65;
import 'package:siakadapp/features/pembayaran/presentation/bloc/pembayaran_bloc.dart'
    as _i73;
import 'package:siakadapp/features/program_studi/data/datasources/program_studi_remote_datasource.dart'
    as _i34;
import 'package:siakadapp/features/program_studi/data/repositories/program_studi_repository_impl.dart'
    as _i36;
import 'package:siakadapp/features/program_studi/domain/repositories/program_studi_repository.dart'
    as _i35;
import 'package:siakadapp/features/tagihan/data/datasources/tagihan_remote_datasource.dart'
    as _i37;
import 'package:siakadapp/features/tagihan/data/repositories/tagihan_repository_impl.dart'
    as _i39;
import 'package:siakadapp/features/tagihan/domain/repositories/tagihan_repository.dart'
    as _i38;
import 'package:siakadapp/features/tagihan/domain/usecases/create_tagihan.dart'
    as _i60;
import 'package:siakadapp/features/tagihan/domain/usecases/get_tagihan.dart'
    as _i66;
import 'package:siakadapp/features/tagihan/presentation/bloc/tagihan_bloc.dart'
    as _i74;
import 'package:siakadapp/features/tahun_akademik/data/datasources/tahun_akademik_remote_datasource.dart'
    as _i40;
import 'package:siakadapp/features/tahun_akademik/data/repositories/tahun_akademik_repository_impl.dart'
    as _i42;
import 'package:siakadapp/features/tahun_akademik/domain/repositories/tahun_akademik_repository.dart'
    as _i41;
import 'package:siakadapp/features/tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart'
    as _i75;
import 'package:siakadapp/features/tugas/data/datasources/tugas_remote_datasource.dart'
    as _i43;
import 'package:siakadapp/features/tugas/data/repositories/tugas_repository_impl.dart'
    as _i45;
import 'package:siakadapp/features/tugas/domain/repositories/tugas_repository.dart'
    as _i44;
import 'package:siakadapp/features/upload/data/datasources/upload_remote_datasource.dart'
    as _i47;
import 'package:siakadapp/features/upload/data/repositories/upload_repository_impl.dart'
    as _i48;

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
    gh.factory<_i6.DosenRemoteDataSource>(
        () => _i6.DosenRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i7.DosenRemoteDataSource>(
        () => _i7.DosenRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i8.DosenRepository>(
        () => _i9.DosenRepositoryImpl(gh<_i6.DosenRemoteDataSource>()));
    gh.lazySingleton<_i10.DosenRepository>(() => _i11.DosenRepositoryImpl(
        remoteDataSource: gh<_i7.DosenRemoteDataSource>()));
    gh.lazySingleton<_i12.FakultasRemoteDataSource>(
        () => _i12.FakultasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i13.FakultasRepository>(() => _i14.FakultasRepositoryImpl(
        remoteDataSource: gh<_i12.FakultasRemoteDataSource>()));
    gh.lazySingleton<_i15.JadwalRemoteDataSource>(
        () => _i15.JadwalRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i16.JadwalRepository>(
        () => _i17.JadwalRepositoryImpl(gh<_i15.JadwalRemoteDataSource>()));
    gh.lazySingleton<_i18.KelasRemoteDataSource>(
        () => _i18.KelasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i19.KelasRepository>(
        () => _i20.KelasRepositoryImpl(gh<_i18.KelasRemoteDataSource>()));
    gh.lazySingleton<_i21.KrsRemoteDataSource>(
        () => _i21.KrsRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i22.KurikulumRemoteDataSource>(
        () => _i22.KurikulumRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i23.KurikulumRepository>(() =>
        _i24.KurikulumRepositoryImpl(
            remoteDataSource: gh<_i22.KurikulumRemoteDataSource>()));
    gh.lazySingleton<_i25.MahasiswaRemoteDataSource>(
        () => _i25.MahasiswaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i26.MahasiswaRepository>(() =>
        _i27.MahasiswaRepositoryImpl(
            remoteDataSource: gh<_i25.MahasiswaRemoteDataSource>()));
    gh.lazySingleton<_i28.MataKuliahRemoteDataSource>(() =>
        _i28.MataKuliahRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i29.MataKuliahRepository>(() =>
        _i30.MataKuliahRepositoryImpl(
            remoteDataSource: gh<_i28.MataKuliahRemoteDataSource>()));
    gh.lazySingleton<_i31.PembayaranRemoteDataSource>(() =>
        _i31.PembayaranRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i32.PembayaranRepository>(() =>
        _i33.PembayaranRepositoryImpl(gh<_i31.PembayaranRemoteDataSource>()));
    gh.lazySingleton<_i34.ProgramStudiRemoteDataSource>(() =>
        _i34.ProgramStudiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i35.ProgramStudiRepository>(() =>
        _i36.ProgramStudiRepositoryImpl(
            remoteDataSource: gh<_i34.ProgramStudiRemoteDataSource>()));
    gh.lazySingleton<_i37.TagihanRemoteDataSource>(
        () => _i37.TagihanRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i38.TagihanRepository>(
        () => _i39.TagihanRepositoryImpl(gh<_i37.TagihanRemoteDataSource>()));
    gh.lazySingleton<_i40.TahunAkademikRemoteDataSource>(() =>
        _i40.TahunAkademikRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i41.TahunAkademikRepository>(() =>
        _i42.TahunAkademikRepositoryImpl(
            remoteDataSource: gh<_i40.TahunAkademikRemoteDataSource>()));
    gh.lazySingleton<_i43.TugasRemoteDataSource>(
        () => _i43.TugasRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i44.TugasRepository>(
        () => _i45.TugasRepositoryImpl(gh<_i43.TugasRemoteDataSource>()));
    gh.lazySingleton<_i46.UpdateKelas>(
        () => _i46.UpdateKelas(gh<_i19.KelasRepository>()));
    gh.lazySingleton<_i47.UploadRemoteDataSource>(
        () => _i47.UploadRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i48.UploadRepository>(
        () => _i48.UploadRepositoryImpl(gh<_i47.UploadRemoteDataSource>()));
    gh.lazySingleton<_i49.AbsensiRemoteDataSource>(
        () => _i49.AbsensiRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i50.AbsensiRepository>(
        () => _i51.AbsensiRepositoryImpl(gh<_i49.AbsensiRemoteDataSource>()));
    gh.lazySingleton<_i52.AuthRemoteDataSource>(
        () => _i52.AuthRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i53.AuthRepository>(() => _i54.AuthRepositoryImpl(
          remoteDataSource: gh<_i52.AuthRemoteDataSource>(),
          localDataSource: gh<_i3.AuthLocalDataSource>(),
        ));
    gh.lazySingleton<_i55.BeritaRemoteDataSource>(
        () => _i55.BeritaRemoteDataSource(gh<_i5.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i56.BeritaRepository>(
        () => _i57.BeritaRepositoryImpl(gh<_i55.BeritaRemoteDataSource>()));
    gh.lazySingleton<_i58.CreateBerita>(
        () => _i58.CreateBerita(gh<_i56.BeritaRepository>()));
    gh.lazySingleton<_i59.CreateKelas>(
        () => _i59.CreateKelas(gh<_i19.KelasRepository>()));
    gh.lazySingleton<_i60.CreateTagihan>(
        () => _i60.CreateTagihan(gh<_i38.TagihanRepository>()));
    gh.lazySingleton<_i61.DeleteKelas>(
        () => _i61.DeleteKelas(gh<_i19.KelasRepository>()));
    gh.factory<_i62.DosenBloc>(() => _i62.DosenBloc(
          repository: gh<_i10.DosenRepository>(),
          prodiRepository: gh<_i35.ProgramStudiRepository>(),
        ));
    gh.factory<_i63.DosenPortalBloc>(
        () => _i63.DosenPortalBloc(gh<_i8.DosenRepository>()));
    gh.lazySingleton<_i64.GetKelas>(
        () => _i64.GetKelas(gh<_i19.KelasRepository>()));
    gh.lazySingleton<_i65.GetPembayaran>(
        () => _i65.GetPembayaran(gh<_i32.PembayaranRepository>()));
    gh.lazySingleton<_i66.GetTagihan>(
        () => _i66.GetTagihan(gh<_i38.TagihanRepository>()));
    gh.factory<_i67.JadwalBloc>(
        () => _i67.JadwalBloc(gh<_i16.JadwalRepository>()));
    gh.factory<_i68.KelasBloc>(() => _i68.KelasBloc(
          getKelas: gh<_i64.GetKelas>(),
          createKelas: gh<_i59.CreateKelas>(),
          updateKelas: gh<_i46.UpdateKelas>(),
          deleteKelas: gh<_i61.DeleteKelas>(),
          mataKuliahRepository: gh<_i29.MataKuliahRepository>(),
          dosenRepository: gh<_i10.DosenRepository>(),
        ));
    gh.lazySingleton<_i69.KrsRepository>(() => _i70.KrsRepositoryImpl(
          gh<_i21.KrsRemoteDataSource>(),
          gh<_i25.MahasiswaRemoteDataSource>(),
          gh<_i18.KelasRemoteDataSource>(),
          gh<_i28.MataKuliahRemoteDataSource>(),
        ));
    gh.factory<_i71.MahasiswaBloc>(() => _i71.MahasiswaBloc(
          repository: gh<_i26.MahasiswaRepository>(),
          prodiRepository: gh<_i35.ProgramStudiRepository>(),
          dosenRepository: gh<_i10.DosenRepository>(),
          uploadRepository: gh<_i48.UploadRepository>(),
        ));
    gh.factory<_i72.MataKuliahBloc>(() => _i72.MataKuliahBloc(
          repository: gh<_i29.MataKuliahRepository>(),
          kurikulumRepository: gh<_i23.KurikulumRepository>(),
        ));
    gh.factory<_i73.PembayaranBloc>(() => _i73.PembayaranBloc(
          getPembayaran: gh<_i65.GetPembayaran>(),
          pembayaranRepository: gh<_i32.PembayaranRepository>(),
          mahasiswaRepository: gh<_i26.MahasiswaRepository>(),
          tagihanRepository: gh<_i38.TagihanRepository>(),
        ));
    gh.factory<_i74.TagihanBloc>(() => _i74.TagihanBloc(
          getTagihan: gh<_i66.GetTagihan>(),
          createTagihan: gh<_i60.CreateTagihan>(),
        ));
    gh.factory<_i75.TahunAkademikBloc>(() =>
        _i75.TahunAkademikBloc(repository: gh<_i41.TahunAkademikRepository>()));
    gh.lazySingleton<_i76.UpdateBerita>(
        () => _i76.UpdateBerita(gh<_i56.BeritaRepository>()));
    gh.lazySingleton<_i77.ApproveKrs>(
        () => _i77.ApproveKrs(gh<_i69.KrsRepository>()));
    gh.factory<_i78.BeritaBloc>(() => _i78.BeritaBloc(
          repository: gh<_i56.BeritaRepository>(),
          createBerita: gh<_i58.CreateBerita>(),
          updateBerita: gh<_i76.UpdateBerita>(),
        ));
    gh.lazySingleton<_i79.CreateKrs>(
        () => _i79.CreateKrs(gh<_i69.KrsRepository>()));
    gh.lazySingleton<_i80.CreateStudentKrs>(
        () => _i80.CreateStudentKrs(gh<_i69.KrsRepository>()));
    gh.lazySingleton<_i81.DeleteKrs>(
        () => _i81.DeleteKrs(gh<_i69.KrsRepository>()));
    gh.lazySingleton<_i82.DeleteStudentKrs>(
        () => _i82.DeleteStudentKrs(gh<_i69.KrsRepository>()));
    gh.lazySingleton<_i83.GetAllKrs>(
        () => _i83.GetAllKrs(gh<_i69.KrsRepository>()));
    gh.lazySingleton<_i84.GetStudentKrs>(
        () => _i84.GetStudentKrs(gh<_i69.KrsRepository>()));
    gh.factory<_i85.KrsBloc>(() => _i85.KrsBloc(
          getAllKrs: gh<_i83.GetAllKrs>(),
          createKrs: gh<_i79.CreateKrs>(),
          approveKrs: gh<_i77.ApproveKrs>(),
          deleteKrs: gh<_i81.DeleteKrs>(),
          getStudentKrs: gh<_i84.GetStudentKrs>(),
          createStudentKrs: gh<_i80.CreateStudentKrs>(),
          deleteStudentKrs: gh<_i82.DeleteStudentKrs>(),
          mahasiswaRepository: gh<_i26.MahasiswaRepository>(),
          kelasRepository: gh<_i19.KelasRepository>(),
          tahunAkademikRepository: gh<_i41.TahunAkademikRepository>(),
          mataKuliahRepository: gh<_i29.MataKuliahRepository>(),
          dosenRepository: gh<_i10.DosenRepository>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i86.RegisterModule {}
