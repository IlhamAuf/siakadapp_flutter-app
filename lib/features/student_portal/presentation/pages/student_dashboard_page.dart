import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';
import '../widgets/account_summary_card.dart';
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
          builder: (context, authState) {
            // Get student info from auth state
            String studentName = 'Mahasiswa';
            
            if (authState is AuthSuccess) {
              studentName = authState.user.namaLengkap;
            }

            return CustomScrollView(
              slivers: [
                // App Bar
                SliverAppBar(
                  expandedHeight: 60.h,
                  floating: true,
                  backgroundColor: Colors.white,
                  elevation: 0,
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Halo! 👋',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        studentName,
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined, color: Colors.black87),
                      onPressed: () {
                        // TODO: Navigate to notifications
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.logout, color: Colors.black87),
                      onPressed: () => _showLogoutDialog(context),
                    ),
                  ],
                ),

                // Content
                SliverList(
                  delegate: SliverChildListDelegate([
                    SizedBox(height: 16.h),

                    // Account Summary Card with Real Data
                    BlocBuilder<MahasiswaBloc, MahasiswaState>(
                      builder: (context, mahasiswaState) {
                        final profile = mahasiswaState.mahasiswaProfile;
                        final isLoading = mahasiswaState.status == MahasiswaStatus.loading;

                        return AccountSummaryCard(
                          studentName: studentName,
                          nim: profile?.nim ?? '-',
                          ipk: profile?.ipkKumulatif ?? 0.0,
                          totalSks: profile?.totalSksLulus ?? 0,
                          status: profile?.statusMahasiswa ?? 'Aktif',
                          onProfileTap: () => context.go('/student/profile'),
                        );
                      },
                    ),

                    SizedBox(height: 24.h),

                    // Quick Actions Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Aksi Cepat',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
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
                                  color: const Color(0xFFFF6B6B),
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
                              color: Colors.black87,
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
                                color: const Color(0xFFFF6B6B),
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

                    SizedBox(height: 32.h),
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
        title: const Text(AppStrings.logout),
        content: const Text(AppStrings.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<AuthBloc>().add(LogoutRequested());
              context.go('/login');
            },
            child: const Text(AppStrings.logout),
          ),
        ],
      ),
    );
  }
}
