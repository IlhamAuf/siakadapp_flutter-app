import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; // Added import
import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/cubit/theme_cubit.dart';
import 'core/theme/cubit/theme_state.dart';
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/dosen/domain/repositories/dosen_repository.dart';
import 'features/dosen/presentation/bloc/dosen_bloc.dart';
import 'features/fakultas/domain/repositories/fakultas_repository.dart';
import 'features/fakultas/presentation/bloc/fakultas_bloc.dart';
import 'features/kurikulum/domain/repositories/kurikulum_repository.dart';
import 'features/kurikulum/presentation/bloc/kurikulum_bloc.dart';
import 'features/mahasiswa/domain/repositories/mahasiswa_repository.dart';
import 'features/mahasiswa/presentation/bloc/mahasiswa_bloc.dart';
import 'features/mata_kuliah/domain/repositories/mata_kuliah_repository.dart';
import 'features/mata_kuliah/presentation/bloc/mata_kuliah_bloc.dart';
import 'features/program_studi/domain/repositories/program_studi_repository.dart';
import 'features/program_studi/presentation/bloc/program_studi_bloc.dart';
import 'features/tahun_akademik/domain/repositories/tahun_akademik_repository.dart';
import 'features/tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart';
import 'features/kelas/presentation/bloc/kelas_bloc.dart';
import 'features/krs/presentation/bloc/krs_bloc.dart';
import 'features/tagihan/presentation/bloc/tagihan_bloc.dart';
import 'features/pembayaran/presentation/bloc/pembayaran_bloc.dart';
import 'features/notifikasi/presentation/bloc/notifikasi_bloc.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(fileName: '.env');

  // Initialize dependency injection
  await configureDependencies();

  // Manual registration of AuthBloc to ensure singleton access for Router
  if (!getIt.isRegistered<AuthBloc>()) {
    getIt.registerSingleton<AuthBloc>(
      AuthBloc(
        repository: AuthRepositoryImpl(
          remoteDataSource: getIt<AuthRemoteDataSource>(),
          localDataSource: getIt<AuthLocalDataSource>(),
        ),
      )..add(CheckAuthStatus()),
    );
  }

  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => ThemeCubit(),
            ),
            BlocProvider(
              create: (context) => getIt<AuthBloc>(),
            ),
            BlocProvider(
              create: (context) => FakultasBloc(
                repository: getIt<FakultasRepository>(),
              )..add(LoadFakultasList()),
            ),
            BlocProvider(
              create: (context) => ProgramStudiBloc(
                repository: getIt<ProgramStudiRepository>(),
                fakultasRepository: getIt<FakultasRepository>(),
              )..add(LoadProgramStudiList()),
            ),
            BlocProvider(
              create: (context) => DosenBloc(
                repository: getIt<DosenRepository>(),
                prodiRepository: getIt<ProgramStudiRepository>(),
              )..add(LoadDosenList()),
            ),
            BlocProvider(
              create: (context) => getIt<MahasiswaBloc>(),
            ),
            BlocProvider(
              create: (context) => MataKuliahBloc(
                repository: getIt<MataKuliahRepository>(),
                kurikulumRepository: getIt<KurikulumRepository>(),
              )..add(LoadMataKuliahList()),
            ),
            BlocProvider(
              create: (context) => KurikulumBloc(
                repository: getIt<KurikulumRepository>(),
                prodiRepository: getIt<ProgramStudiRepository>(),
              )..add(LoadKurikulumList()),
            ),
            BlocProvider(
              create: (context) => TahunAkademikBloc(
                repository: getIt<TahunAkademikRepository>(),
              )..add(LoadTahunAkademikList()),
            ),
            BlocProvider(
              create: (context) => getIt<KelasBloc>(),
            ),
            BlocProvider(
              create: (context) => getIt<KrsBloc>(),
            ),
            BlocProvider(
              create: (context) => getIt<TagihanBloc>(),
            ),
            BlocProvider(
              create: (context) => getIt<PembayaranBloc>(),
            ),
            BlocProvider(
              create: (context) => getIt<NotifikasiBloc>()..add(LoadNotifications()),
            ),
          ],

          child: BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, themeState) {
              return MaterialApp.router(
                title: 'SIAKAD',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
                routerConfig: AppRouter.router,
                localizationsDelegates: const [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [
                  Locale('id', 'ID'),
                  Locale('en', 'US'),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
