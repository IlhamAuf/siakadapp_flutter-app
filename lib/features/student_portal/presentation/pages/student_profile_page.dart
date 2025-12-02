import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/gradient_card.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';

class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Profile Saya'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, authState) {
          String studentName = 'Mahasiswa';
          String email = '-';
          
          if (authState is AuthSuccess) {
            studentName = authState.user.namaLengkap;
            email = authState.user.email;
          }

          return BlocBuilder<MahasiswaBloc, MahasiswaState>(
            builder: (context, mahasiswaState) {
              final profile = mahasiswaState.mahasiswaProfile;
              
              return SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    // Profile Header Card
                    GradientCard(
                      gradientColors: const [Color(0xFF667eea), Color(0xFF764ba2)],
                      child: Column(
                        children: [
                          // Avatar
                          // Avatar with photo
                          Container(
                            width: 100.w,
                            height: 100.w,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                              image: (profile?.fotoUrl != null && profile!.fotoUrl!.isNotEmpty)
                                  ? DecorationImage(
                                      image: NetworkImage(
                                        'https://siakad.yusufsoftware.my.id${profile.fotoUrl}',
                                      ),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                            child: (profile?.fotoUrl == null || profile!.fotoUrl!.isEmpty)
                                ? Icon(
                                    Icons.person,
                                    size: 50.sp,
                                    color: Colors.white,
                                  )
                                : null,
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
                            'NIM: ${profile?.nim ?? '-'}',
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
                        _buildInfoRow(Icons.badge_outlined, 'NIM', profile?.nim ?? '-'),
                        _buildInfoRow(Icons.email_outlined, 'Email', profile?.email ?? email),
                        _buildInfoRow(Icons.phone_outlined, 'No. Telepon', profile?.noTelp ?? '-'),
                        _buildInfoRow(Icons.location_on_outlined, 'Alamat', profile?.alamat ?? '-'),
                      ],
                    ),

                    SizedBox(height: 16.h),

                    // Academic Info Section
                    _buildSectionCard(
                      title: 'Informasi Akademik',
                      children: [
                        _buildInfoRow(Icons.school_outlined, 'Program Studi', profile?.namaProdi ?? '-'),
                        _buildInfoRow(Icons.calendar_today_outlined, 'Angkatan', profile?.angkatan.toString() ?? '-'),
                        _buildInfoRow(Icons.verified_outlined, 'Status', profile?.statusMahasiswa ?? '-'),
                        _buildInfoRow(Icons.analytics_outlined, 'IPK', profile?.ipkKumulatif?.toString() ?? '0.0'),
                        _buildInfoRow(Icons.book_outlined, 'Total SKS', '${profile?.totalSksLulus ?? 0} SKS'),
                        _buildInfoRow(Icons.person_add_outlined, 'Dosen Wali', profile?.namaDosenPa ?? '-'),
                      ],
                    ),

                    SizedBox(height: 32.h),
                  ],
                ),
              );
            },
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
