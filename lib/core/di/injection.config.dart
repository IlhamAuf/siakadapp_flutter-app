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
import 'package:siakadapp/core/di/register_module.dart' as _i105;
import 'package:siakadapp/core/network/dio_client.dart' as _i7;
import 'package:siakadapp/features/absensi/data/datasources/absensi_remote_datasource.dart'
    as _i56;
import 'package:siakadapp/features/absensi/data/datasources/admin_absensi_remote_datasource.dart'
    as _i59;
import 'package:siakadapp/features/absensi/data/datasources/meeting_service.dart'
    as _i8;
import 'package:siakadapp/features/absensi/data/repositories/absensi_repository_impl.dart'
    as _i58;
import 'package:siakadapp/features/absensi/domain/repositories/absensi_repository.dart'
    as _i57;
import 'package:siakadapp/features/absensi/presentation/bloc/absensi_bloc.dart'
    as _i91;
import 'package:siakadapp/features/admin_portal/data/datasources/admin_remote_datasource.dart'
    as _i60;
import 'package:siakadapp/features/admin_portal/data/repositories/admin_repository_impl.dart'
    as _i62;
import 'package:siakadapp/features/admin_portal/domain/repositories/admin_repository.dart'
    as _i61;
import 'package:siakadapp/features/admin_portal/presentation/bloc/admin_bloc.dart'
    as _i92;
import 'package:siakadapp/features/auth/data/datasources/auth_local_datasource.dart'
    as _i3;
import 'package:siakadapp/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i63;
import 'package:siakadapp/features/auth/data/repositories/auth_repository_impl.dart'
    as _i65;
import 'package:siakadapp/features/auth/domain/repositories/auth_repository.dart'
    as _i64;
import 'package:siakadapp/features/berita/data/datasources/berita_remote_datasource.dart'
    as _i66;
import 'package:siakadapp/features/berita/data/repositories/berita_repository_impl.dart'
    as _i68;
import 'package:siakadapp/features/berita/domain/repositories/berita_repository.dart'
    as _i67;
import 'package:siakadapp/features/berita/domain/usecases/create_berita.dart'
    as _i70;
import 'package:siakadapp/features/berita/domain/usecases/update_berita.dart'
    as _i90;
import 'package:siakadapp/features/berita/presentation/bloc/berita_bloc.dart'
    as _i94;
import 'package:siakadapp/features/chat/data/datasources/chat_remote_datasource.dart'
    as _i9;
import 'package:siakadapp/features/chat/data/datasources/chat_service.dart'
    as _i5;
import 'package:siakadapp/features/chat/data/repositories/chat_repository_impl.dart'
    as _i11;
import 'package:siakadapp/features/chat/domain/repositories/chat_repository.dart'
    as _i10;
import 'package:siakadapp/features/chat/presentation/bloc/chat_bloc.dart'
    as _i69;
import 'package:siakadapp/features/dosen/data/datasources/dosen_remote_datasource.dart'
    as _i12;
import 'package:siakadapp/features/dosen/data/repositories/dosen_repository_impl.dart'
    as _i17;
import 'package:siakadapp/features/dosen/domain/repositories/dosen_repository.dart'
    as _i16;
import 'package:siakadapp/features/dosen/presentation/bloc/dosen_bloc.dart'
    as _i73;
import 'package:siakadapp/features/dosen_portal/data/datasources/dosen_remote_datasource.dart'
    as _i13;
import 'package:siakadapp/features/dosen_portal/data/repositories/dosen_repository_impl.dart'
    as _i15;
import 'package:siakadapp/features/dosen_portal/domain/repositories/dosen_repository.dart'
    as _i14;
import 'package:siakadapp/features/dosen_portal/presentation/bloc/dosen_bloc.dart'
    as _i76;
import 'package:siakadapp/features/dosen_portal/presentation/bloc/dosen_mahasiswa_bloc.dart'
    as _i74;
import 'package:siakadapp/features/fakultas/data/datasources/fakultas_remote_datasource.dart'
    as _i18;
import 'package:siakadapp/features/fakultas/data/repositories/fakultas_repository_impl.dart'
    as _i20;
import 'package:siakadapp/features/fakultas/domain/repositories/fakultas_repository.dart'
    as _i19;
import 'package:siakadapp/features/jadwal/data/datasources/jadwal_remote_datasource.dart'
    as _i21;
import 'package:siakadapp/features/jadwal/data/repositories/jadwal_repository_impl.dart'
    as _i23;
import 'package:siakadapp/features/jadwal/domain/repositories/jadwal_repository.dart'
    as _i22;
import 'package:siakadapp/features/jadwal/presentation/bloc/jadwal_bloc.dart'
    as _i101;
import 'package:siakadapp/features/kelas/data/datasources/kelas_remote_datasource.dart'
    as _i24;
import 'package:siakadapp/features/kelas/data/repositories/kelas_repository_impl.dart'
    as _i26;
import 'package:siakadapp/features/kelas/domain/repositories/kelas_repository.dart'
    as _i25;
import 'package:siakadapp/features/kelas/domain/usecases/create_kelas.dart'
    as _i71;
import 'package:siakadapp/features/kelas/domain/usecases/delete_kelas.dart'
    as _i72;
import 'package:siakadapp/features/kelas/domain/usecases/get_kelas.dart'
    as _i77;
import 'package:siakadapp/features/kelas/domain/usecases/update_kelas.dart'
    as _i53;
import 'package:siakadapp/features/kelas/presentation/bloc/kelas_bloc.dart'
    as _i78;
import 'package:siakadapp/features/krs/data/datasources/krs_remote_datasource.dart'
    as _i27;
import 'package:siakadapp/features/krs/data/repositories/krs_repository_impl.dart'
    as _i80;
import 'package:siakadapp/features/krs/domain/repositories/krs_repository.dart'
    as _i79;
import 'package:siakadapp/features/krs/domain/usecases/approve_krs.dart'
    as _i93;
import 'package:siakadapp/features/krs/domain/usecases/create_krs.dart' as _i95;
import 'package:siakadapp/features/krs/domain/usecases/create_student_krs.dart'
    as _i96;
import 'package:siakadapp/features/krs/domain/usecases/delete_krs.dart' as _i97;
import 'package:siakadapp/features/krs/domain/usecases/delete_student_krs.dart'
    as _i98;
import 'package:siakadapp/features/krs/domain/usecases/get_all_krs.dart'
    as _i99;
import 'package:siakadapp/features/krs/domain/usecases/get_student_krs.dart'
    as _i100;
import 'package:siakadapp/features/krs/presentation/bloc/krs_bloc.dart'
    as _i102;
import 'package:siakadapp/features/kurikulum/data/datasources/kurikulum_remote_datasource.dart'
    as _i28;
import 'package:siakadapp/features/kurikulum/data/repositories/kurikulum_repository_impl.dart'
    as _i30;
import 'package:siakadapp/features/kurikulum/domain/repositories/kurikulum_repository.dart'
    as _i29;
import 'package:siakadapp/features/mahasiswa/data/datasources/mahasiswa_remote_datasource.dart'
    as _i31;
import 'package:siakadapp/features/mahasiswa/data/repositories/mahasiswa_repository_impl.dart'
    as _i33;
import 'package:siakadapp/features/mahasiswa/domain/repositories/mahasiswa_repository.dart'
    as _i32;
import 'package:siakadapp/features/mahasiswa/presentation/bloc/mahasiswa_bloc.dart'
    as _i81;
import 'package:siakadapp/features/mata_kuliah/data/datasources/mata_kuliah_remote_datasource.dart'
    as _i34;
import 'package:siakadapp/features/mata_kuliah/data/repositories/mata_kuliah_repository_impl.dart'
    as _i36;
import 'package:siakadapp/features/mata_kuliah/domain/repositories/mata_kuliah_repository.dart'
    as _i35;
import 'package:siakadapp/features/mata_kuliah/presentation/bloc/mata_kuliah_bloc.dart'
    as _i82;
import 'package:siakadapp/features/nilai/data/datasources/nilai_remote_datasource.dart'
    as _i37;
import 'package:siakadapp/features/nilai/data/repositories/nilai_repository_impl.dart'
    as _i39;
import 'package:siakadapp/features/nilai/domain/repositories/nilai_repository.dart'
    as _i38;
import 'package:siakadapp/features/nilai/presentation/bloc/dosen_nilai_bloc.dart'
    as _i75;
import 'package:siakadapp/features/nilai/presentation/bloc/nilai_bloc.dart'
    as _i83;
import 'package:siakadapp/features/notifikasi/data/repositories/notifikasi_repository_impl.dart'
    as _i85;
import 'package:siakadapp/features/notifikasi/domain/repositories/notifikasi_repository.dart'
    as _i84;
import 'package:siakadapp/features/notifikasi/presentation/bloc/notifikasi_bloc.dart'
    as _i103;
import 'package:siakadapp/features/pembayaran/data/datasources/pembayaran_remote_datasource.dart'
    as _i40;
import 'package:siakadapp/features/pembayaran/data/repositories/pembayaran_repository_impl.dart'
    as _i42;
import 'package:siakadapp/features/pembayaran/domain/repositories/pembayaran_repository.dart'
    as _i41;
import 'package:siakadapp/features/program_studi/data/datasources/program_studi_remote_datasource.dart'
    as _i43;
import 'package:siakadapp/features/program_studi/data/repositories/program_studi_repository_impl.dart'
    as _i45;
import 'package:siakadapp/features/program_studi/domain/repositories/program_studi_repository.dart'
    as _i44;
import 'package:siakadapp/features/tagihan/data/datasources/tagihan_remote_datasource.dart'
    as _i46;
import 'package:siakadapp/features/tagihan/data/repositories/tagihan_repository_impl.dart'
    as _i48;
import 'package:siakadapp/features/tagihan/domain/repositories/tagihan_repository.dart'
    as _i47;
import 'package:siakadapp/features/tagihan/presentation/bloc/tagihan_bloc.dart'
    as _i86;
import 'package:siakadapp/features/tahun_akademik/data/datasources/tahun_akademik_remote_datasource.dart'
    as _i49;
import 'package:siakadapp/features/tahun_akademik/data/repositories/tahun_akademik_repository_impl.dart'
    as _i51;
import 'package:siakadapp/features/tahun_akademik/domain/repositories/tahun_akademik_repository.dart'
    as _i50;
import 'package:siakadapp/features/tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart'
    as _i87;
import 'package:siakadapp/features/tugas/data/datasources/tugas_remote_datasource.dart'
    as _i52;
import 'package:siakadapp/features/tugas/data/repositories/tugas_repository_impl.dart'
    as _i89;
import 'package:siakadapp/features/tugas/domain/repositories/tugas_repository.dart'
    as _i88;
import 'package:siakadapp/features/tugas/presentation/bloc/tugas_bloc.dart'
    as _i104;
import 'package:siakadapp/features/upload/data/datasources/upload_remote_datasource.dart'
    as _i54;
import 'package:siakadapp/features/upload/data/repositories/upload_repository_impl.dart'
    as _i55;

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
    gh.lazySingleton<_i5.ChatService>(() => _i5.ChatService());
    gh.lazySingleton<_i6.Dio>(
      () => registerModule.chatDio(gh<_i3.AuthLocalDataSource>()),
      instanceName: 'chatDio',
    );
    gh.lazySingleton<_i7.DioClient>(
        () => registerModule.dioClient(gh<_i3.AuthLocalDataSource>()));
    gh.lazySingleton<_i8.MeetingService>(() => _i8.MeetingService());
    gh.lazySingleton<_i9.ChatRemoteDataSource>(
        () => _i9.ChatRemoteDataSource(gh<_i6.Dio>(instanceName: 'chatDio')));
    gh.lazySingleton<_i10.ChatRepository>(() => _i11.ChatRepositoryImpl(
          gh<_i9.ChatRemoteDataSource>(),
          gh<_i5.ChatService>(),
        ));
    gh.factory<_i6.Dio>(
      () => registerModule.dio(gh<_i7.DioClient>()),
      instanceName: 'dio',
    );
    gh.lazySingleton<_i12.DosenRemoteDataSource>(
        () => _i12.DosenRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.factory<_i13.DosenRemoteDataSource>(
        () => _i13.DosenRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i14.DosenRepository>(
        () => _i15.DosenRepositoryImpl(gh<_i13.DosenRemoteDataSource>()));
    gh.lazySingleton<_i16.DosenRepository>(() => _i17.DosenRepositoryImpl(
        remoteDataSource: gh<_i12.DosenRemoteDataSource>()));
    gh.lazySingleton<_i18.FakultasRemoteDataSource>(
        () => _i18.FakultasRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i19.FakultasRepository>(() => _i20.FakultasRepositoryImpl(
        remoteDataSource: gh<_i18.FakultasRemoteDataSource>()));
    gh.lazySingleton<_i21.JadwalRemoteDataSource>(
        () => _i21.JadwalRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i22.JadwalRepository>(
        () => _i23.JadwalRepositoryImpl(gh<_i21.JadwalRemoteDataSource>()));
    gh.lazySingleton<_i24.KelasRemoteDataSource>(
        () => _i24.KelasRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i25.KelasRepository>(
        () => _i26.KelasRepositoryImpl(gh<_i24.KelasRemoteDataSource>()));
    gh.lazySingleton<_i27.KrsRemoteDataSource>(
        () => _i27.KrsRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i28.KurikulumRemoteDataSource>(
        () => _i28.KurikulumRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i29.KurikulumRepository>(() =>
        _i30.KurikulumRepositoryImpl(
            remoteDataSource: gh<_i28.KurikulumRemoteDataSource>()));
    gh.lazySingleton<_i31.MahasiswaRemoteDataSource>(
        () => _i31.MahasiswaRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i32.MahasiswaRepository>(() =>
        _i33.MahasiswaRepositoryImpl(
            remoteDataSource: gh<_i31.MahasiswaRemoteDataSource>()));
    gh.lazySingleton<_i34.MataKuliahRemoteDataSource>(() =>
        _i34.MataKuliahRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i35.MataKuliahRepository>(() =>
        _i36.MataKuliahRepositoryImpl(
            remoteDataSource: gh<_i34.MataKuliahRemoteDataSource>()));
    gh.lazySingleton<_i37.NilaiRemoteDataSource>(
        () => _i37.NilaiRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i38.NilaiRepository>(
        () => _i39.NilaiRepositoryImpl(gh<_i37.NilaiRemoteDataSource>()));
    gh.lazySingleton<_i40.PembayaranRemoteDataSource>(() =>
        _i40.PembayaranRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i41.PembayaranRepository>(() =>
        _i42.PembayaranRepositoryImpl(gh<_i40.PembayaranRemoteDataSource>()));
    gh.lazySingleton<_i43.ProgramStudiRemoteDataSource>(() =>
        _i43.ProgramStudiRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i44.ProgramStudiRepository>(() =>
        _i45.ProgramStudiRepositoryImpl(
            remoteDataSource: gh<_i43.ProgramStudiRemoteDataSource>()));
    gh.lazySingleton<_i46.TagihanRemoteDataSource>(
        () => _i46.TagihanRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i47.TagihanRepository>(
        () => _i48.TagihanRepositoryImpl(gh<_i46.TagihanRemoteDataSource>()));
    gh.lazySingleton<_i49.TahunAkademikRemoteDataSource>(() =>
        _i49.TahunAkademikRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i50.TahunAkademikRepository>(() =>
        _i51.TahunAkademikRepositoryImpl(
            remoteDataSource: gh<_i49.TahunAkademikRemoteDataSource>()));
    gh.lazySingleton<_i52.TugasRemoteDataSource>(
        () => _i52.TugasRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i53.UpdateKelas>(
        () => _i53.UpdateKelas(gh<_i25.KelasRepository>()));
    gh.lazySingleton<_i54.UploadRemoteDataSource>(
        () => _i54.UploadRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i55.UploadRepository>(
        () => _i55.UploadRepositoryImpl(gh<_i54.UploadRemoteDataSource>()));
    gh.lazySingleton<_i56.AbsensiRemoteDataSource>(
        () => _i56.AbsensiRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i57.AbsensiRepository>(() => _i58.AbsensiRepositoryImpl(
          gh<_i56.AbsensiRemoteDataSource>(),
          gh<_i6.Dio>(instanceName: 'dio'),
        ));
    gh.lazySingleton<_i59.AdminAbsensiRemoteDataSource>(() =>
        _i59.AdminAbsensiRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.factory<_i60.AdminRemoteDataSource>(
        () => _i60.AdminRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i61.AdminRepository>(
        () => _i62.AdminRepositoryImpl(gh<_i60.AdminRemoteDataSource>()));
    gh.lazySingleton<_i63.AuthRemoteDataSource>(
        () => _i63.AuthRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i64.AuthRepository>(() => _i65.AuthRepositoryImpl(
          remoteDataSource: gh<_i63.AuthRemoteDataSource>(),
          localDataSource: gh<_i3.AuthLocalDataSource>(),
        ));
    gh.lazySingleton<_i66.BeritaRemoteDataSource>(
        () => _i66.BeritaRemoteDataSource(gh<_i6.Dio>(instanceName: 'dio')));
    gh.lazySingleton<_i67.BeritaRepository>(() => _i68.BeritaRepositoryImpl(
          gh<_i66.BeritaRemoteDataSource>(),
          gh<_i4.SharedPreferences>(),
        ));
    gh.factory<_i69.ChatBloc>(() => _i69.ChatBloc(gh<_i10.ChatRepository>()));
    gh.lazySingleton<_i70.CreateBerita>(
        () => _i70.CreateBerita(gh<_i67.BeritaRepository>()));
    gh.lazySingleton<_i71.CreateKelas>(
        () => _i71.CreateKelas(gh<_i25.KelasRepository>()));
    gh.lazySingleton<_i72.DeleteKelas>(
        () => _i72.DeleteKelas(gh<_i25.KelasRepository>()));
    gh.factory<_i73.DosenBloc>(() => _i73.DosenBloc(
          repository: gh<_i16.DosenRepository>(),
          prodiRepository: gh<_i44.ProgramStudiRepository>(),
        ));
    gh.factory<_i74.DosenMahasiswaBloc>(
        () => _i74.DosenMahasiswaBloc(gh<_i13.DosenRemoteDataSource>()));
    gh.factory<_i75.DosenNilaiBloc>(
        () => _i75.DosenNilaiBloc(gh<_i38.NilaiRepository>()));
    gh.factory<_i76.DosenPortalBloc>(() => _i76.DosenPortalBloc(
          gh<_i14.DosenRepository>(),
          gh<_i57.AbsensiRepository>(),
        ));
    gh.lazySingleton<_i77.GetKelas>(
        () => _i77.GetKelas(gh<_i25.KelasRepository>()));
    gh.factory<_i78.KelasBloc>(() => _i78.KelasBloc(
          getKelas: gh<_i77.GetKelas>(),
          createKelas: gh<_i71.CreateKelas>(),
          updateKelas: gh<_i53.UpdateKelas>(),
          deleteKelas: gh<_i72.DeleteKelas>(),
          mataKuliahRepository: gh<_i35.MataKuliahRepository>(),
          dosenRepository: gh<_i16.DosenRepository>(),
          jadwalRepository: gh<_i22.JadwalRepository>(),
        ));
    gh.lazySingleton<_i79.KrsRepository>(() => _i80.KrsRepositoryImpl(
          gh<_i27.KrsRemoteDataSource>(),
          gh<_i31.MahasiswaRemoteDataSource>(),
          gh<_i24.KelasRemoteDataSource>(),
          gh<_i34.MataKuliahRemoteDataSource>(),
        ));
    gh.factory<_i81.MahasiswaBloc>(() => _i81.MahasiswaBloc(
          repository: gh<_i32.MahasiswaRepository>(),
          prodiRepository: gh<_i44.ProgramStudiRepository>(),
          dosenRepository: gh<_i16.DosenRepository>(),
          uploadRepository: gh<_i55.UploadRepository>(),
        ));
    gh.factory<_i82.MataKuliahBloc>(() => _i82.MataKuliahBloc(
          repository: gh<_i35.MataKuliahRepository>(),
          kurikulumRepository: gh<_i29.KurikulumRepository>(),
        ));
    gh.factory<_i83.NilaiBloc>(() => _i83.NilaiBloc(
          gh<_i38.NilaiRepository>(),
          gh<_i32.MahasiswaRepository>(),
          gh<_i79.KrsRepository>(),
        ));
    gh.lazySingleton<_i84.NotifikasiRepository>(
        () => _i85.NotifikasiRepositoryImpl(
              sharedPreferences: gh<_i4.SharedPreferences>(),
              beritaRepository: gh<_i67.BeritaRepository>(),
            ));
    gh.factory<_i86.TagihanBloc>(
        () => _i86.TagihanBloc(gh<_i47.TagihanRepository>()));
    gh.factory<_i87.TahunAkademikBloc>(() =>
        _i87.TahunAkademikBloc(repository: gh<_i50.TahunAkademikRepository>()));
    gh.lazySingleton<_i88.TugasRepository>(() => _i89.TugasRepositoryImpl(
          gh<_i52.TugasRemoteDataSource>(),
          gh<_i32.MahasiswaRepository>(),
          gh<_i79.KrsRepository>(),
        ));
    gh.lazySingleton<_i90.UpdateBerita>(
        () => _i90.UpdateBerita(gh<_i67.BeritaRepository>()));
    gh.factory<_i91.AbsensiBloc>(
        () => _i91.AbsensiBloc(gh<_i57.AbsensiRepository>()));
    gh.factory<_i92.AdminPortalBloc>(
        () => _i92.AdminPortalBloc(gh<_i61.AdminRepository>()));
    gh.lazySingleton<_i93.ApproveKrs>(
        () => _i93.ApproveKrs(gh<_i79.KrsRepository>()));
    gh.factory<_i94.BeritaBloc>(() => _i94.BeritaBloc(
          repository: gh<_i67.BeritaRepository>(),
          createBerita: gh<_i70.CreateBerita>(),
          updateBerita: gh<_i90.UpdateBerita>(),
        ));
    gh.lazySingleton<_i95.CreateKrs>(
        () => _i95.CreateKrs(gh<_i79.KrsRepository>()));
    gh.lazySingleton<_i96.CreateStudentKrs>(
        () => _i96.CreateStudentKrs(gh<_i79.KrsRepository>()));
    gh.lazySingleton<_i97.DeleteKrs>(
        () => _i97.DeleteKrs(gh<_i79.KrsRepository>()));
    gh.lazySingleton<_i98.DeleteStudentKrs>(
        () => _i98.DeleteStudentKrs(gh<_i79.KrsRepository>()));
    gh.lazySingleton<_i99.GetAllKrs>(
        () => _i99.GetAllKrs(gh<_i79.KrsRepository>()));
    gh.lazySingleton<_i100.GetStudentKrs>(
        () => _i100.GetStudentKrs(gh<_i79.KrsRepository>()));
    gh.factory<_i101.JadwalBloc>(() => _i101.JadwalBloc(
          gh<_i22.JadwalRepository>(),
          gh<_i79.KrsRepository>(),
          gh<_i3.AuthLocalDataSource>(),
        ));
    gh.factory<_i102.KrsBloc>(() => _i102.KrsBloc(
          getAllKrs: gh<_i99.GetAllKrs>(),
          createKrs: gh<_i95.CreateKrs>(),
          approveKrs: gh<_i93.ApproveKrs>(),
          deleteKrs: gh<_i97.DeleteKrs>(),
          getStudentKrs: gh<_i100.GetStudentKrs>(),
          createStudentKrs: gh<_i96.CreateStudentKrs>(),
          deleteStudentKrs: gh<_i98.DeleteStudentKrs>(),
          mahasiswaRepository: gh<_i32.MahasiswaRepository>(),
          kelasRepository: gh<_i25.KelasRepository>(),
          tahunAkademikRepository: gh<_i50.TahunAkademikRepository>(),
          mataKuliahRepository: gh<_i35.MataKuliahRepository>(),
          dosenRepository: gh<_i16.DosenRepository>(),
        ));
    gh.factory<_i103.NotifikasiBloc>(() =>
        _i103.NotifikasiBloc(repository: gh<_i84.NotifikasiRepository>()));
    gh.factory<_i104.TugasBloc>(
        () => _i104.TugasBloc(gh<_i88.TugasRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i105.RegisterModule {}
