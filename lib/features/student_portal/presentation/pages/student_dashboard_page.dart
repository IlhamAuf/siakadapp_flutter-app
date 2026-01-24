import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get_it/get_it.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';
import '../../../nilai/presentation/bloc/nilai_bloc.dart';
import '../../../nilai/presentation/bloc/nilai_event.dart';
import '../../../nilai/presentation/bloc/nilai_state.dart';
import '../../../jadwal/presentation/bloc/jadwal_bloc.dart';
import '../../../notifikasi/presentation/bloc/notifikasi_bloc.dart';
import '../../../notifikasi/domain/entities/notifikasi.dart';
import '../../../tugas/presentation/bloc/tugas_bloc.dart';
import '../../../berita/presentation/bloc/berita_bloc.dart';

import '../widgets/account_summary_card.dart';
import '../widgets/latest_news_card.dart';


import '../widgets/quick_action_card.dart';
import '../widgets/modern_menu_card.dart';
import '../widgets/combined_dashboard_card.dart';
import '../../../../core/widgets/bubble_click_indicator.dart';

class StudentDashboardPage extends StatefulWidget {
  const StudentDashboardPage({super.key});

  @override
  State<StudentDashboardPage> createState() => _StudentDashboardPageState();
}

class _StudentDashboardPageState extends State<StudentDashboardPage> {
  @override
  void initState() {
    super.initState();
    // Fetch student profile data when dashboard loads
    context.read<MahasiswaBloc>().add(LoadMahasiswaProfile());
    // Fetch transkrip data for accurate IPK and SKS
    context.read<NilaiBloc>().add(LoadTranskrip());
    // Fetch jadwal to get total enrolled courses
    context.read<JadwalBloc>().add(LoadJadwal());
    // Check for new notifications
    context.read<NotifikasiBloc>().add(CheckNewNotifications());
    // Load tugas for pending count
    context.read<TugasBloc>().add(const LoadStudentTugas());
    // Load latest news
    context.read<BeritaBloc>().add(const LoadBeritaList());
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            // Get student info from auth state
            String studentName = 'Mahasiswa';
            String nim = '-';
            
            if (state is AuthSuccess) {
              studentName = state.user.namaLengkap;
              nim = '12345678'; // TODO: Fetch from mahasiswa profile
            }

            return BlocBuilder<MahasiswaBloc, MahasiswaState>(
              builder: (context, mahasiswaState) {
                final profile = mahasiswaState.mahasiswaProfile;

                return BlocBuilder<JadwalBloc, JadwalState>(
                  builder: (context, jadwalState) {
                    return BlocBuilder<NilaiBloc, NilaiState>(
                      builder: (context, nilaiState) {
                        // Get IPK and SKS from transkrip data
                        final transkrip = nilaiState.transkrip;
                        final ipk = transkrip?.ipk ?? profile?.ipkKumulatif ?? 0.0;
                        final totalSks = transkrip?.totalSksLulus ?? profile?.totalSksLulus ?? 0;

                        // Calculate realistic progress
                        double academicProgress = 0.0;
                        int gradedCourses = 0;
                        int totalCourses = 0;
                        
                        if (jadwalState.jadwalList.isNotEmpty) {
                          totalCourses = jadwalState.jadwalList.length;
                          final khs = nilaiState.khs;
                          if (khs != null && khs.nilaiList.isNotEmpty) {
                            gradedCourses = khs.nilaiList.where((nilai) => 
                              nilai.nilaiHuruf != null || nilai.nilaiAngka != null
                            ).length;
                          } else if (transkrip != null && transkrip.semesterList.isNotEmpty) {
                            final latestSemester = transkrip.semesterList.first;
                            gradedCourses = latestSemester.nilaiList.where((nilai) => 
                              nilai.nilaiHuruf != null || nilai.nilaiAngka != null
                            ).length;
                          }
                          academicProgress = totalCourses > 0 ? gradedCourses / totalCourses : 0.0;
                        }

                        return RepaintBoundary(
                          child: CustomScrollView(
                            slivers: [
                              // Clean Minimalist Header
                              SliverAppBar(
                                expandedHeight: 100.h,
                                floating: false,
                                pinned: true,
                                automaticallyImplyLeading: false,
                                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                                elevation: 0,
                                flexibleSpace: FlexibleSpaceBar(
                                  titlePadding: EdgeInsets.only(left: 20.w, bottom: 16.h),
                                  title: Row(
                                    children: [
                                      // Profile Photo
                                      Container(
                                        width: 40.w,
                                        height: 40.w,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 2,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0xFF6366F1).withOpacity(0.2),
                                              blurRadius: 8,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: CircleAvatar(
                                          backgroundColor: Colors.white,
                                          backgroundImage: (profile?.fotoUrl != null && 
                                              profile!.fotoUrl!.isNotEmpty)
                                              ? NetworkImage(
                                                  'https://siakad.yusufsoftware.my.id${profile.fotoUrl}',
                                                )
                                              : null,
                                          child: (profile?.fotoUrl == null || 
                                              profile!.fotoUrl!.isEmpty)
                                              ? Icon(
                                                  Icons.person,
                                                  size: 18.sp,
                                                  color: const Color(0xFF6366F1),
                                                )
                                              : null,
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      // Greeting Text
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Hallo,',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: Theme.of(context).textTheme.bodyMedium?.color,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Flexible(
                                              child: Text(
                                                studentName,
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  color: Theme.of(context).textTheme.displayLarge?.color,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                actions: [
                                  BlocListener<NotifikasiBloc, NotifikasiState>(
                                    listener: (context, state) {
                                      if (state.lastNewNotification != null) {
                                        final String currentLocation = GoRouterState.of(context).matchedLocation;
                                        if (currentLocation != '/student/notifikasi') {
                                          _showNewNotificationPopup(context, state.lastNewNotification!);
                                        }
                                        // Clear the flag so it doesn't show again on next state update
                                        context.read<NotifikasiBloc>().add(ClearLastNewNotification());
                                      }
                                    },
                                    child: BlocBuilder<NotifikasiBloc, NotifikasiState>(
                                      builder: (context, state) {
                                        return Stack(
                                          children: [
                                            Container(
                                              margin: EdgeInsets.only(right: 16.w, top: 8.h, bottom: 8.h),
                                              decoration: BoxDecoration(
                                                color: Theme.of(context).cardColor,
                                                shape: BoxShape.circle,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black.withOpacity(0.05),
                                                    blurRadius: 10,
                                                    offset: const Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                              child: IconButton(
                                                icon: Icon(
                                                  Icons.notifications_outlined,
                                                  color: Theme.of(context).textTheme.bodyMedium?.color,
                                                  size: 20.sp,
                                                ),
                                                onPressed: () => context.push('/student/notifikasi'),
                                              ),
                                            ),
                                            if (state.unreadCount > 0)
                                              Positioned(
                                                right: 18.w,
                                                top: 10.h,
                                                child: Container(
                                                  padding: EdgeInsets.all(4.w),
                                                  decoration: const BoxDecoration(
                                                    color: Color(0xFFEF4444),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  constraints: BoxConstraints(
                                                    minWidth: 16.w,
                                                    minHeight: 16.w,
                                                  ),
                                                  child: Text(
                                                    state.unreadCount > 9 ? '9+' : '${state.unreadCount}',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 8.sp,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),


                              // Content
                              SliverList(
                                delegate: SliverChildListDelegate([
                                  SizedBox(height: 16.h),

                                  // Latest News Card
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 0),
                                    child: BlocBuilder<BeritaBloc, BeritaState>(
                                      builder: (context, beritaState) {
                                        // Get only published news and sort by date (newest first)
                                        final latestNews = beritaState.beritaList
                                            .where((berita) => berita.isPublished)
                                            .toList()
                                          ..sort((a, b) {
                                            try {
                                              final dateA = DateTime.parse(a.tanggalTerbit);
                                              final dateB = DateTime.parse(b.tanggalTerbit);
                                              return dateB.compareTo(dateA); // Newest first
                                            } catch (e) {
                                              return 0;
                                            }
                                          });

                                        return AnimationConfiguration.synchronized(
                                          duration: const Duration(milliseconds: 375),
                                          child: SlideAnimation(
                                            verticalOffset: 50.0,
                                            child: FadeInAnimation(
                                              child: LatestNewsCard(
                                                latestNews: latestNews,
                                                onViewAllTap: () => context.push('/student/berita'),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),

                                  SizedBox(height: 20.h),

                                  // Combined Dashboard Card
                                  AnimationConfiguration.synchronized(
                                    duration: const Duration(milliseconds: 375),
                                    child: SlideAnimation(
                                      verticalOffset: 50.0,
                                      child: FadeInAnimation(
                                        child: CombinedDashboardCard(
                                          jadwalList: jadwalState.jadwalList,
                                          productivityTitle: totalCourses > 0 
                                              ? '$gradedCourses dari $totalCourses mata kuliah sudah dinilai'
                                              : 'Belum ada data nilai semester ini',
                                          productivitySubtitle: 'Progres akademik semester ini',
                                          progress: academicProgress,
                                          onViewTask: () => context.go('/student/nilai'),
                                          onScheduleTap: () => context.go('/student/jadwal'),
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 20.h),

                                  // Quick Actions Section
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              width: 4.w,
                                              height: 24.h,
                                              decoration: BoxDecoration(
                                                gradient: const LinearGradient(
                                                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                ),
                                                borderRadius: BorderRadius.circular(2),
                                              ),
                                            ),
                                            SizedBox(width: 12.w),
                                            Text(
                                              'Akses Cepat',
                                              style: TextStyle(
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.bold,
                                                color: Theme.of(context).textTheme.displayLarge?.color,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 16.h),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: QuickActionCard(
                                                icon: Icons.assignment,
                                                label: 'KRS',
                                                onTap: () => context.push('/student/krs'),
                                                color: const Color(0xFF6366F1),
                                              ),
                                            ),
                                            SizedBox(width: 8.w),
                                            Expanded(
                                              child: QuickActionCard(
                                                icon: Icons.calendar_today,
                                                label: 'Jadwal',
                                                onTap: () => context.go('/student/jadwal'),
                                                color: const Color(0xFFF59E0B),
                                              ),
                                            ),
                                            SizedBox(width: 8.w),
                                            Expanded(
                                              child: QuickActionCard(
                                                icon: Icons.grade,
                                                label: 'Nilai',
                                                onTap: () => context.go('/student/nilai'),
                                                color: const Color(0xFF10B981),
                                              ),
                                            ),
                                            SizedBox(width: 8.w),
                                            Expanded(
                                              child: QuickActionCard(
                                                icon: Icons.check_circle,
                                                label: 'Absensi',
                                                onTap: () => context.go('/student/absensi'),
                                                color: const Color(0xFF8B5CF6),
                                              ),
                                            ),
                                            SizedBox(width: 8.w),
                                            Expanded(
                                              child: BlocBuilder<TugasBloc, TugasState>(
                                                builder: (context, tugasState) {
                                                  return QuickActionCard(
                                                    icon: Icons.assignment_outlined,
                                                    label: 'Tugas',
                                                    onTap: () => context.push('/student/tugas'),
                                                    color: const Color(0xFFF43F5E),
                                                    badge: tugasState.pendingTugas > 0 ? tugasState.pendingTugas : null,
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: 20.h),

                                  // All Features Section
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              width: 4.w,
                                              height: 24.h,
                                              decoration: BoxDecoration(
                                                gradient: const LinearGradient(
                                                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                ),
                                                borderRadius: BorderRadius.circular(2),
                                              ),
                                            ),
                                            SizedBox(width: 12.w),
                                            Text(
                                              'Semua Fitur',
                                              style: TextStyle(
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.bold,
                                                color: Theme.of(context).textTheme.displayLarge?.color,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 16.h),
                                        AnimationLimiter(
                                          child: Column(
                                            children: [
                                              _HamburgerMenuItem(
                                                icon: Icons.assignment,
                                                title: AppStrings.krs,
                                                subtitle: 'Kelola Kartu Rencana Studi',
                                                onTap: () => context.push('/student/krs'),
                                                gradientColors: const [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                              ),
                                              SizedBox(height: 12.h),
                                              _HamburgerMenuItem(
                                                icon: Icons.calendar_today,
                                                title: AppStrings.jadwal,
                                                subtitle: 'Lihat Jadwal Kuliah',
                                                onTap: () => context.go('/student/jadwal'),
                                                gradientColors: const [Color(0xFF8B5CF6), Color(0xFFA855F7)],
                                              ),
                                              SizedBox(height: 12.h),
                                              _HamburgerMenuItem(
                                                icon: Icons.grade,
                                                title: AppStrings.nilai,
                                                subtitle: 'Cek Nilai & Transkrip',
                                                onTap: () => context.go('/student/nilai'),
                                                gradientColors: const [Color(0xFF10B981), Color(0xFF059669)],
                                              ),
                                              SizedBox(height: 12.h),
                                              _HamburgerMenuItem(
                                                icon: Icons.check_circle,
                                                title: AppStrings.absensi,
                                                subtitle: 'Rekap Kehadiran',
                                                onTap: () => context.go('/student/absensi'),
                                                gradientColors: const [Color(0xFFEC4899), Color(0xFFDB2777)],
                                              ),
                                              SizedBox(height: 12.h),
                                              _HamburgerMenuItem(
                                                icon: Icons.payment,
                                                title: AppStrings.tagihan,
                                                subtitle: 'Informasi Pembayaran & Tagihan',
                                                onTap: () => context.push('/student/tagihan'),
                                                gradientColors: const [Color(0xFFF59E0B), Color(0xFFD97706)],
                                              ),
                                              SizedBox(height: 12.h),
                                              _HamburgerMenuItem(
                                                icon: Icons.article_outlined,
                                                title: AppStrings.berita,
                                                subtitle: 'Berita & Pengumuman Kampus',
                                                onTap: () => context.push('/student/berita'),
                                                gradientColors: const [Color(0xFF64748B), Color(0xFF475569)],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 100.h),
                                ]),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        ),
      );
  }

  void _showNewNotificationPopup(BuildContext context, Notifikasi notifikasi) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.newspaper, color: Colors.white, size: 20.sp),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Berita Baru!',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
                  ),
                  Text(
                    notifikasi.judul,
                    style: TextStyle(fontSize: 11.sp),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF6366F1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        margin: EdgeInsets.all(16.w),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'LIHAT',
          textColor: Colors.white,
          onPressed: () {
            final String currentLocation = GoRouterState.of(context).matchedLocation;
            if (currentLocation != '/student/notifikasi') {
              context.push('/student/notifikasi');
            }
          },
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(AppStrings.logout),
        content: const Text(AppStrings.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              AppStrings.cancel,
              style: TextStyle(color: const Color(0xFF718096)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<AuthBloc>().add(LogoutRequested());
              context.go('/login');
            },
            child: Text(
              AppStrings.logout,
              style: TextStyle(color: const Color(0xFF5B86E5)),
            ),
          ),
        ],
      ),
    );
  }
}

// Hamburger Menu Item Widget - Clean List Style
class _HamburgerMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final List<Color> gradientColors;

  const _HamburgerMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2B2A2A) : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withOpacity(0.2)
                : const Color(0xFF64748B).withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: BubbleClickIndicator(
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20.r),
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  // Icon with subtle background
                  Container(
                    width: 48.w,
                    height: 48.w,
                    decoration: BoxDecoration(
                      color: gradientColors.first.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      icon,
                      color: gradientColors.first,
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 14.w),
                  // Title and subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                           title,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).textTheme.displayLarge?.color,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Theme.of(context).textTheme.bodyMedium?.color,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  // Arrow icon
                  Icon(
                    Icons.more_vert,
                    size: 18.sp,
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
