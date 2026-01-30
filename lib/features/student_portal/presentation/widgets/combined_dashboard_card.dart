import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../jadwal/data/models/jadwal_model.dart';

class CombinedDashboardCard extends StatelessWidget {
  final List<JadwalModel> jadwalList;
  final String productivityTitle;
  final String productivitySubtitle;
  final double progress;
  final VoidCallback? onViewTask;
  final VoidCallback? onScheduleTap;

  const CombinedDashboardCard({
    super.key,
    required this.jadwalList,
    required this.productivityTitle,
    required this.productivitySubtitle,
    required this.progress,
    this.onViewTask,
    this.onScheduleTap,
  });

  @override
  Widget build(BuildContext context) {
    final nearestJadwal = _findNearestJadwal();
    
    // Theme-aware gradient colors
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final List<Color> gradientColors = isDarkMode
        ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)] // Slate 900 to Blue 800
        : [const Color(0xFF3B82F6), const Color(0xFFEC4899)]; // Blue to pink (light mode)

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: Stack(
          children: [
            // Decorative Circles
            Positioned(
              top: -40,
              right: -40,
              child: Container(
                width: 150.w,
                height: 150.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.1),
                ),
              ),
            ),
            Positioned(
              bottom: -20,
              left: -20,
              child: Container(
                width: 100.w,
                height: 100.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.1),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- SCHEDULE SECTION ---
                  if (nearestJadwal != null) ...[
                    InkWell(
                      onTap: onScheduleTap,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8.w),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(10.r),
                                      ),
                                      child: Icon(
                                        Icons.access_time_filled,
                                        color: Colors.white,
                                        size: 18.sp,
                                      ),
                                    ),
                                    SizedBox(width: 12.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Jadwal Terdekat',
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.white.withOpacity(0.9),
                                              fontWeight: FontWeight.w500,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                _formatJadwalTime(nearestJadwal),
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              if (nearestJadwal.pertemuanKe != null) ...[
                                                SizedBox(width: 8.w),
                                                Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white.withOpacity(0.2),
                                                    borderRadius: BorderRadius.circular(12.r),
                                                  ),
                                                  child: Text(
                                                    'Ke-${nearestJadwal.pertemuanKe}',
                                                    style: TextStyle(
                                                      fontSize: 10.sp,
                                                      color: Colors.white,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Text(
                                  nearestJadwal.hari,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            nearestJadwal.mataKuliah,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 16.sp,
                                color: Colors.white.withOpacity(0.9),
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                nearestJadwal.ruangan,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ),
                              SizedBox(width: 16.w),
                              Icon(
                                Icons.person_outline,
                                size: 16.sp,
                                color: Colors.white.withOpacity(0.9),
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                child: Text(
                                  nearestJadwal.dosen,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Divider(color: Colors.white.withOpacity(0.2), height: 1),
                    SizedBox(height: 24.h),
                  ],

                  // --- PRODUCTIVITY SECTION ---
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              productivitySubtitle,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              productivityTitle,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                height: 1.3,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 16.h),
                            if (onViewTask != null)
                              ElevatedButton(
                                onPressed: onViewTask,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: const Color(0xFF3B82F6),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20.w,
                                    vertical: 12.h,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 0,
                                ),
                                child: Text(
                                  'Lihat Detail',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(width: 16.w),
                      // Circular Progress
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 80.w,
                            height: 80.w,
                            child: CircularProgressIndicator(
                              value: progress,
                              strokeWidth: 8,
                              backgroundColor: Colors.white.withOpacity(0.2),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                              strokeCap: StrokeCap.round,
                            ),
                          ),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Methods from NearestScheduleCard ---

  JadwalModel? _findNearestJadwal() {
    if (jadwalList.isEmpty) return null;

    final now = DateTime.now();
    final today = _getDayName(now.weekday);
    
    final sortedJadwal = List<JadwalModel>.from(jadwalList);
    sortedJadwal.sort((a, b) {
      final dayCompare = _getDayIndex(a.hari).compareTo(_getDayIndex(b.hari));
      if (dayCompare != 0) return dayCompare;
      return a.jamMulai.compareTo(b.jamMulai);
    });

    for (var jadwal in sortedJadwal) {
      if (jadwal.hari == today) {
        final startTime = _parseTime(jadwal.jamMulai);
        if (startTime.isAfter(now)) {
          return jadwal;
        }
      }
    }

    for (var jadwal in sortedJadwal) {
      if (_getDayIndex(jadwal.hari) > _getDayIndex(today)) {
        return jadwal;
      }
    }

    if (sortedJadwal.isNotEmpty) {
      return sortedJadwal.first;
    }

    return null;
  }

  String _formatJadwalTime(JadwalModel jadwal) {
    String formatSingleTime(String time) {
      try {
        if (time.contains('T')) {
          final dateTime = DateTime.parse(time);
          return DateFormat('HH:mm').format(dateTime);
        }
        final parts = time.split(':');
        if (parts.length >= 2) {
          return '${parts[0]}:${parts[1]}';
        }
        return time;
      } catch (e) {
        return time;
      }
    }

    return '${formatSingleTime(jadwal.jamMulai)} - ${formatSingleTime(jadwal.jamSelesai)}';
  }

  DateTime _parseTime(String timeStr) {
    final now = DateTime.now();
    try {
      if (timeStr.contains('T')) {
        return DateTime.parse(timeStr);
      }
      final parts = timeStr.split(':');
      if (parts.length < 2) return now;
      
      return DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(parts[0]),
        int.parse(parts[1]),
      );
    } catch (e) {
      return now;
    }
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case 1: return 'Senin';
      case 2: return 'Selasa';
      case 3: return 'Rabu';
      case 4: return 'Kamis';
      case 5: return 'Jumat';
      case 6: return 'Sabtu';
      case 7: return 'Minggu';
      default: return 'Senin';
    }
  }

  int _getDayIndex(String dayName) {
    switch (dayName.toLowerCase().trim()) {
      case 'senin': return 1;
      case 'selasa': return 2;
      case 'rabu': return 3;
      case 'kamis': return 4;
      case 'jumat': return 5;
      case 'sabtu': return 6;
      case 'minggu': return 7;
      default: return 8;
    }
  }
}
