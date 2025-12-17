// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i6;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:shared_preferences/shared_preferences.dart' as _i4;
import 'package:siakadapp/core/di/register_module.dart' as _i91;
import 'package:siakadapp/core/network/dio_client.dart' as _i5;
import 'package:siakadapp/features/absensi/data/datasources/absensi_remote_datasource.dart'
    as _i53;
import 'package:siakadapp/features/absensi/data/datasources/admin_absensi_remote_datasource.dart'
    as _i56;
import 'package:siakadapp/features/absensi/data/repositories/absensi_repository_impl.dart'
    as _i55;
import 'package:siakadapp/features/absensi/domain/repositories/absensi_repository.dart'
    as _i54;
import 'package:siakadapp/features/absensi/presentation/bloc/absensi_bloc.dart'
    as _i80;
import 'package:siakadapp/features/auth/data/datasources/auth_local_datasource.dart'
    as _i3;
import 'package:siakadapp/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i57;
import 'package:siakadapp/features/auth/data/repositories/auth_repository_impl.dart'
    as _i59;
import 'package:siakadapp/features/auth/domain/repositories/auth_repository.dart'
    as _i58;
import 'package:siakadapp/features/berita/data/datasources/berita_remote_datasource.dart'
    as _i60;
import 'package:siakadapp/features/berita/data/repositories/berita_repository_impl.dart'
    as _i62;
import 'package:siakadapp/features/berita/domain/repositories/berita_repository.dart'
    as _i61;
import 'package:siakadapp/features/berita/domain/usecases/create_berita.dart'
    as _i63;
import 'package:siakadapp/features/berita/domain/usecases/update_berita.dart'
    as _i79;
import 'package:siakadapp/features/berita/presentation/bloc/berita_bloc.dart'
    as _i82;
import 'package:siakadapp/features/dosen/data/datasources/dosen_remote_datasource.dart'
    as _i7;
import 'package:siakadapp/features/dosen/data/repositories/dosen_repository_impl.dart'
    as _i12;
import 'package:siakadapp/features/dosen/domain/repositories/dosen_repository.dart'
    as _i11;
import 'package:siakadapp/features/dosen/presentation/bloc/dosen_bloc.dart'
    as _i66;
import 'package:siakadapp/features/dosen_portal/data/datasources/dosen_remote_datasource.dart'
    as _i8;
import 'package:siakadapp/features/dosen_portal/data/repositories/dosen_repository_impl.dart'
    as _i10;
import 'package:siakadapp/features/dosen_portal/domain/repositories/dosen_repository.dart'
    as _i9;
import 'package:siakadapp/features/dosen_portal/presentation/bloc/dosen_bloc.dart'
    as _i69;
import 'package:siakadapp/features/dosen_portal/presentation/bloc/dosen_mahasiswa_bloc.dart'
    as _i67;
import 'package:siakadapp/features/fakultas/data/datasources/fakultas_remote_datasource.dart'
    as _i13;
import 'package:siakadapp/features/fakultas/data/repositories/fakultas_repository_impl.dart'
    as _i15;
import 'package:siakadapp/features/fakultas/domain/repositories/fakultas_repository.dart'
    as _i14;
import 'package:siakadapp/features/jadwal/data/datasources/jadwal_remote_datasource.dart'
    as _i16;
import 'package:siakadapp/features/jadwal/data/repositories/jadwal_repository_impl.dart'
    as _i18;
import 'package:siakadapp/features/jadwal/domain/repositories/jadwal_repository.dart'
    as _i17;
import 'package:siakadapp/features/jadwal/presentation/bloc/jadwal_bloc.dart'
    as _i89;
import 'package:siakadapp/features/kelas/data/datasources/kelas_remote_datasource.dart'
    as _i19;
import 'package:siakadapp/features/kelas/data/repositories/kelas_repository_impl.dart'
    as _i21;
import 'package:siakadapp/features/kelas/domain/repositories/kelas_repository.dart'
    as _i20;
import 'package:siakadapp/features/kelas/domain/usecases/create_kelas.dart'
    as _i64;
import 'package:siakadapp/features/kelas/domain/usecases/delete_kelas.dart'
    as _i65;
import 'package:siakadapp/features/kelas/domain/usecases/get_kelas.dart'
    as _i70;
import 'package:siakadapp/features/kelas/domain/usecases/update_kelas.dart'
    as _i50;
import 'package:siakadapp/features/kelas/presentation/bloc/kelas_bloc.dart'
    as _i71;
import 'package:siakadapp/features/krs/data/datasources/krs_remote_datasource.dart'
    as _i22;
import 'package:siakadapp/features/krs/data/repositories/krs_repository_impl.dart'
    as _i73;
import 'package:siakadapp/features/krs/domain/repositories/krs_repository.dart'
    as _i72;
import 'package:siakadapp/features/krs/domain/usecases/approve_krs.dart'
    as _i81;
import 'package:siakadapp/features/krs/domain/usecases/create_krs.dart' as _i83;
import 'package:siakadapp/features/krs/domain/usecases/create_student_krs.dart'
    as _i84;
import 'package:siakadapp/features/krs/domain/usecases/delete_krs.dart' as _i85;
import 'package:siakadapp/features/krs/domain/usecases/delete_student_krs.dart'
    as _i86;
import 'package:siakadapp/features/krs/domain/usecases/get_all_krs.dart'
    as _i87;
import 'package:siakadapp/features/krs/domain/usecases/get_student_krs.dart'
    as _i88;
import 'package:siakadapp/features/krs/presentation/bloc/krs_bloc.dart' as _i90;
import 'package:siakadapp/features/kurikulum/data/datasources/kurikulum_remote_datasource.dart'
    as _i23;
import 'package:siakadapp/features/kurikulum/data/repositories/kurikulum_repository_impl.dart'
    as _i25;
import 'package:siakadapp/features/kurikulum/domain/repositories/kurikulum_repository.dart'
    as _i24;
import 'package:siakadapp/features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart'
    as _i26;
import 'package:siakadapp/features/mahasiswa/data/repositories/mahasiswa_repository_impl.dart'
    as _i28;
import 'package:siakadapp/features/mahasiswa/domain/repositories/mahasiswa_repository.dart'
    as _i27;
import 'package:siakadapp/features/mahasiswa/presentation/bloc/mahasiswa_bloc.dart'
    as _i74;
import 'package:siakadapp/features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart'
    as _i29;
import 'package:siakadapp/features/mata_kuliah/data/repositories/mata_kuliah_repository_impl.dart'
    as _i31;
import 'package:siakadapp/features/mata_kuliah/domain/repositories/mata_kuliah_repository.dart'
    as _i30;
import 'package:siakadapp/features/mata_kuliah/presentation/bloc/mata_kuliah_bloc.dart'
    as _i75;
import 'package:siakadapp/features/nilai/data/datasources/nilai_remote_datasource.dart'
    as _i32;
import 'package:siakadapp/features/nilai/data/repositories/nilai_repository_impl.dart'
    as _i34;
import 'package:siakadapp/features/nilai/domain/repositories/nilai_repository.dart'
    as _i33;
import 'package:siakadapp/features/nilai/presentation/bloc/dosen_nilai_bloc.dart'
    as _i68;
import 'package:siakadapp/features/nilai/presentation/bloc/nilai_bloc.dart'
    as _i76;
import 'package:siakadapp/features/pembayaran/data/datasources/pembayaran_remote_datasource.dart'
    as _i35;
import 'package:siakadapp/features/pembayaran/data/repositories/pembayaran_repository_impl.dart'
    as _i37;
import 'package:siakadapp/features/pembayaran/domain/repositories/pembayaran_repository.dart'
    as _i36;
import 'package:siakadapp/features/program_studi/data/datasources/program_studi_remote_datasource.dart'
    as _i38;
import 'package:siakadapp/features/program_studi/data/repositories/program_studi_repository_impl.dart'
    as _i40;
import 'package:siakadapp/features/program_studi/domain/repositories/program_studi_repository.dart'
    as _i39;
import 'package:siakadapp/features/tagihan/data/datasources/tagihan_remote_datasource.dart'
    as _i41;
import 'package:siakadapp/features/tagihan/data/repositories/tagihan_repository_impl.dart'
    as _i43;
import 'package:siakadapp/features/tagihan/domain/repositories/tagihan_repository.dart'
    as _i42;
import 'package:siakadapp/features/tagihan/presentation/bloc/tagihan_bloc.dart'
    as _i77;
import 'package:siakadapp/features/tahun_akademik/data/datasources/tahun_akademik_remote_datasource.dart'
    as _i44;
import 'package:siakadapp/features/tahun_akademik/data/repositories/tahun_akademik_repository_impl.dart'
    as _i46;
import 'package:siakadapp/features/tahun_akademik/domain/repositories/tahun_akademik_repository.dart'
    as _i45;
import 'package:siakadapp/features/tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart'
    as _i78;
import 'package:siakadapp/features/tugas/data/datasources/tugas_remote_datasource.dart'
    as _i47;
import 'package:siakadapp/features/tugas/data/repositories/tugas_repository_impl.dart'
    as _i49;
import 'package:siakadapp/features/tugas/domain/repositories/tugas_repository.dart'
    as _i48;
import 'package:siakadapp/features/upload/data/datasources/upload_remote_datasource.dart'
    as _i51;
import 'package:siakadapp/features/upload/data/repositories/upload_repository_impl.dart'
    as _i52;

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
    gh.lazySingleton<_i3.AuthLocalDataSource>(
        () => _i3.AuthLocalDataSource(gh<_i4.SharedPreferences>()));
    gh.lazySingleton<_i5.DioClient>(
        () => registerModule.dioClient(gh<_i3.AuthLocalDataSource>()));
    gh.factory<_i6.Dio>(
      () => registerModule.dio(gh<_i5.DioClient>()),
      instanceName: 'dio',
    );
    gh.lazySingleton<_i7.DosenRemoteDataSource>(
        () => _i7.DosenRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.factory<_i8.DosenRemoteDataSource>(
        () => _i8.DosenRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i9.DosenRepository>(
        () => _i10.DosenRepositoryImpl(gh<_i8.DosenRemoteDataSource>()));
    gh.lazySingleton<_i11.DosenRepository>(() => _i12.DosenRepositoryImpl(
        remoteDataSource: gh<_i7.DosenRemoteDataSource>()));
    gh.lazySingleton<_i13.FakultasRemoteDataSource>(
        () => _i13.FakultasRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i14.FakultasRepository>(() => _i15.FakultasRepositoryImpl(
        remoteDataSource: gh<_i13.FakultasRemoteDataSource>()));
    gh.lazySingleton<_i16.JadwalRemoteDataSource>(
        () => _i16.JadwalRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i17.JadwalRepository>(
        () => _i18.JadwalRepositoryImpl(gh<_i16.JadwalRemoteDataSource>()));
    gh.lazySingleton<_i19.KelasRemoteDataSource>(
        () => _i19.KelasRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i20.KelasRepository>(
        () => _i21.KelasRepositoryImpl(gh<_i19.KelasRemoteDataSource>()));
    gh.lazySingleton<_i22.KrsRemoteDataSource>(
        () => _i22.KrsRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i23.KurikulumRemoteDataSource>(
        () => _i23.KurikulumRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i24.KurikulumRepository>(() =>
        _i25.KurikulumRepositoryImpl(
            remoteDataSource: gh<_i23.KurikulumRemoteDataSource>()));
    gh.lazySingleton<_i26.MahasiswaRemoteDataSource>(
        () => _i26.MahasiswaRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i27.MahasiswaRepository>(() =>
        _i28.MahasiswaRepositoryImpl(
            remoteDataSource: gh<_i26.MahasiswaRemoteDataSource>()));
    gh.lazySingleton<_i29.MataKuliahRemoteDataSource>(() =>
        _i29.MataKuliahRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i30.MataKuliahRepository>(() =>
        _i31.MataKuliahRepositoryImpl(
            remoteDataSource: gh<_i29.MataKuliahRemoteDataSource>()));
    gh.lazySingleton<_i32.NilaiRemoteDataSource>(
        () => _i32.NilaiRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i33.NilaiRepository>(
        () => _i34.NilaiRepositoryImpl(gh<_i32.NilaiRemoteDataSource>()));
    gh.lazySingleton<_i35.PembayaranRemoteDataSource>(() =>
        _i35.PembayaranRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i36.PembayaranRepository>(() =>
        _i37.PembayaranRepositoryImpl(gh<_i35.PembayaranRemoteDataSource>()));
    gh.lazySingleton<_i38.ProgramStudiRemoteDataSource>(() =>
        _i38.ProgramStudiRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i39.ProgramStudiRepository>(() =>
        _i40.ProgramStudiRepositoryImpl(
            remoteDataSource: gh<_i38.ProgramStudiRemoteDataSource>()));
    gh.lazySingleton<_i41.TagihanRemoteDataSource>(
        () => _i41.TagihanRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i42.TagihanRepository>(
        () => _i43.TagihanRepositoryImpl(gh<_i41.TagihanRemoteDataSource>()));
    gh.lazySingleton<_i44.TahunAkademikRemoteDataSource>(() =>
        _i44.TahunAkademikRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i45.TahunAkademikRepository>(() =>
        _i46.TahunAkademikRepositoryImpl(
            remoteDataSource: gh<_i44.TahunAkademikRemoteDataSource>()));
    gh.lazySingleton<_i47.TugasRemoteDataSource>(
        () => _i47.TugasRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i48.TugasRepository>(
        () => _i49.TugasRepositoryImpl(gh<_i47.TugasRemoteDataSource>()));
    gh.lazySingleton<_i50.UpdateKelas>(
        () => _i50.UpdateKelas(gh<_i20.KelasRepository>()));
    gh.lazySingleton<_i51.UploadRemoteDataSource>(
        () => _i51.UploadRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i52.UploadRepository>(
        () => _i52.UploadRepositoryImpl(gh<_i51.UploadRemoteDataSource>()));
    gh.lazySingleton<_i53.AbsensiRemoteDataSource>(
        () => _i53.AbsensiRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i54.AbsensiRepository>(() => _i55.AbsensiRepositoryImpl(
          gh<_i53.AbsensiRemoteDataSource>(),
          gh<_i6.Dio>(instanceName: 'dio'),
        ));
    gh.lazySingleton<_i56.AdminAbsensiRemoteDataSource>(() =>
        _i56.AdminAbsensiRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i57.AuthRemoteDataSource>(
        () => _i57.AuthRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i58.AuthRepository>(() => _i59.AuthRepositoryImpl(
          remoteDataSource: gh<_i57.AuthRemoteDataSource>(),
          localDataSource: gh<_i3.AuthLocalDataSource>(),
        ));
    gh.lazySingleton<_i60.BeritaRemoteDataSource>(
        () => _i60.BeritaRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i61.BeritaRepository>(
        () => _i62.BeritaRepositoryImpl(gh<_i60.BeritaRemoteDataSource>()));
    gh.lazySingleton<_i63.CreateBerita>(
        () => _i63.CreateBerita(gh<_i61.BeritaRepository>()));
    gh.lazySingleton<_i64.CreateKelas>(
        () => _i64.CreateKelas(gh<_i20.KelasRepository>()));
    gh.lazySingleton<_i65.DeleteKelas>(
        () => _i65.DeleteKelas(gh<_i20.KelasRepository>()));
    gh.factory<_i66.DosenBloc>(() => _i66.DosenBloc(
          repository: gh<_i11.DosenRepository>(),
          prodiRepository: gh<_i39.ProgramStudiRepository>(),
        ));
    gh.factory<_i67.DosenMahasiswaBloc>(
        () => _i67.DosenMahasiswaBloc(gh<_i8.DosenRemoteDataSource>()));
    gh.factory<_i68.DosenNilaiBloc>(
        () => _i68.DosenNilaiBloc(gh<_i33.NilaiRepository>()));
    gh.factory<_i69.DosenPortalBloc>(
        () => _i69.DosenPortalBloc(gh<_i9.DosenRepository>()));
    gh.lazySingleton<_i70.GetKelas>(
        () => _i70.GetKelas(gh<_i20.KelasRepository>()));
    gh.factory<_i71.KelasBloc>(() => _i71.KelasBloc(
          getKelas: gh<_i70.GetKelas>(),
          createKelas: gh<_i64.CreateKelas>(),
          updateKelas: gh<_i50.UpdateKelas>(),
          deleteKelas: gh<_i65.DeleteKelas>(),
          mataKuliahRepository: gh<_i30.MataKuliahRepository>(),
          dosenRepository: gh<_i11.DosenRepository>(),
        ));
    gh.lazySingleton<_i72.KrsRepository>(() => _i73.KrsRepositoryImpl(
          gh<_i22.KrsRemoteDataSource>(),
          gh<_i26.MahasiswaRemoteDataSource>(),
          gh<_i19.KelasRemoteDataSource>(),
          gh<_i29.MataKuliahRemoteDataSource>(),
        ));
    gh.factory<_i74.MahasiswaBloc>(() => _i74.MahasiswaBloc(
          repository: gh<_i27.MahasiswaRepository>(),
          prodiRepository: gh<_i39.ProgramStudiRepository>(),
          dosenRepository: gh<_i11.DosenRepository>(),
          uploadRepository: gh<_i52.UploadRepository>(),
        ));
    gh.factory<_i75.MataKuliahBloc>(() => _i75.MataKuliahBloc(
          repository: gh<_i30.MataKuliahRepository>(),
          kurikulumRepository: gh<_i24.KurikulumRepository>(),
        ));
    gh.factory<_i76.NilaiBloc>(() => _i76.NilaiBloc(
          gh<_i33.NilaiRepository>(),
          gh<_i27.MahasiswaRepository>(),
          gh<_i72.KrsRepository>(),
        ));
    gh.factory<_i77.TagihanBloc>(
        () => _i77.TagihanBloc(gh<_i42.TagihanRepository>()));
    gh.factory<_i78.TahunAkademikBloc>(() =>
        _i78.TahunAkademikBloc(repository: gh<_i45.TahunAkademikRepository>()));
    gh.lazySingleton<_i79.UpdateBerita>(
        () => _i79.UpdateBerita(gh<_i61.BeritaRepository>()));
    gh.factory<_i80.AbsensiBloc>(
        () => _i80.AbsensiBloc(gh<_i54.AbsensiRepository>()));
    gh.lazySingleton<_i81.ApproveKrs>(
        () => _i81.ApproveKrs(gh<_i72.KrsRepository>()));
    gh.factory<_i82.BeritaBloc>(() => _i82.BeritaBloc(
          repository: gh<_i61.BeritaRepository>(),
          createBerita: gh<_i63.CreateBerita>(),
          updateBerita: gh<_i79.UpdateBerita>(),
        ));
    gh.lazySingleton<_i83.CreateKrs>(
        () => _i83.CreateKrs(gh<_i72.KrsRepository>()));
    gh.lazySingleton<_i84.CreateStudentKrs>(
        () => _i84.CreateStudentKrs(gh<_i72.KrsRepository>()));
    gh.lazySingleton<_i85.DeleteKrs>(
        () => _i85.DeleteKrs(gh<_i72.KrsRepository>()));
    gh.lazySingleton<_i86.DeleteStudentKrs>(
        () => _i86.DeleteStudentKrs(gh<_i72.KrsRepository>()));
    gh.lazySingleton<_i87.GetAllKrs>(
        () => _i87.GetAllKrs(gh<_i72.KrsRepository>()));
    gh.lazySingleton<_i88.GetStudentKrs>(
        () => _i88.GetStudentKrs(gh<_i72.KrsRepository>()));
    gh.factory<_i89.JadwalBloc>(() => _i89.JadwalBloc(
          gh<_i17.JadwalRepository>(),
          gh<_i72.KrsRepository>(),
          gh<_i3.AuthLocalDataSource>(),
        ));
    gh.factory<_i90.KrsBloc>(() => _i90.KrsBloc(
          getAllKrs: gh<_i87.GetAllKrs>(),
          createKrs: gh<_i83.CreateKrs>(),
          approveKrs: gh<_i81.ApproveKrs>(),
          deleteKrs: gh<_i85.DeleteKrs>(),
          getStudentKrs: gh<_i88.GetStudentKrs>(),
          createStudentKrs: gh<_i84.CreateStudentKrs>(),
          deleteStudentKrs: gh<_i86.DeleteStudentKrs>(),
          mahasiswaRepository: gh<_i27.MahasiswaRepository>(),
          kelasRepository: gh<_i20.KelasRepository>(),
          tahunAkademikRepository: gh<_i45.TahunAkademikRepository>(),
          mataKuliahRepository: gh<_i30.MataKuliahRepository>(),
          dosenRepository: gh<_i11.DosenRepository>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i91.RegisterModule {}
