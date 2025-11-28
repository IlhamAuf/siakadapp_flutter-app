import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.dashboard),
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
            _buildMenuCard(
              context,
              icon: Icons.business,
              title: AppStrings.fakultas,
              onTap: () => context.go('/dashboard/fakultas'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.school,
              title: AppStrings.programStudi,
              onTap: () => context.go('/dashboard/program-studi'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.book,
              title: AppStrings.kurikulum,
              onTap: () => context.go('/dashboard/kurikulum'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.person,
              title: AppStrings.dosen,
              onTap: () => context.go('/dashboard/dosen'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.people,
              title: AppStrings.mahasiswa,
              onTap: () => context.go('/dashboard/mahasiswa'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.calendar_today,
              title: AppStrings.tahunAkademik,
              onTap: () => context.go('/dashboard/tahun-akademik'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.menu_book,
              title: AppStrings.mataKuliah,
              onTap: () => context.go('/dashboard/mata-kuliah'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.class_,
              title: AppStrings.kelas,
              onTap: () => context.go('/dashboard/kelas'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.assignment,
              title: AppStrings.krs,
              onTap: () => context.go('/dashboard/krs'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.payment,
              title: AppStrings.tagihan,
              onTap: () => context.go('/dashboard/tagihan'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.attach_money,
              title: AppStrings.pembayaran,
              onTap: () => context.go('/dashboard/pembayaran'),
            ),
            _buildMenuCard(
              context,
              icon: Icons.newspaper,
              title: AppStrings.berita,
              onTap: () => context.go('/dashboard/berita'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 48.sp,
              color: Theme.of(context).primaryColor,
            ),
            SizedBox(height: 12.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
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
