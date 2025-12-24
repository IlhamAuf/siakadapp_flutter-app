import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../../jadwal/presentation/bloc/jadwal_bloc.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../absensi/presentation/bloc/absensi_bloc.dart';
import '../../../../core/theme/app_colors.dart';

class StudentAbsensiPage extends StatelessWidget {
  const StudentAbsensiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GetIt.I<JadwalBloc>()..add(const LoadJadwal()),
        ),
        BlocProvider(
          create: (context) => GetIt.I<AbsensiBloc>(),
        ),
      ],
      child: const _AbsensiPageContent(),
    );
  }
}

class _AbsensiPageContent extends StatelessWidget {
  const _AbsensiPageContent();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocListener<JadwalBloc, JadwalState>(
      listener: (context, state) {
        if (state.status == JadwalStatus.success && state.jadwalList.isNotEmpty) {
           context.read<AbsensiBloc>().add(const LoadAbsensiStats());
        } else if (state.status == JadwalStatus.success && state.jadwalList.isEmpty) {
           context.read<AbsensiBloc>().add(const LoadAbsensiStats());
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: Text(
            'Absensi',
            style: TextStyle(
              color: Theme.of(context).textTheme.displayLarge?.color,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: Theme.of(context).textTheme.displayLarge?.color,
            ),
            onPressed: () => context.pop(),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.refresh, color: isDark ? Colors.blue.shade300 : Colors.blue),
              onPressed: () {
                context.read<JadwalBloc>().add(const LoadJadwal());
              },
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            context.read<JadwalBloc>().add(const LoadJadwal());
            await Future.delayed(const Duration(seconds: 1));
          },
          child: ListView(
            padding: EdgeInsets.all(16.w),
            children: [
              // Stats Card
              BlocBuilder<AbsensiBloc, AbsensiState>(
                builder: (context, state) {
                  if (state is AbsensiStatsLoaded) {
                    return _AbsensiStatsCard(stats: state.stats);
                  }
                  if (state is AbsensiFailure) {
                    return Card(
                      color: isDark ? Colors.red.withOpacity(0.1) : Colors.red.shade50,
                      child: Padding(
                        padding: EdgeInsets.all(16.w),
                        child: Text(
                          state.message,
                          style: TextStyle(
                            color: isDark ? Colors.red.shade300 : Colors.red,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    );
                  }
                  return Card(
                    color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(32.w),
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                  );
                },
              ),
              
              SizedBox(height: 20.h),
              
              // Section Header
              Row(
                children: [
                  Container(
                    width: 4.w,
                    height: 24.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isDark 
                            ? [const Color(0xFF38BDF8), const Color(0xFF818CF8)]
                            : [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      'Daftar Mata Kuliah (Jadwal)',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : const Color(0xFF1F2937),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 16.h),
              
              BlocBuilder<JadwalBloc, JadwalState>(
                builder: (context, state) {
                  if (state.status == JadwalStatus.loading) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.w),
                        child: const CircularProgressIndicator(),
                      ),
                    );
                  }

                  if (state.status == JadwalStatus.failure) {
                    return Card(
                      color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                      child: Padding(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          children: [
                            Icon(Icons.error_outline, size: 48.sp, color: Colors.red),
                            SizedBox(height: 12.h),
                            Text(
                              state.message ?? 'Gagal memuat jadwal',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isDark ? Colors.red.shade300 : Colors.red,
                                fontSize: 14.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (state.jadwalList.isEmpty) {
                    return Card(
                      color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                      child: Padding(
                        padding: EdgeInsets.all(32.w),
                        child: Column(
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 64.sp,
                              color: isDark ? Colors.grey.shade600 : Colors.grey,
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'Belum Ada Jadwal',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: state.jadwalList.map((jadwal) {
                      return _CourseAbsensiCard(jadwal: jadwal);
                    }).toList(),
                  );
                },
              ),
              
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _AbsensiStatsCard extends StatelessWidget {
  final dynamic stats;

  const _AbsensiStatsCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
              : [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.black : const Color(0xFF6366F1)).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.pie_chart_rounded,
                    color: Colors.white,
                    size: 28.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Statistik Kehadiran',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '${stats.persentaseKehadiran.toStringAsFixed(1)}%',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 20.h),
            
            Row(
              children: [
                Expanded(
                  child: _StatItem(
                    label: 'Total',
                    value: stats.totalAbsensi.toString(),
                    color: Colors.white,
                  ),
                ),
                Expanded(
                  child: _StatItem(
                    label: 'Hadir',
                    value: stats.totalHadir.toString(),
                    color: const Color(0xFF10B981),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12.h),
            
            Row(
              children: [
                Expanded(
                  child: _StatItem(
                    label: 'Izin',
                    value: stats.totalIzin.toString(),
                    color: const Color(0xFF3B82F6),
                  ),
                ),
                Expanded(
                  child: _StatItem(
                    label: 'Sakit',
                    value: stats.totalSakit.toString(),
                    color: const Color(0xFFF59E0B),
                  ),
                ),
                Expanded(
                  child: _StatItem(
                    label: 'Alpha',
                    value: stats.totalAlpha.toString(),
                    color: const Color(0xFFEF4444),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatItem({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 11.sp,
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseAbsensiCard extends StatelessWidget {
  final JadwalModel jadwal;

  const _CourseAbsensiCard({required this.jadwal});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : const Color(0xFFE5E7EB),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            context.push('/student/absensi/detail/${jadwal.krsId}', extra: jadwal);
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isDark
                              ? [const Color(0xFF38BDF8), const Color(0xFF818CF8)]
                              : [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.class_outlined,
                        color: Colors.white,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            jadwal.mataKuliah,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : const Color(0xFF111827),
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            '${jadwal.kodeMk} • ${jadwal.namaKelas}',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16.sp,
                      color: isDark ? Colors.grey.shade600 : const Color(0xFF9CA3AF),
                    ),
                  ],
                ),
                
                SizedBox(height: 12.h),
                
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 14.sp,
                        color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                      ),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: Text(
                          jadwal.dosen,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF374151),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}