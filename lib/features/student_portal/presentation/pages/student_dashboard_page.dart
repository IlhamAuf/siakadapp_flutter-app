import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../widgets/dashboard_menu_card.dart';

class StudentDashboardPage extends StatelessWidget {
  const StudentDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.studentDashboard),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              _showLogoutDialog(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          children: [
            DashboardMenuCard(
              icon: Icons.assignment,
              onTap: () => context.go('/student/krs'),
              title: AppStrings.krs,
            ),
            DashboardMenuCard(
              icon: Icons.calendar_today,
              onTap: () => context.go('/student/jadwal'),
              title: AppStrings.jadwal,
            ),
            DashboardMenuCard(
              icon: Icons.grade,
              onTap: () => context.go('/student/nilai'),
              title: AppStrings.nilai,
            ),
            DashboardMenuCard(
              icon: Icons.payment,
              onTap: () => context.go('/student/tagihan'),
              title: AppStrings.tagihan,
            ),
            DashboardMenuCard(
              icon: Icons.newspaper,
              onTap: () => context.go('/student/berita'),
              title: AppStrings.berita,
            ),
            DashboardMenuCard(
              icon: Icons.check_circle,
              onTap: () => context.go('/student/absensi'),
              title: AppStrings.absensi,
            ),
          ],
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
