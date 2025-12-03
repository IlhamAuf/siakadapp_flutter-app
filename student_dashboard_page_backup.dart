import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';
import '../widgets/account_summary_card.dart';
import '../widgets/productivity_card.dart';
import '../widgets/schedule_card.dart';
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: BlocBuilder<AuthBloc, AuthState>(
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

              return CustomScrollView(
                slivers: [
                  // Modern Gradient Header
                  SliverAppBar(
                    expandedHeight: 120.h,
                    floating: false,
                    pinned: true,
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
                                  'Hai! 👋',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.white.withOpacity(0.9),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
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

                    // Account Summary Card
                    AccountSummaryCard(
                      studentName: studentName,
                      nim: profile?.nim ?? nim,
                      ipk: profile?.ipkKumulatif ?? 0.0,
                      totalSks: profile?.totalSksLulus ?? 0,
                      status: profile?.statusMahasiswa ?? 'Aktif',
                      onProfileTap: () => context.go('/student/profile'),
                    ),

                  SizedBox(height: 24.h),

                  // Productivity Card
                  ProductivityCard(
                    title: 'Semester ini berjalan lancar',
                    subtitle: 'Bagus! Progres akademik kamu',
                    progress: 0.80,
                    onViewTask: () => context.go('/student/nilai'),
                  ),

                  SizedBox(height: 28.h),

                  // Today's Schedule Section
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
                              "Jadwal Hari Ini",
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1F2937),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        
                        // Schedule Grid
                        Row(
                          children: [
                            Expanded(
                              child: ScheduleCard(
                                title: 'Kuliah',
                                subtitle: 'Pemrograman Web',
                                time: '07:00 - 08:00',
                                backgroundColor: const Color(0xFFFFF4E6),
                                icon: Icons.school,
                                onTap: () => context.go('/student/jadwal'),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: ScheduleCard(
                                title: 'Kuliah',
                                subtitle: 'Basis Data',
                                time: '09:00 - 10:00',
                                backgroundColor: const Color(0xFFFFF4E6),
                                icon: Icons.school,
                                onTap: () => context.go('/student/jadwal'),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        Row(
                          children: [
                            Expanded(
                              child: ScheduleCardWithIllustration(
                                title: 'Tugas Kelompok',
                                time: '11:00 - 12:00',
                                backgroundColor: const Color(0xFFFFF4E6),
                                onTap: () {},
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: InkWell(
                                onTap: () => context.go('/student/jadwal'),
                                borderRadius: BorderRadius.circular(16),
                                child: Container(
                                  padding: EdgeInsets.all(16.w),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Klik untuk',
                                        style: TextStyle(
                                          fontSize: 13.sp,
                                          color: Colors.white.withOpacity(0.9),
                                        ),
                                      ),
                                      Text(
                                        'lihat lebih',
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 8.h),
                                      Text(
                                        '+5 jadwal',
                                        style: TextStyle(
                                          fontSize: 11.sp,
                                          color: Colors.white.withOpacity(0.7),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 32.h),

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
                        SizedBox(height: 12.h),
                        Row(
                          children: [
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.assignment,
                                label: 'KRS',
                                onTap: () => context.go('/student/krs'),
                                color: const Color(0xFF6366F1),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.calendar_today,
                                label: 'Jadwal',
                                onTap: () => context.go('/student/jadwal'),
                                color: const Color(0xFF8B5CF6),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.grade,
                                label: 'Nilai',
                                onTap: () => context.go('/student/nilai'),
                                color: const Color(0xFF10B981),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.payment,
                                label: 'Tagihan',
                                onTap: () => context.go('/student/tagihan'),
                                color: const Color(0xFFF59E0B),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 32.h),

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
                        SizedBox(height: 12.h),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 16.w,
                          mainAxisSpacing: 16.h,
                          childAspectRatio: 1.1,
                          children: [
                            ModernMenuCard(
                              icon: Icons.assignment,
                              title: AppStrings.krs,
                              onTap: () => context.go('/student/krs'),
                              color: const Color(0xFF6366F1),
                            ),
                            ModernMenuCard(
                              icon: Icons.calendar_today,
                              title: AppStrings.jadwal,
                              onTap: () => context.go('/student/jadwal'),
                              color: const Color(0xFF8B5CF6),
                            ),
                            ModernMenuCard(
                              icon: Icons.grade,
                              title: AppStrings.nilai,
                              onTap: () => context.go('/student/nilai'),
                              color: const Color(0xFF10B981),
                            ),
                            ModernMenuCard(
                              icon: Icons.payment,
                              title: AppStrings.tagihan,
                              onTap: () => context.go('/student/tagihan'),
                              color: const Color(0xFFF59E0B),
                            ),
                            ModernMenuCard(
                              icon: Icons.newspaper,
                              title: AppStrings.berita,
                              onTap: () => context.go('/student/berita'),
                              color: const Color(0xFF06B6D4),
                            ),
                            ModernMenuCard(
                              icon: Icons.check_circle,
                              title: AppStrings.absensi,
                              onTap: () => context.go('/student/absensi'),
                              color: const Color(0xFFEC4899),
                            ),
                          ],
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
