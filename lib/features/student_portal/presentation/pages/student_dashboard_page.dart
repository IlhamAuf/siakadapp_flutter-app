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
import '../widgets/account_summary_card.dart';
import '../widgets/productivity_card.dart';

import '../widgets/quick_action_card.dart';
import '../widgets/modern_menu_card.dart';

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
    GetIt.I<JadwalBloc>().add(LoadJadwal());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: BlocProvider(
        create: (context) => GetIt.I<JadwalBloc>()..add(LoadJadwal()),
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            // Get student info from auth state
            String studentName = 'Mahasiswa';
            String nim = '-';
            
            if (state is AuthSuccess) {
              studentName = state.user.namaLengkap;
              // NIM would come from mahasiswa data, for now using email or placeholder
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

                      // Calculate realistic progress based on ALL enrolled courses from jadwal
                      double academicProgress = 0.0;
                      int gradedCourses = 0;
                      int totalCourses = 0;
                      
                      // Get total courses from jadwal (KRS)
                      if (jadwalState.jadwalList.isNotEmpty) {
                        totalCourses = jadwalState.jadwalList.length;
                        
                        // Count graded courses from KHS or transkrip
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

                      return CustomScrollView(
                        slivers: [
                      // Modern Gradient Header
                      SliverAppBar(
                        expandedHeight: 120.h,
                        floating: false,
                        pinned: true,
                        automaticallyImplyLeading: false,
                        backgroundColor: const Color(0xFF6366F1),
                        elevation: 0,
                        flexibleSpace: FlexibleSpaceBar(
                          background: Stack(
                            fit: StackFit.expand,
                            children: [
                              // Gradient Background
                              Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Color(0xFF6366F1),
                                      Color(0xFF8B5CF6),
                                      Color(0xFFA855F7),
                                    ],
                                  ),
                                ),
                              ),
                              // Decorative circles
                              Positioned(
                                top: -80,
                                right: -80,
                                child: Container(
                                  width: 200.w,
                                  height: 200.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white.withOpacity(0.1),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: -50,
                                left: -50,
                                child: Container(
                                  width: 150.w,
                                  height: 150.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white.withOpacity(0.1),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          titlePadding: EdgeInsets.only(left: 16.w, bottom: 16.h),
                          title: Row(
                            children: [
                              // Profile Photo
                              Container(
                                width: 48.w,
                                height: 48.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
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
                                          size: 24.sp,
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
                                        color: Colors.white.withOpacity(0.9),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        studentName,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black.withOpacity(0.2),
                                              offset: const Offset(0, 1),
                                              blurRadius: 3,
                                            ),
                                          ],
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
                          IconButton(
                            icon: Container(
                              padding: EdgeInsets.all(8.w),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.notifications_outlined,
                                color: Colors.white,
                                size: 20.sp,
                              ),
                            ),
                            onPressed: () {
                              // TODO: Navigate to notifications
                            },
                          ),
                          IconButton(
                            icon: Container(
                              padding: EdgeInsets.all(8.w),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.logout,
                                color: Colors.white,
                                size: 20.sp,
                              ),
                            ),
                            onPressed: () => _showLogoutDialog(context),
                          ),
                          SizedBox(width: 8.w),
                        ],
                      ),

                  // Content
                  SliverList(
                    delegate: SliverChildListDelegate([
                      SizedBox(height: 16.h),

                        // Account Summary Card with Animation
                        AnimationConfiguration.synchronized(
                          duration: const Duration(milliseconds: 375),
                          child: SlideAnimation(
                            verticalOffset: 50.0,
                            child: FadeInAnimation(
                              child: AccountSummaryCard(
                                studentName: studentName,
                                nim: profile?.nim ?? nim,
                                ipk: ipk,
                                totalSks: totalSks,
                                status: profile?.statusMahasiswa ?? 'Aktif',
                                onProfileTap: () => context.go('/student/profile'),
                              ),
                            ),
                          ),
                        ),

                  SizedBox(height: 20.h),

                  // Productivity Card with Animation
                  AnimationConfiguration.synchronized(
                    duration: const Duration(milliseconds: 375),
                    child: SlideAnimation(
                      verticalOffset: 50.0,
                      child: FadeInAnimation(
                        child: ProductivityCard(
                          title: totalCourses > 0 
                              ? '$gradedCourses dari $totalCourses mata kuliah sudah dinilai'
                              : 'Belum ada data nilai semester ini',
                          subtitle: 'Progres akademik semester ini',
                          progress: academicProgress,
                          onViewTask: () => context.go('/student/nilai'),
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
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1F2937),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        // Quick Actions with Staggered Animation
                        Row(
                          children: [
                            Expanded(
                              child: AnimationConfiguration.staggeredList(
                                position: 0,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  horizontalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: QuickActionCard(
                                      icon: Icons.assignment,
                                      label: 'KRS',
                                      onTap: () => context.go('/student/krs'),
                                      color: const Color(0xFF6366F1),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: AnimationConfiguration.staggeredList(
                                position: 1,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  horizontalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: QuickActionCard(
                                      icon: Icons.calendar_today,
                                      label: 'Jadwal',
                                      onTap: () => context.go('/student/jadwal'),
                                      color: const Color(0xFF8B5CF6),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: AnimationConfiguration.staggeredList(
                                position: 2,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  horizontalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: QuickActionCard(
                                      icon: Icons.grade,
                                      label: 'Nilai',
                                      onTap: () => context.go('/student/nilai'),
                                      color: const Color(0xFF10B981),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: AnimationConfiguration.staggeredList(
                                position: 3,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  horizontalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: QuickActionCard(
                                      icon: Icons.payment,
                                      label: 'Tagihan',
                                      onTap: () => context.go('/student/tagihan'),
                                      color: const Color(0xFFF59E0B),
                                    ),
                                  ),
                                ),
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
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1F2937),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        // Hamburger Menu with Staggered Animation
                        AnimationLimiter(
                          child: Column(
                            children: [
                              AnimationConfiguration.staggeredList(
                                position: 0,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  verticalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: _HamburgerMenuItem(
                                      icon: Icons.assignment,
                                      title: AppStrings.krs,
                                      subtitle: 'Kelola Kartu Rencana Studi',
                                      onTap: () => context.go('/student/krs'),
                                      gradientColors: const [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 12.h),
                              AnimationConfiguration.staggeredList(
                                position: 1,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  verticalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: _HamburgerMenuItem(
                                      icon: Icons.calendar_today,
                                      title: AppStrings.jadwal,
                                      subtitle: 'Lihat Jadwal Kuliah',
                                      onTap: () => context.go('/student/jadwal'),
                                      gradientColors: const [Color(0xFF8B5CF6), Color(0xFFA855F7)],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 12.h),
                              AnimationConfiguration.staggeredList(
                                position: 2,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  verticalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: _HamburgerMenuItem(
                                      icon: Icons.grade,
                                      title: AppStrings.nilai,
                                      subtitle: 'Cek Nilai & Transkrip',
                                      onTap: () => context.go('/student/nilai'),
                                      gradientColors: const [Color(0xFF10B981), Color(0xFF059669)],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 12.h),
                              AnimationConfiguration.staggeredList(
                                position: 3,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  verticalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: _HamburgerMenuItem(
                                      icon: Icons.payment,
                                      title: AppStrings.tagihan,
                                      subtitle: 'Pembayaran & Tagihan',
                                      onTap: () => context.go('/student/tagihan'),
                                      gradientColors: const [Color(0xFFF59E0B), Color(0xFFD97706)],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 12.h),
                              AnimationConfiguration.staggeredList(
                                position: 4,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  verticalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: _HamburgerMenuItem(
                                      icon: Icons.newspaper,
                                      title: AppStrings.berita,
                                      subtitle: 'Berita & Pengumuman',
                                      onTap: () => context.go('/student/berita'),
                                      gradientColors: const [Color(0xFF06B6D4), Color(0xFF0891B2)],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 12.h),
                              AnimationConfiguration.staggeredList(
                                position: 5,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  verticalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: _HamburgerMenuItem(
                                      icon: Icons.check_circle,
                                      title: AppStrings.absensi,
                                      subtitle: 'Rekap Kehadiran',
                                      onTap: () => context.go('/student/absensi'),
                                      gradientColors: const [Color(0xFFEC4899), Color(0xFFDB2777)],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Add extra padding at bottom for floating navbar
                  SizedBox(height: 100.h),
                    ]),
                  ),
                ],
              );
                    },
                  );
                },
              );
            },
          );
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

// Hamburger Menu Item Widget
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
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.grey.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                // Icon with gradient background
                Container(
                  width: 56.w,
                  height: 56.w,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14.r),
                    boxShadow: [
                      BoxShadow(
                        color: gradientColors.first.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 28.sp,
                  ),
                ),
                SizedBox(width: 16.w),
                // Title and subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: const Color(0xFF6B7280),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Arrow icon
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: gradientColors.first.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 16.sp,
                    color: gradientColors.first,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
