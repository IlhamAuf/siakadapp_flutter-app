import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../../absensi/presentation/bloc/absensi_bloc.dart';
import '../../../absensi/data/models/pertemuan_model.dart';
import '../../../../core/theme/app_colors.dart';

class StudentAbsensiPage extends StatelessWidget {
  const StudentAbsensiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<AbsensiBloc>()..add(const LoadAvailablePertemuan()),
      child: const _AbsensiPageContent(),
    );
  }
}

class _AbsensiPageContent extends StatefulWidget {
  const _AbsensiPageContent();

  @override
  State<_AbsensiPageContent> createState() => _AbsensiPageContentState();
}

class _AbsensiPageContentState extends State<_AbsensiPageContent> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    // Auto-refresh every 60 seconds
    _refreshTimer = Timer.periodic(const Duration(seconds: 60), (_) {
      if (mounted) {
        context.read<AbsensiBloc>().add(const LoadAvailablePertemuan());
      }
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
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
              context.read<AbsensiBloc>().add(const LoadAvailablePertemuan());
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<AbsensiBloc>().add(const LoadAvailablePertemuan());
          await Future.delayed(const Duration(seconds: 1));
        },
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            // Stats Card
            BlocBuilder<AbsensiBloc, AbsensiState>(
              builder: (context, state) {
                // Load stats on first load
                if (state is AbsensiInitial || state is AvailablePertemuanLoaded) {
                  Future.microtask(() {
                    if (mounted && state is! AbsensiStatsLoaded) {
                      context.read<AbsensiBloc>().add(const LoadAbsensiStats());
                    }
                  });
                }
                
                if (state is AbsensiStatsLoaded) {
                  return _AbsensiStatsCard(stats: state.stats);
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
                    'Pertemuan Tersedia',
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
            
            // Available Pertemuan List
            BlocBuilder<AbsensiBloc, AbsensiState>(
              builder: (context, state) {
                if (state is AbsensiLoading) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.w),
                      child: const CircularProgressIndicator(),
                    ),
                  );
                }

                if (state is AbsensiFailure) {
                  return Card(
                    color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(24.w),
                      child: Column(
                        children: [
                          Icon(Icons.error_outline, size: 48.sp, color: Colors.red),
                          SizedBox(height: 12.h),
                          Text(
                            state.message,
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

                if (state is AvailablePertemuanLoaded) {
                  // Debug logging
                  if (kDebugMode) {
                    print('=== ABSENSI DEBUG ===');
                    print('Total pertemuan: ${state.pertemuanList.length}');
                    print('Waktu sekarang: ${DateTime.now()}');
                    for (var p in state.pertemuanList) {
                      print('---');
                      print('Mata Kuliah: ${p.mataKuliah}');
                      print('Status: ${p.status}');
                      print('Can Attend: ${p.canAttend}');
                      print('Already Attended: ${p.alreadyAttended}');
                      print('Waktu Mulai: ${p.waktuMulai}');
                      print('Window Selesai: ${p.windowSelesai}');
                      print('Sisa Waktu: ${p.timeRemainingMinutes} menit');
                    }
                    print('===================');
                  }
                  
                  if (state.pertemuanList.isEmpty) {
                    final now = DateTime.now();
                    final timeStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
                    
                    return Card(
                      color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                      child: Padding(
                        padding: EdgeInsets.all(32.w),
                        child: Column(
                          children: [
                            Icon(
                              Icons.event_busy,
                              size: 64.sp,
                              color: isDark ? Colors.grey.shade600 : Colors.grey,
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'Tidak Ada Pertemuan Aktif',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Waktu sekarang: $timeStr WIB',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: isDark ? Colors.grey.shade500 : Colors.grey.shade500,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Belum ada pertemuan yang sedang berlangsung.\n\nKemungkinan:\n• Tidak ada jadwal hari ini\n• Di luar waktu absen\n• Pertemuan sudah selesai',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            TextButton.icon(
                              onPressed: () {
                                context.read<AbsensiBloc>().add(const LoadAvailablePertemuan());
                              },
                              icon: Icon(Icons.refresh, size: 18.sp),
                              label: const Text('Muat Ulang'),
                              style: TextButton.styleFrom(
                                foregroundColor: isDark ? Colors.blue.shade300 : Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: state.pertemuanList.map((pertemuan) {
                      return _PertemuanCard(pertemuan: pertemuan);
                    }).toList(),
                  );
                }

                // Default state
                return const SizedBox.shrink();
              },
            ),
            
            SizedBox(height: 100.h),
          ],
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

class _PertemuanCard extends StatelessWidget {
  final PertemuanModel pertemuan;

  const _PertemuanCard({required this.pertemuan});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isOngoing = pertemuan.status == 'Ongoing';
    final bool alreadyAttended = pertemuan.alreadyAttended;
    
    // Determine status message and color
    String statusMessage = '';
    Color statusColor = Colors.grey;
    IconData statusIcon = Icons.info_outline;
    
    if (alreadyAttended) {
      statusMessage = 'Sudah Absen';
      statusColor = Colors.green;
      statusIcon = Icons.check_circle;
    } else if (!pertemuan.canAttend) {
      if (pertemuan.status == 'Scheduled') {
        statusMessage = 'Belum Dimulai';
        statusColor = Colors.orange;
        statusIcon = Icons.schedule;
      } else if (pertemuan.status == 'Completed') {
        statusMessage = 'Sudah Selesai';
        statusColor = Colors.grey;
        statusIcon = Icons.event_available;
      } else {
        statusMessage = 'Di Luar Waktu Absen';
        statusColor = Colors.red;
        statusIcon = Icons.access_time;
      }
    } else if (isOngoing) {
      statusMessage = 'Sedang Berlangsung';
      statusColor = Colors.green;
      statusIcon = Icons.play_circle_outline;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isOngoing && pertemuan.canAttend
              ? (isDark ? Colors.green.shade700 : Colors.green.shade300)
              : (isDark ? Colors.white.withOpacity(0.1) : const Color(0xFFE5E7EB)),
          width: isOngoing && pertemuan.canAttend ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Status indicator with animation for ongoing
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 10.w,
                  height: 10.h,
                  decoration: BoxDecoration(
                    color: isOngoing && pertemuan.canAttend ? Colors.green : statusColor,
                    shape: BoxShape.circle,
                    boxShadow: isOngoing && pertemuan.canAttend
                        ? [
                            BoxShadow(
                              color: Colors.green.withOpacity(0.5),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pertemuan.mataKuliah,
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
                        '${pertemuan.kodeMk} • ${pertemuan.namaKelas}',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                // Status badge
                if (statusMessage.isNotEmpty)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: statusColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(statusIcon, color: statusColor, size: 14.sp),
                        SizedBox(width: 4.w),
                        Text(
                          statusMessage,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: statusColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            
            SizedBox(height: 12.h),
            
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.event, size: 14.sp, color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280)),
                      SizedBox(width: 6.w),
                      Text(
                        'Pertemuan ke-${pertemuan.pertemuanKe}',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF374151),
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.access_time, size: 14.sp, color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280)),
                      SizedBox(width: 6.w),
                      Text(
                        'Sisa ${pertemuan.timeRemainingMinutes} menit',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: pertemuan.timeRemainingMinutes < 15 
                              ? Colors.red 
                              : (isDark ? const Color(0xFFCBD5E1) : const Color(0xFF374151)),
                        ),
                      ),
                    ],
                  ),
                  if (kDebugMode) ...[
                    SizedBox(height: 8.h),
                    Divider(height: 1, color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300),
                    SizedBox(height: 8.h),
                    // Debug info
                    Row(
                      children: [
                        Icon(Icons.bug_report, size: 12.sp, color: Colors.orange),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: Text(
                            'Debug: Status=${pertemuan.status}, CanAttend=${pertemuan.canAttend}',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: Colors.orange,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(Icons.schedule, size: 12.sp, color: Colors.orange),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: Text(
                            'Mulai: ${pertemuan.waktuMulai} | Selesai: ${pertemuan.windowSelesai}',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: Colors.orange,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            
            if (pertemuan.canAttend && !alreadyAttended) ...[
              SizedBox(height: 12.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: Icon(Icons.camera_alt, size: 18.sp),
                  label: const Text('Absen Sekarang'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: isOngoing ? 4 : 2,
                  ),
                  onPressed: () {
                    context.push('/student/absensi/form', extra: pertemuan);
                  },
                ),
              ),
            ] else if (!alreadyAttended && !pertemuan.canAttend) ...[
              SizedBox(height: 12.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: statusColor.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(statusIcon, color: statusColor, size: 16.sp),
                    SizedBox(width: 8.w),
                    Text(
                      statusMessage,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}