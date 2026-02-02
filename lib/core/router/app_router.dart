import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../di/injection.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/jadwal/presentation/bloc/jadwal_bloc.dart';
import '../../features/tugas/presentation/bloc/tugas_bloc.dart';
import '../../features/berita/presentation/bloc/berita_bloc.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/mahasiswa_register_page.dart';
import '../../features/auth/presentation/pages/dosen_register_page.dart';
import '../../features/dashboard/presentation/pages/admin_dashboard_page.dart';
import '../../features/dosen/presentation/pages/dosen_list_page.dart';
import '../../features/fakultas/presentation/pages/fakultas_list_page.dart';
import '../../features/kurikulum/presentation/pages/kurikulum_list_page.dart';
import '../../features/mahasiswa/presentation/pages/mahasiswa_list_page.dart';
import '../../features/mata_kuliah/presentation/pages/mata_kuliah_list_page.dart';
import '../../features/program_studi/presentation/pages/program_studi_list_page.dart';
import '../../features/tahun_akademik/presentation/pages/tahun_akademik_list_page.dart';
import '../../features/kelas/presentation/pages/kelas_list_page.dart';
import '../../features/kelas/presentation/pages/kelas_form_page.dart';
import '../../features/krs/presentation/pages/krs_list_page.dart';
import '../../features/krs/presentation/pages/krs_detail_page.dart';
import '../../features/krs/domain/entities/krs.dart';
import '../../features/tagihan/presentation/pages/tagihan_list_page.dart';
import '../../features/tagihan/presentation/pages/tagihan_form_page.dart';
import '../../features/tagihan/domain/entities/tagihan.dart';
import '../../features/kelas/domain/entities/kelas.dart';
import '../../features/pembayaran/presentation/pages/pembayaran_list_page.dart';
import '../../features/berita/domain/entities/berita.dart';
import '../../features/student_portal/presentation/pages/student_profile_share_page.dart';
import '../../features/student_portal/presentation/pages/student_settings_page.dart';
import '../../features/student_portal/presentation/pages/student_main_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_main_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_dashboard_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_jadwal_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_tugas_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_tugas_list_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_tugas_form_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_nilai_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_nilai_tugas_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_grading_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_profile_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_perwalian_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_nilai_kelas_page.dart';
import '../../features/dosen_portal/presentation/pages/dosen_mahasiswa_list_page.dart';
import '../../features/dosen_portal/presentation/bloc/dosen_mahasiswa_bloc.dart';
import '../../features/dosen_portal/presentation/pages/dosen_validasi_absensi_page.dart';
import '../../features/notifikasi/presentation/pages/notifikasi_page.dart';
import '../../features/nilai/presentation/bloc/nilai_bloc.dart';
import '../../features/berita/presentation/pages/berita_list_page.dart';
import '../../features/berita/presentation/pages/berita_form_page.dart';
import '../../features/berita/presentation/pages/berita_detail_page.dart';
import '../../features/student_portal/presentation/pages/student_dashboard_page.dart';
import '../../features/student_portal/presentation/pages/student_krs_page.dart';
import '../../features/student_portal/presentation/pages/student_jadwal_page.dart';
import '../../features/student_portal/presentation/pages/student_nilai_page.dart';
import '../../features/student_portal/presentation/pages/student_tagihan_page.dart';
import '../../features/student_portal/presentation/pages/student_berita_page.dart';
import '../../features/student_portal/presentation/pages/student_tugas_page.dart';
import '../../features/student_portal/presentation/pages/student_tugas_detail_page.dart';
import '../../features/student_portal/presentation/pages/student_absensi_page.dart';
import '../../features/student_portal/presentation/pages/student_absensi_form_page.dart';
import '../../features/absensi/data/models/pertemuan_model.dart';
import '../../features/student_portal/presentation/pages/student_profile_page.dart';
import '../../features/student_portal/presentation/pages/student_profile_edit_page.dart';
import '../../features/student_portal/presentation/pages/student_chat_forum_page.dart';
import '../../features/tugas/domain/entities/tugas.dart';
import '../../features/admin_portal/presentation/pages/admin_jadwal_page.dart';
import '../../features/admin_portal/presentation/bloc/admin_bloc.dart';
import '../../features/admin_portal/presentation/pages/admin_pertemuan_page.dart';
import '../../features/admin_portal/presentation/pages/admin_ruangan_page.dart';
import '../../features/chat/presentation/pages/chat_list_page.dart';
import '../../features/chat/presentation/pages/chat_content_page.dart';
import '../../features/chat/presentation/pages/community_settings_page.dart';
import '../../features/chat/presentation/pages/community_members_page.dart';
import '../../features/chat/presentation/pages/my_join_requests_page.dart';




import 'go_router_refresh_stream.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    refreshListenable: GoRouterRefreshStream(getIt<AuthBloc>().stream),
    redirect: (context, state) {
      final authBloc = getIt<AuthBloc>();
      final authState = authBloc.state;
      
      final isLoggingIn = state.matchedLocation == '/login';
      final isRegistering = state.matchedLocation.startsWith('/register');
      final isLoggedIn = authState is AuthSuccess;

      // Allow access to login and registration pages without auth
      if (!isLoggedIn && !isLoggingIn && !isRegistering) {
        return '/login';
      }

      if (isLoggedIn && (isLoggingIn || isRegistering)) {
        // Redirect based on user role
        final role = authState.user.role;
        if (role == 'mahasiswa') {
          return '/student';
        } else if (role == 'dosen') {
          return '/dosen';
        } else {
          return '/dashboard'; // admin
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register/mahasiswa',
        builder: (context, state) => const MahasiswaRegisterPage(),
      ),
      GoRoute(
        path: '/register/dosen',
        builder: (context, state) => const DosenRegisterPage(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const AdminDashboardPage(),
        routes: [
          GoRoute(
            path: 'fakultas',
            builder: (context, state) => const FakultasListPage(),
          ),
          GoRoute(
            path: 'program-studi',
            builder: (context, state) => const ProgramStudiListPage(),
          ),
          GoRoute(
            path: 'kurikulum',
            builder: (context, state) => const KurikulumListPage(),
          ),
          GoRoute(
            path: 'dosen',
            builder: (context, state) => const DosenListPage(),
          ),
          GoRoute(
            path: 'mahasiswa',
            builder: (context, state) => const MahasiswaListPage(),
          ),
          GoRoute(
            path: 'tahun-akademik',
            builder: (context, state) => const TahunAkademikListPage(),
          ),
          GoRoute(
            path: 'mata-kuliah',
            builder: (context, state) => const MataKuliahListPage(),
          ),
          GoRoute(
            path: 'kelas',
            builder: (context, state) => const KelasListPage(),
            routes: [
              GoRoute(
                path: 'create',
                builder: (context, state) => const KelasFormPage(),
              ),
              GoRoute(
                path: 'edit/:id',
                builder: (context, state) {
                  final kelas = state.extra as Kelas;
                  return KelasFormPage(kelas: kelas);
                },
              ),
            ],
          ),
          GoRoute(
            path: 'krs',
            builder: (context, state) => const KrsListPage(),
            routes: [
              GoRoute(
                path: 'detail/:id',
                builder: (context, state) {
                  // We need to pass the KRS object, but for now let's just pass ID
                  // and fetch it in the detail page if needed, or pass via extra
                  // For simplicity, assuming we might need to refactor DetailPage to take ID
                  // But KrsDetailPage takes Krs object.
                  // Let's use extra for now.
                  final krs = state.extra as Krs;
                  return KrsDetailPage(krs: krs);
                },
              ),
            ],
          ),
          GoRoute(
            path: 'tagihan',
            builder: (context, state) => const TagihanListPage(),
            routes: [
              GoRoute(
                path: 'create',
                builder: (context, state) => const TagihanFormPage(),
              ),
              GoRoute(
                path: 'edit/:id',
                builder: (context, state) {
                  final tagihan = state.extra as Tagihan?;
                  return TagihanFormPage(tagihan: tagihan);
                },
              ),
            ],
          ),
          GoRoute(
            path: 'pembayaran',
            builder: (context, state) => const PembayaranListPage(),
          ),
          GoRoute(
            path: 'berita',
            builder: (context, state) => const BeritaListPage(),
            routes: [
              GoRoute(
                path: 'create',
                builder: (context, state) => const BeritaFormPage(),
              ),
              GoRoute(
                path: 'edit/:id',
                builder: (context, state) {
                  final berita = state.extra as Berita;
                  return BeritaFormPage(berita: berita);
                },
              ),
              GoRoute(
                path: 'detail/:id',
                builder: (context, state) {
                  final berita = state.extra as Berita;
                  return BeritaDetailPage(berita: berita);
                },
              ),
            ],
          ),
        ],
      ),
      // KRS route without bottom navigation
      GoRoute(
        path: '/student/krs',
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<NilaiBloc>(),
          child: const StudentKrsPage(),
        ),
      ),
      // Settings route without bottom navigation
      GoRoute(
        path: '/student/settings',
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<NilaiBloc>(),
          child: const StudentSettingsPage(),
        ),
      ),
      // Share Profile route without bottom navigation
      GoRoute(
        path: '/student/share-profile',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return StudentProfileSharePage(
            studentName: (extra['studentName'] as String?) ?? 'Mahasiswa',
            nim: (extra['nim'] as String?) ?? '-',
            ipk: (extra['ipk'] as double?) ?? 0.0,
            totalSks: (extra['totalSks'] as int?) ?? 0,
            prodi: (extra['prodi'] as String?) ?? '-',
            semester: (extra['semester'] as int?) ?? 1,
          );
        },
      ),
      // Berita route without bottom navigation
      GoRoute(
        path: '/student/berita',
        builder: (context, state) => const StudentBeritaPage(),
      ),
      // Notifikasi route without bottom navigation
      GoRoute(
        path: '/student/notifikasi',
        builder: (context, state) => const NotifikasiPage(),
      ),
      // Chat Forum route without bottom navigation
      GoRoute(
        path: '/student/chat',
        builder: (context, state) => const ChatListPage(),
        routes: [
          GoRoute(
            path: 'join-requests', // /student/chat/join-requests
            builder: (context, state) => const MyJoinRequestsPage(),
          ),
          GoRoute(
            path: ':conversationId',
            builder: (context, state) {
              final conversationId = int.parse(state.pathParameters['conversationId']!);
              return ChatContentPage(conversationId: conversationId);
            },
            routes: [
              GoRoute(
                path: 'settings', // /student/chat/:id/settings
                builder: (context, state) {
                  final conversationId = int.parse(state.pathParameters['conversationId']!);
                  return CommunitySettingsPage(communityId: conversationId);
                },
              ),
              GoRoute(
                path: 'members', // /student/chat/:id/members
                builder: (context, state) {
                  final conversationId = int.parse(state.pathParameters['conversationId']!);
                  final extra = state.extra as Map<String, dynamic>?;
                  final isAdmin = extra?['isAdmin'] as bool? ?? false;
                  return CommunityMembersPage(communityId: conversationId, isAdmin: isAdmin);
                },
              ),
            ],
          ),
        ],
      ),
      // Tugas route without bottom navigation
      GoRoute(
        path: '/student/tugas',
        builder: (context, state) => const StudentTugasPage(),
        routes: [
          GoRoute(
            path: 'detail',
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;
              return StudentTugasDetailPage(
                tugas: extra['tugas'] as Tugas,
                krs: extra['krs'] as Krs,
                tugasBloc: extra['bloc'] as TugasBloc,
              );
            },
          ),
        ],
      ),


      ShellRoute(
        builder: (context, state, child) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => getIt<NilaiBloc>(),
            ),
            BlocProvider(
              create: (context) => getIt<JadwalBloc>(),
            ),
            BlocProvider(
              create: (context) => getIt<TugasBloc>(),
            ),
            BlocProvider(
              create: (context) => getIt<BeritaBloc>(),
            ),
          ],
          child: StudentMainPage(child: child),
        ),
        routes: [
          GoRoute(
            path: '/student',
            builder: (context, state) => const StudentDashboardPage(),
            routes: [
              GoRoute(
                path: 'jadwal',
                builder: (context, state) => const StudentJadwalPage(),
              ),
              GoRoute(
                path: 'nilai',
                builder: (context, state) => const StudentNilaiPage(),
              ),
              GoRoute(
                path: 'tagihan',
                builder: (context, state) => const StudentTagihanPage(),
              ),
              GoRoute(
                path: 'berita',
                builder: (context, state) => const StudentBeritaPage(),
              ),
              GoRoute(
                path: 'absensi',
                builder: (context, state) => const StudentAbsensiPage(),
                routes: [
                  GoRoute(
                    path: 'form',
                    builder: (context, state) {
                      final pertemuan = state.extra as PertemuanModel;
                      return StudentAbsensiFormPage(pertemuan: pertemuan);
                    },
                  ),
                ],
              ),
              GoRoute(
                path: 'profile',
                builder: (context, state) => const StudentProfilePage(),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) => const StudentProfileEditPage(),
                  ),

                ],
              ),

            ],
          ),
        ],
      ),
      // Dosen routes WITH bottom navigation
      ShellRoute(
        builder: (context, state, child) => DosenMainPage(child: child),
        routes: [
          GoRoute(
            path: '/dosen',
            builder: (context, state) => const DosenDashboardPage(),
            routes: [
              GoRoute(
                path: 'jadwal',
                builder: (context, state) => const DosenJadwalPage(),
              ),
              GoRoute(
                path: 'nilai',
                builder: (context, state) => const DosenNilaiPage(),
              ),
              GoRoute(
                path: 'profile',
                builder: (context, state) => const DosenProfilePage(),
              ),
            ],
          ),
        ],
      ),
      // Dosen routes WITHOUT bottom navigation (separate routes)
      GoRoute(
        path: '/dosen/tugas',
        builder: (context, state) => const DosenTugasPage(),
        routes: [
          GoRoute(
            path: ':kelasId',
            builder: (context, state) {
              final kelasId = int.parse(state.pathParameters['kelasId']!);
              final kelas = state.extra as Kelas?;
              return DosenTugasListPage(kelasId: kelasId, kelas: kelas);
            },
            routes: [
              GoRoute(
                path: 'create',
                builder: (context, state) {
                  final kelasId = int.parse(state.pathParameters['kelasId']!);
                  final kelas = state.extra as Kelas?;
                  return DosenTugasFormPage(kelasId: kelasId, kelas: kelas);
                },
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/dosen/nilai/:kelasId',
        builder: (context, state) {
          final kelasId = int.parse(state.pathParameters['kelasId']!);
          return DosenNilaiTugasPage(kelasId: kelasId);
        },
        routes: [
          GoRoute(
            path: ':tugasId',
            builder: (context, state) {
              final kelasId = int.parse(state.pathParameters['kelasId']!);
              final tugasId = int.parse(state.pathParameters['tugasId']!);
              return DosenGradingPage(kelasId: kelasId, tugasId: tugasId);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/dosen/perwalian',
        builder: (context, state) => const DosenPerwalianPage(),
      ),
      GoRoute(
        path: '/dosen/input-nilai/:kelasId',
        builder: (context, state) {
          final kelasId = int.parse(state.pathParameters['kelasId']!);
          final extra = state.extra as Map<String, String>?;
          final namaKelas = extra?['namaKelas'] ?? 'Kelas';
          final namaMataKuliah = extra?['namaMataKuliah'] ?? '';
          
          return DosenNilaiKelasPage(
            kelasId: kelasId,
            namaKelas: namaKelas,
            namaMataKuliah: namaMataKuliah,
          );
        },
      ),
      GoRoute(
        path: '/dosen/mahasiswa',
        builder: (context, state) {
          return BlocProvider(
            create: (context) => getIt<DosenMahasiswaBloc>(),
            child: const DosenMahasiswaListPage(),
          );
        },
      ),
      // Validasi Absensi Route
      GoRoute(
        path: '/dosen/absensi/validasi/:pertemuanId',
        builder: (context, state) {
          final pertemuanId = int.parse(state.pathParameters['pertemuanId']!);
          final extra = state.extra as Map<String, dynamic>?;
          return DosenValidasiAbsensiPage(
            pertemuanId: pertemuanId,
            namaKelas: extra?['namaKelas'] ?? '',
            mataKuliah: extra?['mataKuliah'] ?? '',
            pertemuanKe: extra?['pertemuanKe'] ?? 0,
          );
        },
      ),
      // Admin Portal Routes
      GoRoute(
        path: '/admin/jadwal',
        builder: (context, state) {
          final kelas = state.extra as Kelas?;
          final kelasIdStr = state.uri.queryParameters['kelasId'];
          final kelasId = kelasIdStr != null ? int.tryParse(kelasIdStr) : null;
          return BlocProvider(
            create: (context) => getIt<AdminPortalBloc>(),
            child: AdminJadwalPage(
              initialKelas: kelas,
              initialKelasId: kelasId,
            ),
          );
        },
      ),
      GoRoute(
        path: '/admin/ruangan',
        builder: (context, state) => const AdminRuanganPage(),
      ),
    ],
  );
}

