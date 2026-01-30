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
  final List<Color>? gradientColors;

  const CombinedDashboardCard({
    super.key,
    required this.jadwalList,
    required this.productivityTitle,
    required this.productivitySubtitle,
    required this.progress,
    this.onViewTask,
    this.onScheduleTap,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final nearestJadwal = _findNearestJadwal();
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bool hasGradient = gradientColors != null && gradientColors!.isNotEmpty;
    
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: hasGradient ? null : (isDarkMode ? const Color(0xFF1E293B) : Colors.white),
        gradient: hasGradient 
            ? LinearGradient(
                colors: gradientColors!,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: hasGradient 
                ? (gradientColors!.last.withOpacity(0.3))
                : const Color(0xFF64748B).withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: hasGradient 
              ? Colors.white.withOpacity(0.1)
              : (isDarkMode ? Colors.white.withOpacity(0.05) : const Color(0xFFE2E8F0)),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Academic Progress Section
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            productivityTitle,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w800,
                              color: hasGradient ? Colors.white : (isDarkMode ? Colors.white : const Color(0xFF1E293B)),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            productivitySubtitle,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: hasGradient ? Colors.white.withOpacity(0.7) : const Color(0xFF64748B),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: hasGradient 
                            ? Colors.white.withOpacity(0.2)
                            : const Color(0xFF10B981).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Text(
                        '${(progress * 100).toInt()}%',
                        style: TextStyle(
                          color: hasGradient ? Colors.white : const Color(0xFF10B981),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                // Custom Progress Bar
                Stack(
                  children: [
                    Container(
                      height: 8.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: hasGradient 
                            ? Colors.white.withOpacity(0.2)
                            : (isDarkMode ? const Color(0xFF334155) : const Color(0xFFF1F5F9)),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: progress.clamp(0.0, 1.0),
                      child: Container(
                        height: 8.h,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: hasGradient
                                ? [Colors.white, Colors.white.withOpacity(0.7)]
                                : [const Color(0xFF10B981), const Color(0xFF34D399)],
                          ),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (!hasGradient)
            Divider(height: 1, color: isDarkMode ? Colors.white10 : const Color(0xFFF1F5F9))
          else
            SizedBox(height: 8.h),

          // 2. Nearest Schedule Section
          if (nearestJadwal != null)
            InkWell(
              onTap: onScheduleTap,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28.r)),
              child: Padding(
                padding: EdgeInsets.fromLTRB(24.w, 4.h, 24.w, 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: hasGradient 
                                ? Colors.white.withOpacity(0.15)
                                : const Color(0xFFF59E0B).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.schedule_rounded,
                            color: hasGradient ? Colors.white : const Color(0xFFF59E0B),
                            size: 16.sp,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          'JADWAL TERDEKAT',
                          style: TextStyle(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w800,
                            color: hasGradient ? Colors.white.withOpacity(0.7) : const Color(0xFF64748B),
                            letterSpacing: 1.0,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.arrow_right_alt_rounded,
                          color: hasGradient ? Colors.white.withOpacity(0.8) : const Color(0xFF94A3B8),
                          size: 20.sp,
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      nearestJadwal.mataKuliah,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                        color: hasGradient ? Colors.white : (isDarkMode ? Colors.white : const Color(0xFF1E293B)),
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Icon(Icons.location_on_rounded, color: hasGradient ? Colors.white.withOpacity(0.7) : const Color(0xFF64748B), size: 14.sp),
                        SizedBox(width: 4.w),
                        Text(
                          nearestJadwal.ruangan,
                          style: TextStyle(fontSize: 11.sp, color: hasGradient ? Colors.white.withOpacity(0.7) : const Color(0xFF64748B), fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16.w),
                        Icon(Icons.access_time_filled_rounded, color: hasGradient ? Colors.white.withOpacity(0.7) : const Color(0xFF64748B), size: 14.sp),
                        SizedBox(width: 4.w),
                        Text(
                          _formatJadwalTime(nearestJadwal),
                          style: TextStyle(fontSize: 11.sp, color: hasGradient ? Colors.white.withOpacity(0.7) : const Color(0xFF64748B), fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          else
            _buildEmptySchedule(context, hasGradient),
        ],
      ),
    );
  }

  Widget _buildEmptySchedule(BuildContext context, bool hasGradient) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 30.h),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.event_busy_rounded, color: hasGradient ? Colors.white.withOpacity(0.5) : const Color(0xFF94A3B8), size: 32.sp),
            SizedBox(height: 12.h),
            Text(
              'Tidak ada jadwal saat ini',
              style: TextStyle(
                color: hasGradient ? Colors.white.withOpacity(0.7) : const Color(0xFF64748B),
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Methods ---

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
