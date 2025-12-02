import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/gradient_card.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          String studentName = 'Mahasiswa';
          String email = '-';
          
          if (state is AuthSuccess) {
            studentName = state.user.namaLengkap;
            email = state.user.email;
          }

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                title: const Text('Profile Saya'),
                backgroundColor: Colors.white,
                foregroundColor: Colors.black87,
                elevation: 0,
                floating: true,
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      // Profile Header Card
                      GradientCard(
                        gradientColors: const [Color(0xFF667eea), Color(0xFF764ba2)],
                        child: Column(
                          children: [
                            // Avatar
                            Container(
                              width: 100.w,
                              height: 100.w,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 3),
                              ),
                              child: Icon(
                                Icons.person,
                                size: 50.sp,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              studentName,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              'NIM: 12345678', // TODO: From API
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 16.sp,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            // Edit Button
                            ElevatedButton.icon(
                              onPressed: () => context.go('/student/profile/edit'),
                              icon: const Icon(Icons.edit, size: 18),
                              label: const Text('Edit Profile'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF667eea),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24.w,
                                  vertical: 12.h,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 24.h),

                      // Personal Info Section
                      _buildSectionCard(
                        title: 'Informasi Pribadi',
                        children: [
                          _buildInfoRow(Icons.person_outline, 'Nama Lengkap', studentName),
                          _buildInfoRow(Icons.badge_outlined, 'NIM', '12345678'),
                          _buildInfoRow(Icons.email_outlined, 'Email', email),
                          _buildInfoRow(Icons.phone_outlined, 'No. Telepon', '081234567890'),
                          _buildInfoRow(Icons.location_on_outlined, 'Alamat', 'Jl. Contoh No. 123, Jakarta'),
                        ],
                      ),

                      SizedBox(height: 16.h),

                      // Academic Info Section
                      _buildSectionCard(
                        title: 'Informasi Akademik',
                        children: [
                          _buildInfoRow(Icons.school_outlined, 'Program Studi', 'Teknik Informatika'),
                          _buildInfoRow(Icons.calendar_today_outlined, 'Angkatan', '2020'),
                          _buildInfoRow(Icons.verified_outlined, 'Status', 'Aktif'),
                          _buildInfoRow(Icons.analytics_outlined, 'IPK', '3.85'),
                          _buildInfoRow(Icons.book_outlined, 'Total SKS', '48 SKS'),
                          _buildInfoRow(Icons.person_add_outlined, 'Dosen Wali', 'Dr. Ahmad Hidayat'),
                        ],
                      ),

                      SizedBox(height: 100.h), // Space for bottom nav
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 16.h),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: const Color(0xFF667eea).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 20.sp,
              color: const Color(0xFF667eea),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
