// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i7;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:shared_preferences/shared_preferences.dart' as _i4;
import 'package:siakadapp/core/di/register_module.dart' as _i100;
import 'package:siakadapp/core/network/dio_client.dart' as _i5;
import 'package:siakadapp/features/absensi/data/datasources/absensi_remote_datasource.dart'
    as _i52;
import 'package:siakadapp/features/absensi/data/datasources/admin_absensi_remote_datasource.dart'
    as _i55;
import 'package:siakadapp/features/absensi/data/datasources/meeting_service.dart'
    as _i6;
import 'package:siakadapp/features/absensi/data/repositories/absensi_repository_impl.dart'
    as _i54;
import 'package:siakadapp/features/absensi/domain/repositories/absensi_repository.dart'
    as _i53;
import 'package:siakadapp/features/absensi/presentation/bloc/absensi_bloc.dart'
    as _i86;
import 'package:siakadapp/features/admin_portal/data/datasources/admin_remote_datasource.dart'
    as _i56;
import 'package:siakadapp/features/admin_portal/data/repositories/admin_repository_impl.dart'
    as _i58;
import 'package:siakadapp/features/admin_portal/domain/repositories/admin_repository.dart'
    as _i57;
import 'package:siakadapp/features/admin_portal/presentation/bloc/admin_bloc.dart'
    as _i87;
import 'package:siakadapp/features/auth/data/datasources/auth_local_datasource.dart'
    as _i3;
import 'package:siakadapp/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i59;
import 'package:siakadapp/features/auth/data/repositories/auth_repository_impl.dart'
    as _i61;
import 'package:siakadapp/features/auth/domain/repositories/auth_repository.dart'
    as _i60;
import 'package:siakadapp/features/berita/data/datasources/berita_remote_datasource.dart'
    as _i62;
import 'package:siakadapp/features/berita/data/repositories/berita_repository_impl.dart'
    as _i64;
import 'package:siakadapp/features/berita/domain/repositories/berita_repository.dart'
    as _i63;
import 'package:siakadapp/features/berita/domain/usecases/create_berita.dart'
    as _i65;
import 'package:siakadapp/features/berita/domain/usecases/update_berita.dart'
    as _i85;
import 'package:siakadapp/features/berita/presentation/bloc/berita_bloc.dart'
    as _i89;
import 'package:siakadapp/features/dosen/data/datasources/dosen_remote_datasource.dart'
    as _i9;
import 'package:siakadapp/features/dosen/data/repositories/dosen_repository_impl.dart'
    as _i11;
import 'package:siakadapp/features/dosen/domain/repositories/dosen_repository.dart'
    as _i10;
import 'package:siakadapp/features/dosen/presentation/bloc/dosen_bloc.dart'
    as _i68;
import 'package:siakadapp/features/dosen_portal/data/datasources/dosen_remote_datasource.dart'
    as _i8;
import 'package:siakadapp/features/dosen_portal/data/repositories/dosen_repository_impl.dart'
    as _i13;
import 'package:siakadapp/features/dosen_portal/domain/repositories/dosen_repository.dart'
    as _i12;
import 'package:siakadapp/features/dosen_portal/presentation/bloc/dosen_bloc.dart'
    as _i71;
import 'package:siakadapp/features/dosen_portal/presentation/bloc/dosen_mahasiswa_bloc.dart'
    as _i69;
import 'package:siakadapp/features/fakultas/data/datasources/fakultas_remote_datasource.dart'
    as _i14;
import 'package:siakadapp/features/fakultas/data/repositories/fakultas_repository_impl.dart'
    as _i16;
import 'package:siakadapp/features/fakultas/domain/repositories/fakultas_repository.dart'
    as _i15;
import 'package:siakadapp/features/jadwal/data/datasources/jadwal_remote_datasource.dart'
    as _i17;
import 'package:siakadapp/features/jadwal/data/repositories/jadwal_repository_impl.dart'
    as _i19;
import 'package:siakadapp/features/jadwal/domain/repositories/jadwal_repository.dart'
    as _i18;
import 'package:siakadapp/features/jadwal/presentation/bloc/jadwal_bloc.dart'
    as _i96;
import 'package:siakadapp/features/kelas/data/datasources/kelas_remote_datasource.dart'
    as _i20;
import 'package:siakadapp/features/kelas/data/repositories/kelas_repository_impl.dart'
    as _i22;
import 'package:siakadapp/features/kelas/domain/repositories/kelas_repository.dart'
    as _i21;
import 'package:siakadapp/features/kelas/domain/usecases/create_kelas.dart'
    as _i66;
import 'package:siakadapp/features/kelas/domain/usecases/delete_kelas.dart'
    as _i67;
import 'package:siakadapp/features/kelas/domain/usecases/get_kelas.dart'
    as _i72;
import 'package:siakadapp/features/kelas/domain/usecases/update_kelas.dart'
    as _i49;
import 'package:siakadapp/features/kelas/presentation/bloc/kelas_bloc.dart'
    as _i73;
import 'package:siakadapp/features/krs/data/datasources/krs_remote_datasource.dart'
    as _i23;
import 'package:siakadapp/features/krs/data/repositories/krs_repository_impl.dart'
    as _i75;
import 'package:siakadapp/features/krs/domain/repositories/krs_repository.dart'
    as _i74;
import 'package:siakadapp/features/krs/domain/usecases/approve_krs.dart'
    as _i88;
import 'package:siakadapp/features/krs/domain/usecases/create_krs.dart' as _i90;
import 'package:siakadapp/features/krs/domain/usecases/create_student_krs.dart'
    as _i91;
import 'package:siakadapp/features/krs/domain/usecases/delete_krs.dart' as _i92;
import 'package:siakadapp/features/krs/domain/usecases/delete_student_krs.dart'
    as _i93;
import 'package:siakadapp/features/krs/domain/usecases/get_all_krs.dart'
    as _i94;
import 'package:siakadapp/features/krs/domain/usecases/get_student_krs.dart'
    as _i95;
import 'package:siakadapp/features/krs/presentation/bloc/krs_bloc.dart' as _i97;
import 'package:siakadapp/features/kurikulum/data/datasources/kurikulum_remote_datasource.dart'
    as _i24;
import 'package:siakadapp/features/kurikulum/data/repositories/kurikulum_repository_impl.dart'
    as _i26;
import 'package:siakadapp/features/kurikulum/domain/repositories/kurikulum_repository.dart'
    as _i25;
import 'package:siakadapp/features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart'
    as _i27;
import 'package:siakadapp/features/mahasiswa/data/repositories/mahasiswa_repository_impl.dart'
    as _i29;
import 'package:siakadapp/features/mahasiswa/domain/repositories/mahasiswa_repository.dart'
    as _i28;
import 'package:siakadapp/features/mahasiswa/presentation/bloc/mahasiswa_bloc.dart'
    as _i76;
import 'package:siakadapp/features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart'
    as _i30;
import 'package:siakadapp/features/mata_kuliah/data/repositories/mata_kuliah_repository_impl.dart'
    as _i32;
import 'package:siakadapp/features/mata_kuliah/domain/repositories/mata_kuliah_repository.dart'
    as _i31;
import 'package:siakadapp/features/mata_kuliah/presentation/bloc/mata_kuliah_bloc.dart'
    as _i77;
import 'package:siakadapp/features/nilai/data/datasources/nilai_remote_datasource.dart'
    as _i33;
import 'package:siakadapp/features/nilai/data/repositories/nilai_repository_impl.dart'
    as _i35;
import 'package:siakadapp/features/nilai/domain/repositories/nilai_repository.dart'
    as _i34;
import 'package:siakadapp/features/nilai/presentation/bloc/dosen_nilai_bloc.dart'
    as _i70;
import 'package:siakadapp/features/nilai/presentation/bloc/nilai_bloc.dart'
    as _i78;
import 'package:siakadapp/features/notifikasi/data/repositories/notifikasi_repository_impl.dart'
    as _i80;
import 'package:siakadapp/features/notifikasi/domain/repositories/notifikasi_repository.dart'
    as _i79;
import 'package:siakadapp/features/notifikasi/presentation/bloc/notifikasi_bloc.dart'
    as _i98;
import 'package:siakadapp/features/pembayaran/data/datasources/pembayaran_remote_datasource.dart'
    as _i36;
import 'package:siakadapp/features/pembayaran/data/repositories/pembayaran_repository_impl.dart'
    as _i38;
import 'package:siakadapp/features/pembayaran/domain/repositories/pembayaran_repository.dart'
    as _i37;
import 'package:siakadapp/features/program_studi/data/datasources/program_studi_remote_datasource.dart'
    as _i39;
import 'package:siakadapp/features/program_studi/data/repositories/program_studi_repository_impl.dart'
    as _i41;
import 'package:siakadapp/features/program_studi/domain/repositories/program_studi_repository.dart'
    as _i40;
import 'package:siakadapp/features/tagihan/data/datasources/tagihan_remote_datasource.dart'
    as _i42;
import 'package:siakadapp/features/tagihan/data/repositories/tagihan_repository_impl.dart'
    as _i44;
import 'package:siakadapp/features/tagihan/domain/repositories/tagihan_repository.dart'
    as _i43;
import 'package:siakadapp/features/tagihan/presentation/bloc/tagihan_bloc.dart'
    as _i81;
import 'package:siakadapp/features/tahun_akademik/data/datasources/tahun_akademik_remote_datasource.dart'
    as _i45;
import 'package:siakadapp/features/tahun_akademik/data/repositories/tahun_akademik_repository_impl.dart'
    as _i47;
import 'package:siakadapp/features/tahun_akademik/domain/repositories/tahun_akademik_repository.dart'
    as _i46;
import 'package:siakadapp/features/tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart'
    as _i82;
import 'package:siakadapp/features/tugas/data/datasources/tugas_remote_datasource.dart'
    as _i48;
import 'package:siakadapp/features/tugas/data/repositories/tugas_repository_impl.dart'
    as _i84;
import 'package:siakadapp/features/tugas/domain/repositories/tugas_repository.dart'
    as _i83;
import 'package:siakadapp/features/tugas/presentation/bloc/tugas_bloc.dart'
    as _i99;
import 'package:siakadapp/features/upload/data/datasources/upload_remote_datasource.dart'
    as _i50;
import 'package:siakadapp/features/upload/data/repositories/upload_repository_impl.dart'
    as _i51;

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
    gh.lazySingleton<_i6.MeetingService>(() => _i6.MeetingService());
    gh.factory<_i7.Dio>(
      () => registerModule.dio(gh<_i5.DioClient>()),
      instanceName: 'dio',
    );
    gh.factory<_i8.DosenRemoteDataSource>(
        () => _i8.DosenRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i9.DosenRemoteDataSource>(
        () => _i9.DosenRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
<<<<<<< HEAD
    gh.lazySingleton<_i10.DosenRepository>(
        () => _i11.DosenRepositoryImpl(gh<_i8.DosenRemoteDataSource>()));
    gh.lazySingleton<_i12.DosenRepository>(() => _i13.DosenRepositoryImpl(
        remoteDataSource: gh<_i9.DosenRemoteDataSource>()));
=======
    gh.lazySingleton<_i10.DosenRepository>(() => _i11.DosenRepositoryImpl(
        remoteDataSource: gh<_i9.DosenRemoteDataSource>()));
    gh.lazySingleton<_i12.DosenRepository>(
        () => _i13.DosenRepositoryImpl(gh<_i8.DosenRemoteDataSource>()));
>>>>>>> bdfbaa665896a02094ff3c889e1ca1812dda30d1
    gh.lazySingleton<_i14.FakultasRemoteDataSource>(
        () => _i14.FakultasRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i15.FakultasRepository>(() => _i16.FakultasRepositoryImpl(
        remoteDataSource: gh<_i14.FakultasRemoteDataSource>()));
    gh.lazySingleton<_i17.JadwalRemoteDataSource>(
        () => _i17.JadwalRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i18.JadwalRepository>(
        () => _i19.JadwalRepositoryImpl(gh<_i17.JadwalRemoteDataSource>()));
    gh.lazySingleton<_i20.KelasRemoteDataSource>(
        () => _i20.KelasRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i21.KelasRepository>(
        () => _i22.KelasRepositoryImpl(gh<_i20.KelasRemoteDataSource>()));
    gh.lazySingleton<_i23.KrsRemoteDataSource>(
        () => _i23.KrsRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i24.KurikulumRemoteDataSource>(
        () => _i24.KurikulumRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i25.KurikulumRepository>(() =>
        _i26.KurikulumRepositoryImpl(
            remoteDataSource: gh<_i24.KurikulumRemoteDataSource>()));
    gh.lazySingleton<_i27.MahasiswaRemoteDataSource>(
        () => _i27.MahasiswaRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i28.MahasiswaRepository>(() =>
        _i29.MahasiswaRepositoryImpl(
            remoteDataSource: gh<_i27.MahasiswaRemoteDataSource>()));
    gh.lazySingleton<_i30.MataKuliahRemoteDataSource>(() =>
        _i30.MataKuliahRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i31.MataKuliahRepository>(() =>
        _i32.MataKuliahRepositoryImpl(
            remoteDataSource: gh<_i30.MataKuliahRemoteDataSource>()));
    gh.lazySingleton<_i33.NilaiRemoteDataSource>(
        () => _i33.NilaiRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i34.NilaiRepository>(
        () => _i35.NilaiRepositoryImpl(gh<_i33.NilaiRemoteDataSource>()));
    gh.lazySingleton<_i36.PembayaranRemoteDataSource>(() =>
        _i36.PembayaranRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i37.PembayaranRepository>(() =>
        _i38.PembayaranRepositoryImpl(gh<_i36.PembayaranRemoteDataSource>()));
    gh.lazySingleton<_i39.ProgramStudiRemoteDataSource>(() =>
        _i39.ProgramStudiRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i40.ProgramStudiRepository>(() =>
        _i41.ProgramStudiRepositoryImpl(
            remoteDataSource: gh<_i39.ProgramStudiRemoteDataSource>()));
    gh.lazySingleton<_i42.TagihanRemoteDataSource>(
        () => _i42.TagihanRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i43.TagihanRepository>(
        () => _i44.TagihanRepositoryImpl(gh<_i42.TagihanRemoteDataSource>()));
    gh.lazySingleton<_i45.TahunAkademikRemoteDataSource>(() =>
        _i45.TahunAkademikRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i46.TahunAkademikRepository>(() =>
        _i47.TahunAkademikRepositoryImpl(
            remoteDataSource: gh<_i45.TahunAkademikRemoteDataSource>()));
    gh.lazySingleton<_i48.TugasRemoteDataSource>(
        () => _i48.TugasRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i49.UpdateKelas>(
        () => _i49.UpdateKelas(gh<_i21.KelasRepository>()));
    gh.lazySingleton<_i50.UploadRemoteDataSource>(
        () => _i50.UploadRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i51.UploadRepository>(
        () => _i51.UploadRepositoryImpl(gh<_i50.UploadRemoteDataSource>()));
    gh.lazySingleton<_i52.AbsensiRemoteDataSource>(
        () => _i52.AbsensiRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i53.AbsensiRepository>(() => _i54.AbsensiRepositoryImpl(
          gh<_i52.AbsensiRemoteDataSource>(),
          gh<_i7.Dio>(instanceName: 'dio'),
        ));
    gh.lazySingleton<_i55.AdminAbsensiRemoteDataSource>(() =>
        _i55.AdminAbsensiRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.factory<_i56.AdminRemoteDataSource>(
        () => _i56.AdminRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i57.AdminRepository>(
        () => _i58.AdminRepositoryImpl(gh<_i56.AdminRemoteDataSource>()));
    gh.lazySingleton<_i59.AuthRemoteDataSource>(
        () => _i59.AuthRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i60.AuthRepository>(() => _i61.AuthRepositoryImpl(
          remoteDataSource: gh<_i59.AuthRemoteDataSource>(),
          localDataSource: gh<_i3.AuthLocalDataSource>(),
        ));
    gh.lazySingleton<_i62.BeritaRemoteDataSource>(
        () => _i62.BeritaRemoteDataSource(gh<_i7.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i63.BeritaRepository>(() => _i64.BeritaRepositoryImpl(
          gh<_i62.BeritaRemoteDataSource>(),
          gh<_i4.SharedPreferences>(),
        ));
    gh.lazySingleton<_i65.CreateBerita>(
        () => _i65.CreateBerita(gh<_i63.BeritaRepository>()));
    gh.lazySingleton<_i66.CreateKelas>(
        () => _i66.CreateKelas(gh<_i21.KelasRepository>()));
    gh.lazySingleton<_i67.DeleteKelas>(
        () => _i67.DeleteKelas(gh<_i21.KelasRepository>()));
    gh.factory<_i68.DosenBloc>(() => _i68.DosenBloc(
          repository: gh<_i10.DosenRepository>(),
          prodiRepository: gh<_i40.ProgramStudiRepository>(),
        ));
    gh.factory<_i69.DosenMahasiswaBloc>(
        () => _i69.DosenMahasiswaBloc(gh<_i8.DosenRemoteDataSource>()));
    gh.factory<_i70.DosenNilaiBloc>(
        () => _i70.DosenNilaiBloc(gh<_i34.NilaiRepository>()));
    gh.factory<_i71.DosenPortalBloc>(() => _i71.DosenPortalBloc(
          gh<_i12.DosenRepository>(),
          gh<_i53.AbsensiRepository>(),
        ));
    gh.lazySingleton<_i72.GetKelas>(
        () => _i72.GetKelas(gh<_i21.KelasRepository>()));
    gh.factory<_i73.KelasBloc>(() => _i73.KelasBloc(
          getKelas: gh<_i72.GetKelas>(),
          createKelas: gh<_i66.CreateKelas>(),
          updateKelas: gh<_i49.UpdateKelas>(),
          deleteKelas: gh<_i67.DeleteKelas>(),
          mataKuliahRepository: gh<_i31.MataKuliahRepository>(),
<<<<<<< HEAD
          dosenRepository: gh<_i12.DosenRepository>(),
          jadwalRepository: gh<_i18.JadwalRepository>(),
=======
          dosenRepository: gh<_i10.DosenRepository>(),
>>>>>>> bdfbaa665896a02094ff3c889e1ca1812dda30d1
        ));
    gh.lazySingleton<_i74.KrsRepository>(() => _i75.KrsRepositoryImpl(
          gh<_i23.KrsRemoteDataSource>(),
          gh<_i27.MahasiswaRemoteDataSource>(),
          gh<_i20.KelasRemoteDataSource>(),
          gh<_i30.MataKuliahRemoteDataSource>(),
        ));
    gh.factory<_i76.MahasiswaBloc>(() => _i76.MahasiswaBloc(
          repository: gh<_i28.MahasiswaRepository>(),
          prodiRepository: gh<_i40.ProgramStudiRepository>(),
          dosenRepository: gh<_i10.DosenRepository>(),
          uploadRepository: gh<_i51.UploadRepository>(),
        ));
    gh.factory<_i77.MataKuliahBloc>(() => _i77.MataKuliahBloc(
          repository: gh<_i31.MataKuliahRepository>(),
          kurikulumRepository: gh<_i25.KurikulumRepository>(),
        ));
    gh.factory<_i78.NilaiBloc>(() => _i78.NilaiBloc(
          gh<_i34.NilaiRepository>(),
          gh<_i28.MahasiswaRepository>(),
          gh<_i74.KrsRepository>(),
        ));
    gh.lazySingleton<_i79.NotifikasiRepository>(
        () => _i80.NotifikasiRepositoryImpl(
              sharedPreferences: gh<_i4.SharedPreferences>(),
              beritaRepository: gh<_i63.BeritaRepository>(),
            ));
    gh.factory<_i81.TagihanBloc>(
        () => _i81.TagihanBloc(gh<_i43.TagihanRepository>()));
    gh.factory<_i82.TahunAkademikBloc>(() =>
        _i82.TahunAkademikBloc(repository: gh<_i46.TahunAkademikRepository>()));
    gh.lazySingleton<_i83.TugasRepository>(() => _i84.TugasRepositoryImpl(
          gh<_i48.TugasRemoteDataSource>(),
          gh<_i28.MahasiswaRepository>(),
          gh<_i74.KrsRepository>(),
        ));
    gh.lazySingleton<_i85.UpdateBerita>(
        () => _i85.UpdateBerita(gh<_i63.BeritaRepository>()));
    gh.factory<_i86.AbsensiBloc>(
        () => _i86.AbsensiBloc(gh<_i53.AbsensiRepository>()));
    gh.factory<_i87.AdminPortalBloc>(
        () => _i87.AdminPortalBloc(gh<_i57.AdminRepository>()));
    gh.lazySingleton<_i88.ApproveKrs>(
        () => _i88.ApproveKrs(gh<_i74.KrsRepository>()));
    gh.factory<_i89.BeritaBloc>(() => _i89.BeritaBloc(
          repository: gh<_i63.BeritaRepository>(),
          createBerita: gh<_i65.CreateBerita>(),
          updateBerita: gh<_i85.UpdateBerita>(),
        ));
    gh.lazySingleton<_i90.CreateKrs>(
        () => _i90.CreateKrs(gh<_i74.KrsRepository>()));
    gh.lazySingleton<_i91.CreateStudentKrs>(
        () => _i91.CreateStudentKrs(gh<_i74.KrsRepository>()));
    gh.lazySingleton<_i92.DeleteKrs>(
        () => _i92.DeleteKrs(gh<_i74.KrsRepository>()));
    gh.lazySingleton<_i93.DeleteStudentKrs>(
        () => _i93.DeleteStudentKrs(gh<_i74.KrsRepository>()));
    gh.lazySingleton<_i94.GetAllKrs>(
        () => _i94.GetAllKrs(gh<_i74.KrsRepository>()));
    gh.lazySingleton<_i95.GetStudentKrs>(
        () => _i95.GetStudentKrs(gh<_i74.KrsRepository>()));
    gh.factory<_i96.JadwalBloc>(() => _i96.JadwalBloc(
          gh<_i18.JadwalRepository>(),
          gh<_i74.KrsRepository>(),
          gh<_i3.AuthLocalDataSource>(),
        ));
    gh.factory<_i97.KrsBloc>(() => _i97.KrsBloc(
          getAllKrs: gh<_i94.GetAllKrs>(),
          createKrs: gh<_i90.CreateKrs>(),
          approveKrs: gh<_i88.ApproveKrs>(),
          deleteKrs: gh<_i92.DeleteKrs>(),
          getStudentKrs: gh<_i95.GetStudentKrs>(),
          createStudentKrs: gh<_i91.CreateStudentKrs>(),
          deleteStudentKrs: gh<_i93.DeleteStudentKrs>(),
          mahasiswaRepository: gh<_i28.MahasiswaRepository>(),
          kelasRepository: gh<_i21.KelasRepository>(),
          tahunAkademikRepository: gh<_i46.TahunAkademikRepository>(),
          mataKuliahRepository: gh<_i31.MataKuliahRepository>(),
          dosenRepository: gh<_i10.DosenRepository>(),
        ));
    gh.factory<_i98.NotifikasiBloc>(
        () => _i98.NotifikasiBloc(repository: gh<_i79.NotifikasiRepository>()));
    gh.factory<_i99.TugasBloc>(
        () => _i99.TugasBloc(gh<_i83.TugasRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i100.RegisterModule {}
