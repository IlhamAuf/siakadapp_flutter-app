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
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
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

          return CustomScrollView(
            slivers: [
              // App Bar with Greeting
              SliverAppBar(
                expandedHeight: 70.h,
                floating: true,
                backgroundColor: const Color(0xFFF5F7FA),
                elevation: 0,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hai! 👋',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF718096),
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Text(
                      studentName,
                      style: TextStyle(
                        fontSize: 18.sp,
                        color: const Color(0xFF2D3748),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                actions: [
                  IconButton(
                    icon: Icon(Icons.notifications_outlined, 
                      color: const Color(0xFF5B86E5),
                      size: 24.sp,
                    ),
                    onPressed: () {
                      // TODO: Navigate to notifications
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.logout, 
                      color: const Color(0xFF5B86E5),
                      size: 24.sp,
                    ),
                    onPressed: () => _showLogoutDialog(context),
                  ),
                ],
              ),

              // Content
              SliverList(
                delegate: SliverChildListDelegate([
                  SizedBox(height: 16.h),

                    // Account Summary Card
                    AccountSummaryCard(
                      studentName: studentName,
                      nim: nim,
                      ipk: 3.85, // TODO: Fetch from API
                      totalSks: 48, // TODO: Fetch from API
                      status: 'Aktif', // TODO: Fetch from API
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
                        Text(
                          "Jadwal Hari Ini",
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2D3748),
                          ),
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
                                      colors: [Color(0xFF667eea), Color(0xFF5B86E5)],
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
                        Text(
                          'Akses Cepat',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2D3748),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Row(
                          children: [
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.assignment,
                                label: 'KRS',
                                onTap: () => context.go('/student/krs'),
                                color: const Color(0xFF667eea),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.calendar_today,
                                label: 'Jadwal',
                                onTap: () => context.go('/student/jadwal'),
                                color: const Color(0xFF5B86E5),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.grade,
                                label: 'Nilai',
                                onTap: () => context.go('/student/nilai'),
                                color: const Color(0xFF36D1DC),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.payment,
                                label: 'Tagihan',
                                onTap: () => context.go('/student/tagihan'),
                                color: const Color(0xFF4FC3F7),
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
                        Text(
                          'Semua Fitur',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2D3748),
                          ),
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
                              color: const Color(0xFF667eea),
                            ),
                            ModernMenuCard(
                              icon: Icons.calendar_today,
                              title: AppStrings.jadwal,
                              onTap: () => context.go('/student/jadwal'),
                              color: const Color(0xFF5B86E5),
                            ),
                            ModernMenuCard(
                              icon: Icons.grade,
                              title: AppStrings.nilai,
                              onTap: () => context.go('/student/nilai'),
                              color: const Color(0xFF36D1DC),
                            ),
                            ModernMenuCard(
                              icon: Icons.payment,
                              title: AppStrings.tagihan,
                              onTap: () => context.go('/student/tagihan'),
                              color: const Color(0xFF4FC3F7),
                            ),
                            ModernMenuCard(
                              icon: Icons.newspaper,
                              title: AppStrings.berita,
                              onTap: () => context.go('/student/berita'),
                              color: const Color(0xFF4ECDC4),
                            ),
                            ModernMenuCard(
                              icon: Icons.check_circle,
                              title: AppStrings.absensi,
                              onTap: () => context.go('/student/absensi'),
                              color: const Color(0xFFFFBE0B),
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
