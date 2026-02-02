import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get_it/get_it.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';
import '../../../nilai/presentation/bloc/nilai_bloc.dart';
import '../../../nilai/presentation/bloc/nilai_event.dart';
import '../../../nilai/presentation/bloc/nilai_state.dart';
import '../../../jadwal/presentation/bloc/jadwal_bloc.dart';
import '../../../notifikasi/presentation/bloc/notifikasi_bloc.dart';
import '../../../notifikasi/domain/entities/notifikasi.dart';
import '../../../tugas/presentation/bloc/tugas_bloc.dart';
import '../../../berita/presentation/bloc/berita_bloc.dart';

import '../widgets/account_summary_card.dart';
import '../widgets/latest_news_card.dart';


import '../widgets/quick_action_card.dart';
import '../widgets/modern_menu_card.dart';
import '../widgets/combined_dashboard_card.dart';
import '../../../../core/widgets/bubble_click_indicator.dart';

class StudentDashboardPage extends StatefulWidget {
  const StudentDashboardPage({super.key});

  @override
  State<StudentDashboardPage> createState() => _StudentDashboardPageState();
}

class _StudentDashboardPageState extends State<StudentDashboardPage> {
  late TextEditingController _searchController;
  late FocusNode _searchFocusNode;
  bool _isSearching = false;
  bool _isSearchFieldVisible = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _searchController.addListener(_onSearchChanged);
    // Fetch student profile data when dashboard loads
    context.read<MahasiswaBloc>().add(LoadMahasiswaProfile());
    // Fetch transkrip data for accurate IPK and SKS
    context.read<NilaiBloc>().add(LoadTranskrip());
    // Fetch jadwal to get total enrolled courses
    context.read<JadwalBloc>().add(LoadJadwal());
    // Check for new notifications
    context.read<NotifikasiBloc>().add(CheckNewNotifications());
    // Load tugas for pending count
    context.read<TugasBloc>().add(const LoadStudentTugas());
    // Load latest news
    context.read<BeritaBloc>().add(const LoadBeritaList());
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text;
      _isSearching = _searchQuery.isNotEmpty;
    });
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 11) {
      return 'Selamat Pagi!';
    } else if (hour < 15) {
      return 'Selamat Siang!';
    } else if (hour < 18) {
      return 'Selamat Sore!';
    } else {
      return 'Selamat Malam!';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            // Get student info from auth state
            String studentName = 'Mahasiswa';
            String nim = '-';
            
            if (state is AuthSuccess) {
              studentName = state.user.namaLengkap;
              nim = '12345678'; // TODO: Fetch from mahasiswa profile
            }

            return BlocBuilder<MahasiswaBloc, MahasiswaState>(
              builder: (context, mahasiswaState) {
                final profile = mahasiswaState.mahasiswaProfile;

                return BlocBuilder<JadwalBloc, JadwalState>(
                  builder: (context, jadwalState) {
                    return BlocBuilder<NilaiBloc, NilaiState>(
                      builder: (context, nilaiState) {
                        // Get IPK and SKS from transkrip data
                        final transkrip = nilaiState.transkrip;
                        final ipk = transkrip?.ipk ?? profile?.ipkKumulatif ?? 0.0;
                        final totalSks = transkrip?.totalSksLulus ?? profile?.totalSksLulus ?? 0;

                        // Calculate realistic progress
                        double academicProgress = 0.0;
                        int gradedCourses = 0;
                        int totalCourses = 0;
                        
                        if (jadwalState.jadwalList.isNotEmpty) {
                          totalCourses = jadwalState.jadwalList.length;
                          final khs = nilaiState.khs;
                          if (khs != null && khs.nilaiList.isNotEmpty) {
                            gradedCourses = khs.nilaiList.where((nilai) => 
                              nilai.nilaiHuruf != null || nilai.nilaiAngka != null
                            ).length;
                          } else if (transkrip != null && transkrip.semesterList.isNotEmpty) {
                            final latestSemester = transkrip.semesterList.first;
                            gradedCourses = latestSemester.nilaiList.where((nilai) => 
                              nilai.nilaiHuruf != null || nilai.nilaiAngka != null
                            ).length;
                          }
                          academicProgress = totalCourses > 0 ? gradedCourses / totalCourses : 0.0;
                        }

                        final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

                        // Define menu items for search filtering
                        final menuItems = [
                          {'imagePath': 'assets/icons/ic_krs.png', 'label': 'KRS', 'route': '/student/krs', 'color': const Color(0xFF9C2CF3)},
                          {'imagePath': 'assets/icons/ic_jadwal.png', 'label': 'Jadwal', 'route': '/student/jadwal', 'color': const Color(0xFFF59E0B)},
                          {'imagePath': 'assets/icons/ic_nilai.png', 'label': 'Nilai', 'route': '/student/nilai', 'color': const Color(0xFF10B981)},
                          {'imagePath': 'assets/icons/ic_absen.png', 'label': 'Absensi', 'route': '/student/absensi', 'color': const Color(0xFF8B5CF6)},
                          {'imagePath': 'assets/icons/ic_tugas.png', 'label': 'Tugas', 'route': '/student/tugas', 'color': const Color(0xFFF43F5E)},
                          {'imagePath': 'assets/icons/ic_tagihan.png', 'label': 'Tagihan', 'route': '/student/tagihan', 'color': const Color(0xFF64748B)},
                          {'imagePath': 'assets/icons/ic_berita.png', 'label': 'Berita', 'route': '/student/berita', 'color': const Color(0xFF9C2CF3)},
                          {'imagePath': 'assets/icons/ic_info.png', 'label': 'Info', 'route': '/student/notifikasi', 'color': const Color(0xFF8B5CF6)},
                          {'icon': Icons.person_rounded, 'label': 'Profil', 'route': '/student/profile', 'color': const Color(0xFF9C2CF3)},
                        ];

                        return RepaintBoundary(
                          child: Container(
                            color: Theme.of(context).scaffoldBackgroundColor,
                            child: CustomScrollView(
                              physics: const BouncingScrollPhysics(),
                              slivers: [
                                // --- HEADER SECTION ---
                                SliverAppBar(
                                  expandedHeight: 60.h,
                                  floating: true,
                                  pinned: true,
                                  elevation: 0,
                                  scrolledUnderElevation: 0,
                                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                                  automaticallyImplyLeading: false,
                                  title: Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () => context.push('/student/profile'),
                                        child: Padding(
                                          padding: EdgeInsets.zero,
                                          child: Hero(
                                            tag: 'student_profile_photo',
                                            child: Container(
                                              width: 44.w,
                                              height: 44.w,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: const Color(0xFF9C2CF3).withOpacity(0.2),
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: CircleAvatar(
                                                backgroundColor: Colors.white,
                                                backgroundImage: (profile?.fotoUrl != null && profile!.fotoUrl!.isNotEmpty)
                                                    ? NetworkImage('https://siakad.yusufsoftware.my.id${profile.fotoUrl}')
                                                    : null,
                                                child: (profile?.fotoUrl == null || profile!.fotoUrl!.isEmpty)
                                                    ? Icon(Icons.person_rounded, size: 22.sp, color: const Color(0xFF9C2CF3))
                                                    : null,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: Padding(
                                          padding: EdgeInsets.zero,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                _getGreeting(),
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  color: const Color(0xFF94A3B8),
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.5,
                                                ),
                                              ),
                                              Text(
                                                studentName.split(' ')[0],
                                                style: TextStyle(
                                                  fontSize: 18.sp,
                                                  color: Theme.of(context).textTheme.displayLarge?.color,
                                                  fontWeight: FontWeight.w900,
                                                  letterSpacing: -0.8,
                                                  height: 1.1,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            if (_isSearchFieldVisible) {
                                              // Closing search
                                              _isSearchFieldVisible = false;
                                              _searchFocusNode.unfocus();
                                              _searchController.clear();
                                            } else {
                                              // Opening search
                                              _isSearchFieldVisible = true;
                                              Future.delayed(const Duration(milliseconds: 300), () {
                                                _searchFocusNode.requestFocus();
                                              });
                                            }
                                          });
                                        },
                                        icon: Container(
                                          width: 36.w,
                                          height: 36.w,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF9C2CF3).withOpacity(0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            _isSearchFieldVisible ? Icons.close_rounded : Icons.search_rounded,
                                            color: const Color(0xFF9C2CF3),
                                            size: 20.sp,
                                          ),
                                        ),
                                        splashRadius: 24,
                                      ),
                                      SizedBox(width: 8.w),
                                      BlocBuilder<NotifikasiBloc, NotifikasiState>(
                                        builder: (context, notifState) {
                                          return IconButton(
                                            onPressed: () => context.push('/student/notifikasi'),
                                            splashRadius: 24,
                                            icon: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                Container(
                                                  width: 36.w,
                                                  height: 36.w,
                                                  decoration: BoxDecoration(
                                                    gradient: const LinearGradient(
                                                      colors: [Color(0xFF9C2CF3), Color(0xFF3A49F9)],
                                                      begin: Alignment.topLeft,
                                                      end: Alignment.bottomRight,
                                                    ),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Icon(
                                                    Icons.notifications_rounded,
                                                    color: Colors.white,
                                                    size: 18.sp,
                                                  ),
                                                ),
                                                if (notifState.unreadCount > 0)
                                                  Positioned(
                                                    top: 4.h,
                                                    right: 4.w,
                                                    child: Container(
                                                      width: 8.w,
                                                      height: 8.w,
                                                      decoration: BoxDecoration(
                                                        color: const Color(0xFFF43F5E),
                                                        shape: BoxShape.circle,
                                                        border: Border.all(
                                                          color: isDarkMode ? const Color(0xFF121212) : Colors.white,
                                                          width: 1.5,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),

                                // --- CONTENT SLIVERS ---
                                SliverList(
                                  delegate: SliverChildListDelegate([
                                    SizedBox(height: 0.h),

                                    // 1. Organic Fluid Search Bar (Animated Reveal)
                                    AnimatedSize(
                                      duration: const Duration(milliseconds: 400),
                                      curve: Curves.easeInOutBack,
                                      alignment: Alignment.topCenter,
                                      child: _isSearchFieldVisible 
                                      ? Padding(
                                        padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 14.h),
                                        child: Container(
                                          height: 52.h,
                                          decoration: BoxDecoration(
                                            color: isDarkMode ? const Color(0xFF1E293B).withOpacity(0.7) : Colors.white.withOpacity(0.85),
                                            borderRadius: BorderRadius.circular(32.r),
                                            boxShadow: [
                                              BoxShadow(
                                                color: (isDarkMode ? Colors.black.withOpacity(0.3) : const Color(0xFF9C2CF3).withOpacity(0.06)),
                                                blurRadius: 20,
                                                offset: const Offset(0, 10),
                                              ),
                                            ],
                                          ),
                                          clipBehavior: Clip.antiAlias, // Fit the inner children to the curves
                                          child: TextField(
                                            controller: _searchController,
                                            focusNode: _searchFocusNode,
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: Theme.of(context).textTheme.bodyLarge?.color,
                                            ),
                                            decoration: InputDecoration(
                                              border: InputBorder.none,
                                              enabledBorder: InputBorder.none,
                                              focusedBorder: InputBorder.none,
                                              errorBorder: InputBorder.none,
                                              disabledBorder: InputBorder.none,
                                              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                                              hintText: 'Mau cari apa hari ini?',
                                              hintStyle: TextStyle(
                                                fontSize: 13.sp,
                                                color: const Color(0xFF94A3B8),
                                                fontWeight: FontWeight.w400,
                                              ),
                                              prefixIcon: Padding(
                                                padding: EdgeInsets.only(left: 6.w, right: 4.w),
                                                child: Container(
                                                  padding: EdgeInsets.all(8.w),
                                                  decoration: const BoxDecoration(
                                                    color: Colors.transparent,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Icon(
                                                    Icons.search_rounded,
                                                    color: const Color(0xFF9C2CF3).withOpacity(0.8),
                                                    size: 20.sp,
                                                  ),
                                                ),
                                              ),
                                              suffixIcon: Padding(
                                              padding: EdgeInsets.all(8.w),
                                              child: Container(
                                                width: 36.w,
                                                decoration: BoxDecoration(
                                                  gradient: const LinearGradient(
                                                    colors: [Color(0xFF9C2CF3), Color(0xFF3A49F9)],
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                  ),
                                                  borderRadius: BorderRadius.circular(18.r),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: const Color(0xFF9C2CF3).withOpacity(0.2),
                                                      blurRadius: 8,
                                                      offset: const Offset(0, 3),
                                                    ),
                                                  ],
                                                ),
                                                child: Icon(Icons.tune_rounded, color: Colors.white, size: 16.sp),
                                              ),
                                            ),
                                            ),
                                          ),
                                        ),
                                      ) : const SizedBox.shrink(),
                                    ),

                                    if (_isSearching) ...[
                                      SizedBox(height: 20.h),
                                      _buildSearchResults(context, menuItems),
                                    ] else ...[
                                      SizedBox(height: 8.h),

                                      // 2. Academic Summary
                                      CombinedDashboardCard(
                                        jadwalList: jadwalState.jadwalList,
                                        productivityTitle: totalCourses > 0 
                                            ? '$gradedCourses dari $totalCourses MK Selesai'
                                            : 'Cek Progressmu',
                                        productivitySubtitle: 'Progres Akademik',
                                        progress: academicProgress,
                                        onViewTask: () => context.go('/student/nilai'),
                                        onScheduleTap: () => context.go('/student/jadwal'),
                                        gradientColors: isDarkMode
                                            ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
                                            : [const Color(0xFF9C2CF3), const Color(0xFF3A49F9)],
                                      ),

                                      SizedBox(height: 12.h),

                                      // 3. Compact 4-Column Grid Menu (Tightened Spacing)
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 22.w),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Menu Navigasi',
                                              style: TextStyle(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w900,
                                                color: Theme.of(context).textTheme.displayLarge?.color,
                                                letterSpacing: -0.3,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Text(
                                                'Lainnya',
                                                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: const Color(0xFF9C2CF3)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                                        child: GridView.count(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap: true,
                                          physics: const NeverScrollableScrollPhysics(),
                                          crossAxisCount: 4,
                                          mainAxisSpacing: 0,
                                          crossAxisSpacing: 0,
                                          childAspectRatio: 1.15,
                                          children: [
                                            QuickActionCard(
                                              imagePath: 'assets/icons/ic_krs.png',
                                              label: 'KRS',
                                              onTap: () => context.push('/student/krs'),
                                              color: const Color(0xFF9C2CF3),
                                            ),
                                            QuickActionCard(
                                              imagePath: 'assets/icons/ic_jadwal.png',
                                              label: 'Jadwal',
                                              onTap: () => context.go('/student/jadwal'),
                                              color: const Color(0xFFF59E0B),
                                            ),
                                            QuickActionCard(
                                              imagePath: 'assets/icons/ic_nilai.png',
                                              label: 'Nilai',
                                              onTap: () => context.go('/student/nilai'),
                                              color: const Color(0xFF10B981),
                                            ),
                                            QuickActionCard(
                                              imagePath: 'assets/icons/ic_absen.png',
                                              label: 'Absensi',
                                              onTap: () => context.go('/student/absensi'),
                                              color: const Color(0xFF8B5CF6),
                                            ),
                                            BlocBuilder<TugasBloc, TugasState>(
                                              builder: (context, tugasState) {
                                                return QuickActionCard(
                                                  imagePath: 'assets/icons/ic_tugas.png',
                                                  label: 'Tugas',
                                                  onTap: () => context.push('/student/tugas'),
                                                  color: const Color(0xFFF43F5E),
                                                  badge: tugasState.pendingTugas,
                                                );
                                              },
                                            ),
                                            QuickActionCard(
                                              imagePath: 'assets/icons/ic_tagihan.png',
                                              label: 'Tagihan',
                                              onTap: () => context.push('/student/tagihan'),
                                              color: const Color(0xFF64748B),
                                            ),
                                            QuickActionCard(
                                              imagePath: 'assets/icons/ic_berita.png',
                                              label: 'Berita',
                                              onTap: () => context.push('/student/berita'),
                                              color: const Color(0xFF9C2CF3),
                                            ),
                                            QuickActionCard(
                                              imagePath: 'assets/icons/ic_info.png',
                                              label: 'Info',
                                              onTap: () => context.push('/student/notifikasi'),
                                              color: const Color(0xFF8B5CF6),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // 4. Update Akademik (Banner removed)
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 22.w),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Kabar Kampus',
                                              style: TextStyle(
                                                fontSize: 14.sp, 
                                                fontWeight: FontWeight.w900, 
                                                color: Theme.of(context).textTheme.displayLarge?.color,
                                                letterSpacing: -0.3,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () => context.push('/student/berita'),
                                              child: Text('Arsip Berita', style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold, color: const Color(0xFF9C2CF3))),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 12.h),
                                      BlocBuilder<BeritaBloc, BeritaState>(
                                        builder: (context, beritaState) {
                                          final latestNews = beritaState.beritaList.where((b) => b.isPublished).toList();
                                          return latestNews.isNotEmpty ? LatestNewsCard(latestNews: latestNews) : const SizedBox.shrink();
                                        },
                                      ),
                                    ],

                                    SizedBox(height: 120.h),
                                  ]),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        ),
      );
  }

  Widget _buildSearchResults(BuildContext context, List<Map<String, dynamic>> menuItems) {
    final filteredMenus = menuItems.where((m) => m['label'].toString().toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('HASIL PENCARIAN', style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w800, color: const Color(0xFF64748B), letterSpacing: 1)),
          SizedBox(height: 16.h),
          if (filteredMenus.isEmpty)
            Center(child: Text('Tidak ada hasil untuk "$_searchQuery"', style: TextStyle(color: const Color(0xFF94A3B8), fontSize: 13.sp)))
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10.h,
                crossAxisSpacing: 24.w,
                childAspectRatio: 0.9,
              ),
              itemCount: filteredMenus.length,
              itemBuilder: (context, index) {
                final item = filteredMenus[index];
                return QuickActionCard(
                  icon: item['icon'] as IconData?,
                  imagePath: item['imagePath'] as String?,
                  label: item['label'] as String,
                  onTap: () => context.push(item['route'] as String),
                  color: item['color'] as Color,
                );
              },
            ),
        ],
      ),
    );
  }

  void _showNewNotificationPopup(BuildContext context, Notifikasi notifikasi) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.newspaper, color: Colors.white, size: 20.sp),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Berita Baru!',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
                  ),
                  Text(
                    notifikasi.judul,
                    style: TextStyle(fontSize: 11.sp),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF9C2CF3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        margin: EdgeInsets.all(16.w),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'LIHAT',
          textColor: Colors.white,
          onPressed: () {
            final String currentLocation = GoRouterState.of(context).matchedLocation;
            if (currentLocation != '/student/notifikasi') {
              context.push('/student/notifikasi');
            }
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
        child: BubbleClickIndicator(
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
      ),
    );
  }
}
