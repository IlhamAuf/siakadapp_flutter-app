import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../student_portal/presentation/widgets/quick_action_card.dart';


class DosenDashboardPage extends StatefulWidget {
  const DosenDashboardPage({super.key});

  @override
  State<DosenDashboardPage> createState() => _DosenDashboardPageState();
}

class _DosenDashboardPageState extends State<DosenDashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, authState) {
          // Get dosen info from auth state
          String dosenName = 'Dosen';
          String nip = '-';
          
          if (authState is AuthSuccess) {
            dosenName = authState.user.namaLengkap;
            // TODO: Get NIP from dosen profile
          }

          return RepaintBoundary(
            child: CustomScrollView(
              slivers: [
                // Clean Minimalist Header
                SliverAppBar(
                  expandedHeight: 100.h,
                  floating: false,
                  pinned: true,
                  automaticallyImplyLeading: false,
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: EdgeInsets.only(left: 20.w, bottom: 16.h),
                    title: Row(
                      children: [
                        // Profile Photo
                        Container(
                          width: 40.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF6366F1).withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.person,
                              size: 18.sp,
                              color: const Color(0xFF6366F1),
                            ),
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
                                'Hallo, Dosen 👨‍🏫',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Theme.of(context).textTheme.bodyMedium?.color,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  dosenName,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Theme.of(context).textTheme.displayLarge?.color,
                                    fontWeight: FontWeight.bold,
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
                    Container(
                      margin: EdgeInsets.only(right: 16.w, top: 8.h, bottom: 8.h),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.notifications_outlined,
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                          size: 20.sp,
                        ),
                        onPressed: () {
                          // TODO: Navigate to notifications
                        },
                      ),
                    ),
                  ],
                ),

                // Content
                SliverList(
                  delegate: SliverChildListDelegate([
                    SizedBox(height: 16.h),

                    // Account Summary Card
                    AnimationConfiguration.synchronized(
                      duration: const Duration(milliseconds: 375),
                      child: SlideAnimation(
                        verticalOffset: 50.0,
                        child: FadeInAnimation(
                          child: _DosenSummaryCard(
                            dosenName: dosenName,
                            nip: nip,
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
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).textTheme.displayLarge?.color,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          Row(
                            children: [
                              Expanded(
                                child: QuickActionCard(
                                  icon: Icons.calendar_today,
                                  label: 'Jadwal',
                                  onTap: () => context.go('/dosen/jadwal'),
                                  color: const Color(0xFF6366F1),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: QuickActionCard(
                                  icon: Icons.assignment,
                                  label: 'Tugas',
                                  onTap: () => context.go('/dosen/tugas'),
                                  color: const Color(0xFF8B5CF6),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: QuickActionCard(
                                  icon: Icons.grade,
                                  label: 'Nilai',
                                  onTap: () => context.go('/dosen/nilai'),
                                  color: const Color(0xFF10B981),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: QuickActionCard(
                                  icon: Icons.people,
                                  label: 'Mahasiswa',
                                  onTap: () => context.go('/dosen/mahasiswa'),
                                  color: const Color(0xFFF59E0B),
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
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).textTheme.displayLarge?.color,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          AnimationLimiter(
                            child: Column(
                              children: [
                                _HamburgerMenuItem(
                                  icon: Icons.school,
                                  title: 'Perwalian',
                                  subtitle: 'Persetujuan KRS Mahasiswa',
                                  onTap: () => context.go('/dosen/perwalian'),
                                  gradientColors: const [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                ),
                                SizedBox(height: 12.h),
                                _HamburgerMenuItem(
                                  icon: Icons.people,
                                  title: 'Daftar Mahasiswa',
                                  subtitle: 'Kelola Data Mahasiswa',
                                  onTap: () => context.go('/dosen/mahasiswa'),
                                  gradientColors: const [Color(0xFF8B5CF6), Color(0xFFA855F7)],
                                ),
                                SizedBox(height: 12.h),
                                _HamburgerMenuItem(
                                  icon: Icons.calendar_month,
                                  title: 'Jadwal Mengajar',
                                  subtitle: 'Lihat Jadwal Kuliah',
                                  onTap: () => context.go('/dosen/jadwal'),
                                  gradientColors: const [Color(0xFF10B981), Color(0xFF059669)],
                                ),
                                SizedBox(height: 12.h),
                                _HamburgerMenuItem(
                                  icon: Icons.person,
                                  title: 'Profile',
                                  subtitle: 'Informasi Pribadi',
                                  onTap: () => context.go('/dosen/profile'),
                                  gradientColors: const [Color(0xFFF59E0B), Color(0xFFD97706)],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 100.h),
                  ]),
                ),
              ],
            ),
          );
        },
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

// Dosen Summary Card Widget
class _DosenSummaryCard extends StatelessWidget {
  final String dosenName;
  final String nip;

  const _DosenSummaryCard({
    required this.dosenName,
    required this.nip,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final List<Color> gradientColors = isDarkMode
        ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
        : [const Color(0xFF9C2CF3), const Color(0xFF3A49F9)];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: gradientColors[1].withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.go('/dosen/profile'),
          borderRadius: BorderRadius.circular(30.r),
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 24.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Informasi Dosen',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Text(
                  dosenName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'NIP: $nip',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoItem('Status', 'Aktif'),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: _buildInfoItem('Role', 'Dosen'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 11.sp,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// Hamburger Menu Item Widget - Clean List Style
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
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2B2A2A) : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withOpacity(0.2)
                : const Color(0xFF64748B).withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                // Icon with subtle background
                Container(
                  width: 48.w,
                  height: 48.w,
                  decoration: BoxDecoration(
                    color: gradientColors.first.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    icon,
                    color: gradientColors.first,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 14.w),
                // Title and subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.displayLarge?.color,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Arrow icon
                Icon(
                  Icons.more_vert,
                  size: 18.sp,
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
