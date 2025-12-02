import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../student_portal/presentation/widgets/quick_action_card.dart';
import '../../../student_portal/presentation/widgets/modern_menu_card.dart';

class DosenDashboardPage extends StatefulWidget {
  const DosenDashboardPage({super.key});

  @override
  State<DosenDashboardPage> createState() => _DosenDashboardPageState();
}

class _DosenDashboardPageState extends State<DosenDashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, authState) {
            // Get dosen info from auth state
            String dosenName = 'Dosen';
            
            if (authState is AuthSuccess) {
              dosenName = authState.user.namaLengkap;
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
                        'Halo! 👨‍🏫',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        dosenName,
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

                    // Profile Summary Card
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: _buildProfileSummaryCard(dosenName),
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
                                  icon: Icons.calendar_today,
                                  label: 'Jadwal',
                                  onTap: () => context.go('/dosen/jadwal'),
                                  color: const Color(0xFF667eea),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: QuickActionCard(
                                  icon: Icons.assignment,
                                  label: 'Tugas',
                                  onTap: () => context.go('/dosen/tugas'),
                                  color: const Color(0xFF5B86E5),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: QuickActionCard(
                                  icon: Icons.grade,
                                  label: 'Nilai',
                                  onTap: () => context.go('/dosen/nilai'),
                                  color: const Color(0xFF36D1DC),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Main Menu Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Menu',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          ModernMenuCard(
                            icon: Icons.school,
                            title: 'Perwalian',
                            subtitle: 'Persetujuan KRS Mahasiswa',
                            onTap: () => context.go('/dosen/perwalian'),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                            ),
                          ),
                          SizedBox(height: 12.h),
                          ModernMenuCard(
                            icon: Icons.people,
                            title: 'Mahasiswa',
                            subtitle: 'Daftar Mahasiswa',
                            onTap: () => context.go('/dosen/mahasiswa'),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF36D1DC), Color(0xFF5B86E5)],
                            ),
                          ),
                          SizedBox(height: 12.h),
                          ModernMenuCard(
                            icon: Icons.person,
                            title: 'Profile',
                            subtitle: 'Informasi Pribadi',
                            onTap: () => context.go('/dosen/profile'),
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF093FB), Color(0xFFF5576C)],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.h),
                  ]),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileSummaryCard(String dosenName) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF667eea).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60.w,
            height: 60.w,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Icon(
              Icons.person,
              size: 30.sp,
              color: Colors.white,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dosenName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Dosen',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => context.go('/dosen/profile'),
            icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Apakah Anda yakin ingin keluar?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                context.read<AuthBloc>().add(LogoutRequested());
                context.go('/login');
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}
