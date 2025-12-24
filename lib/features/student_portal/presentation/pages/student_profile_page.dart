import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';
import '../../../nilai/presentation/bloc/nilai_bloc.dart';
import '../../../nilai/presentation/bloc/nilai_event.dart';
import '../../../nilai/presentation/bloc/nilai_state.dart';

class StudentProfilePage extends StatefulWidget {
  const StudentProfilePage({super.key});

  @override
  State<StudentProfilePage> createState() => _StudentProfilePageState();
}

class _StudentProfilePageState extends State<StudentProfilePage> {
  @override
  void initState() {
    super.initState();
    // Fetch student profile data when page loads
    context.read<MahasiswaBloc>().add(LoadMahasiswaProfile());
    // Fetch transkrip data for accurate IPK and SKS
    context.read<NilaiBloc>().add(LoadTranskrip());
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
              
              return BlocBuilder<NilaiBloc, NilaiState>(
                builder: (context, nilaiState) {
                  // Get IPK and SKS from transkrip data (prioritized)
                  final transkrip = nilaiState.transkrip;
                  final ipk = transkrip?.ipk ?? profile?.ipkKumulatif ?? 0.0;
                  final totalSks = transkrip?.totalSksLulus ?? profile?.totalSksLulus ?? 0;

                  return CustomScrollView(
                slivers: [
                  // Modern App Bar with gradient
                  SliverAppBar(
                    expandedHeight: 280.h,
                    floating: false,
                    pinned: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    automaticallyImplyLeading: false,
                    actions: [
                      IconButton(
                        icon: Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.settings, color: isDarkMode ? Colors.white : Colors.black87),
                        ),
                        onPressed: () => context.push('/student/settings'),
                      ),
                      IconButton(
                        icon: Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.share_rounded, color: isDarkMode ? Colors.white : Colors.black87),
                        ),
                        onPressed: () {
                          // Calculate semester
                          int currentYear = DateTime.now().year;
                          int currentMonth = DateTime.now().month;
                          int angkatan = profile?.angkatan ?? currentYear;
                          
                          // Simple calculation: (Current Year - Angkatan) * 2
                          // If month > 6 (July onwards), it's odd semester (Ganjil), add 1
                          // If month <= 6, it's even semester (Genap) of previous academic year
                          
                          int semester = (currentYear - angkatan) * 2;
                          if (currentMonth > 6) {
                            semester += 1;
                          }
                          
                          // Ensure semester is at least 1
                          if (semester < 1) semester = 1;

                          context.push(
                            '/student/share-profile',
                            extra: {
                              'studentName': studentName,
                              'nim': profile?.nim ?? '-',
                              'ipk': ipk,
                              'totalSks': totalSks,
                              'prodi': profile?.namaProdi ?? '-',
                              'semester': semester,
                            },
                          );
                        },
                      ),
                      SizedBox(width: 8.w),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      background: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Gradient Background
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: isDarkMode
                                    ? [
                                        const Color(0xFF0F172A), // Slate 900
                                        const Color(0xFF1E40AF), // Blue 800
                                      ]
                                    : [
                                        const Color(0xFF6366F1),
                                        const Color(0xFF8B5CF6),
                                        const Color(0xFFA855F7),
                                      ],
                              ),
                            ),
                          ),
                          // Decorative circles
                          Positioned(
                            top: -50,
                            right: -50,
                            child: Container(
                              width: 200.w,
                              height: 200.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.white.withOpacity(0.1),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: -30,
                            left: -30,
                            child: Container(
                              width: 150.w,
                              height: 150.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.white.withOpacity(0.1),
                              ),
                            ),
                          ),
                          // Profile Content
                          Positioned(
                            bottom: 30.h,
                            left: 0,
                            right: 0,
                            child: Column(
                              children: [
                                // Avatar with border and shadow
                                Container(
                                  width: 110.w,
                                  height: 110.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isDarkMode ? Colors.white.withOpacity(0.2) : Colors.white,
                                      width: 4,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 20,
                                        offset: const Offset(0, 10),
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
                                            size: 40.sp,
                                            color: isDarkMode ? Colors.white : const Color(0xFF6366F1),
                                          )
                                        : null,
                                  ),
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  studentName,
                                  style: TextStyle(
                                    color: isDarkMode ? const Color(0xFFF1F5F9) : Colors.white,
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.bold,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.3),
                                        offset: const Offset(0, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 6.h),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 6.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Text(
                                    'NIM: ${profile?.nim ?? '-'}',
                                    style: TextStyle(
                                      color: isDarkMode ? const Color(0xFFF1F5F9) : Colors.white,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Content
                  SliverToBoxAdapter(
                    child: AnimationLimiter(
                      child: Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: AnimationConfiguration.toStaggeredList(
                            duration: const Duration(milliseconds: 375),
                            childAnimationBuilder: (widget) => SlideAnimation(
                              verticalOffset: 50.0,
                              child: FadeInAnimation(
                                child: widget,
                              ),
                            ),
                            children: [
                              // Statistics Cards
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.school_rounded,
                                      label: 'IPK',
                                      value: ipk.toStringAsFixed(2),
                                      color: const Color(0xFF10B981),
                                      gradient: LinearGradient(
                                        colors: isDarkMode
                                            ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
                                            : [const Color(0xFF10B981), const Color(0xFF059669)],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.book_rounded,
                                      label: 'Total SKS',
                                      value: '$totalSks',
                                      color: const Color(0xFFF59E0B),
                                      gradient: LinearGradient(
                                        colors: isDarkMode
                                            ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
                                            : [const Color(0xFFF59E0B), const Color(0xFFD97706)],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              
                              SizedBox(height: 12.w),
                              
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.calendar_today_rounded,
                                      label: 'Angkatan',
                                      value: profile?.angkatan.toString() ?? '-',
                                      color: const Color(0xFF6366F1),
                                      gradient: LinearGradient(
                                        colors: isDarkMode
                                            ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
                                            : [const Color(0xFF6366F1), const Color(0xFF4F46E5)],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.verified_rounded,
                                      label: 'Status',
                                      value: profile?.statusMahasiswa ?? '-',
                                      color: const Color(0xFFEC4899),
                                      gradient: LinearGradient(
                                        colors: isDarkMode
                                            ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
                                            : [const Color(0xFFEC4899), const Color(0xFFDB2777)],
                                      ),
                                      isSmallText: true,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 28.h),

                              // Edit Profile Button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: () => context.go('/student/profile/edit'),
                                  icon: const Icon(Icons.edit_rounded),
                                  label: const Text('Edit Profile'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: isDarkMode ? const Color(0xFF2B2A2A) : const Color(0xFF6366F1),
                                    foregroundColor: isDarkMode ? const Color(0xFFF1F5F9) : Colors.white,
                                    padding: EdgeInsets.symmetric(vertical: 16.h),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 0,
                                    side: isDarkMode ? BorderSide(color: Colors.white.withOpacity(0.1)) : null,
                                  ),
                                ),
                              ),

                              SizedBox(height: 28.h),

                              // Personal Information
                              _buildModernSectionHeader('Informasi Pribadi'),
                              SizedBox(height: 12.h),
                              _buildModernInfoCard([
                                _buildModernInfoRow(
                                  Icons.person_rounded,
                                  'Nama Lengkap',
                                  studentName,
                                  const Color(0xFF6366F1),
                                ),
                                _buildModernInfoRow(
                                  Icons.badge_rounded,
                                  'NIM',
                                  profile?.nim ?? '-',
                                  const Color(0xFF8B5CF6),
                                ),
                                _buildModernInfoRow(
                                  Icons.email_rounded,
                                  'Email',
                                  profile?.email ?? email,
                                  const Color(0xFF06B6D4),
                                ),
                                _buildModernInfoRow(
                                  Icons.phone_rounded,
                                  'No. Telepon',
                                  profile?.noTelp ?? '-',
                                  const Color(0xFF10B981),
                                ),
                                _buildModernInfoRow(
                                  Icons.location_on_rounded,
                                  'Alamat',
                                  profile?.alamat ?? '-',
                                  const Color(0xFFF59E0B),
                                  isLast: true,
                                ),
                              ]),

                              SizedBox(height: 24.h),

                              // Academic Information
                              _buildModernSectionHeader('Informasi Akademik'),
                              SizedBox(height: 12.h),
                              _buildModernInfoCard([
                                _buildModernInfoRow(
                                  Icons.school_rounded,
                                  'Program Studi',
                                  profile?.namaProdi ?? '-',
                                  const Color(0xFF6366F1),
                                ),
                                _buildModernInfoRow(
                                  Icons.calendar_today_rounded,
                                  'Angkatan',
                                  profile?.angkatan.toString() ?? '-',
                                  const Color(0xFF8B5CF6),
                                ),
                                _buildModernInfoRow(
                                  Icons.verified_rounded,
                                  'Status Mahasiswa',
                                  profile?.statusMahasiswa ?? '-',
                                  const Color(0xFFEC4899),
                                ),
                                _buildModernInfoRow(
                                  Icons.analytics_rounded,
                                  'IPK Kumulatif',
                                  ipk.toStringAsFixed(2),
                                  const Color(0xFF10B981),
                                ),
                                _buildModernInfoRow(
                                  Icons.book_rounded,
                                  'Total SKS Lulus',
                                  '$totalSks SKS',
                                  const Color(0xFFF59E0B),
                                ),
                                _buildModernInfoRow(
                                  Icons.person_add_rounded,
                                  'Dosen Pembimbing Akademik',
                                  profile?.namaDosenPa ?? '-',
                                  const Color(0xFF06B6D4),
                                  isLast: true,
                                ),
                              ]),

                              SizedBox(height: 40.h),

                              // Add extra padding at bottom for floating navbar
                              SizedBox(height: 100.h),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required Gradient gradient,
    bool isSmallText = false,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 20.sp,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmallText ? 14.sp : 20.sp,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildModernSectionHeader(String title) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Row(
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
          title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? const Color(0xFFF1F5F9) : const Color(0xFF1F2937),
          ),
        ),
      ],
    );
  }

  Widget _buildModernInfoCard(List<Widget> children) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark 
            ? const Color(0xFF2B2A2A) 
            : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDarkMode ? Border.all(color: Colors.white.withOpacity(0.1)) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildModernInfoRow(
    IconData icon,
    String label,
    String value,
    Color color, {
    bool isLast = false,
  }) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: Colors.grey.withOpacity(0.1),
                  width: 1,
                ),
              ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withOpacity(0.1),
                  color.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              size: 20.sp,
              color: color,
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
                    fontSize: 11.sp,
                    color: isDarkMode ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: isDarkMode ? const Color(0xFFF1F5F9) : const Color(0xFF1F2937),
                    fontWeight: FontWeight.w600,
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
