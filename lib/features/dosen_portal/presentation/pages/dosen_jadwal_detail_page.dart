import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenJadwalDetailPage extends StatelessWidget {
  final dynamic jadwal;
  final dynamic kelas;

  const DosenJadwalDetailPage({
    Key? key,
    required this.jadwal,
    required this.kelas,
  }) : super(key: key);

  String _formatTime(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final hour = dateTime.hour.toString().padLeft(2, '0');
      final minute = dateTime.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } catch (e) {
      if (timestamp.contains(':') && timestamp.length <= 5) {
        return timestamp;
      }
      return timestamp;
    }
  }

  String _extractTime(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final hour = dateTime.hour.toString().padLeft(2, '0');
      final minute = dateTime.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } catch (e) {
      if (timestamp.contains(':') && timestamp.length <= 5) {
        return timestamp;
      }
      return '00:00';
    }
  }

  String _getDayName(DateTime date) {
    const days = ['Minggu', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];
    return days[date.weekday % 7];
  }

  bool _isScheduleTime(dynamic jadwal) {
    final now = DateTime.now();
    final dayName = _getDayName(now);
    
    if (jadwal.hari.trim().toLowerCase() != dayName.toLowerCase()) {
      return false;
    }

    try {
      final startParts = _extractTime(jadwal.jamMulai).split(':');
      final endParts = _extractTime(jadwal.jamSelesai).split(':');
      
      final startTime = DateTime(now.year, now.month, now.day, int.parse(startParts[0]), int.parse(startParts[1]));
      final endTime = DateTime(now.year, now.month, now.day, int.parse(endParts[0]), int.parse(endParts[1]));
      
      return now.isAfter(startTime) && now.isBefore(endTime);
    } catch (e) {
      return false;
    }
  }

  void _showStartMeetingDialog(BuildContext context) {
    final bloc = context.read<DosenPortalBloc>();
    final isCompleted = (bloc.state.completedMeetings ?? {}).containsKey(kelas.kelasId);
    
    if (isCompleted) {
      showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 28.sp),
              SizedBox(width: 12.w),
              const Text('Sudah Selesai'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Pertemuan untuk jadwal ini sudah selesai.', style: TextStyle(fontSize: 14.sp)),
              SizedBox(height: 8.h),
              Text('Tidak dapat memulai pertemuan lagi.', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
              ),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }
    
    final topikController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
        title: const Text('Mulai Pertemuan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Topik materi pertemuan (opsional):'),
            SizedBox(height: 16.h),
            TextField(
              controller: topikController,
              decoration: const InputDecoration(
                labelText: 'Topik Materi',
                border: OutlineInputBorder(),
                hintText: 'Contoh: Pengenalan OOP',
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final topik = topikController.text.trim();
              context.read<DosenPortalBloc>().add(
                StartMeeting(kelas.kelasId, topikMateri: topik.isEmpty ? null : topik),
              );
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Mulai'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Detail Jadwal',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<DosenPortalBloc, DosenState>(
        builder: (context, state) {
          final activePertemuan = (state.ongoingMeetings ?? {})[kelas.kelasId];
          final completedPertemuan = (state.completedMeetings ?? {})[kelas.kelasId];
          final isMeetingActive = activePertemuan != null;
          final isCompleted = completedPertemuan != null;
          final isTime = _isScheduleTime(jadwal);
          
          final pertemuanKe = activePertemuan?.pertemuanKe ?? completedPertemuan?.pertemuanKe;

          return SingleChildScrollView(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Card
                Container(
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kelas.mataKuliah?.namaMk ?? 'Mata Kuliah',
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        kelas.namaKelas,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                // Schedule Info Card
                Container(
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Informasi Jadwal',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.displayLarge?.color,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      _buildInfoRow(context, Icons.calendar_today, 'Hari', jadwal.hari, isDarkMode),
                      SizedBox(height: 12.h),
                      _buildInfoRow(context, Icons.access_time, 'Waktu', '${_formatTime(jadwal.jamMulai)} - ${_formatTime(jadwal.jamSelesai)}', isDarkMode),
                      SizedBox(height: 12.h),
                      _buildInfoRow(context, Icons.meeting_room, 'Ruangan', jadwal.ruangan, isDarkMode),
                      SizedBox(height: 12.h),
                      _buildInfoRow(context, Icons.person, 'Dosen', jadwal.dosen, isDarkMode),
                      SizedBox(height: 12.h),
                      _buildInfoRow(context, Icons.code, 'Kode MK', jadwal.kodeMk, isDarkMode),
                      if (pertemuanKe != null) ...[
                        SizedBox(height: 12.h),
                        _buildInfoRow(context, Icons.numbers, 'Pertemuan Ke', pertemuanKe.toString(), isDarkMode),
                      ],
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                // Status Card
                if (isMeetingActive || isCompleted)
                  Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      color: isMeetingActive 
                          ? const Color(0xFFFF6B6B).withOpacity(0.1)
                          : const Color(0xFF7CB342).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: isMeetingActive 
                            ? const Color(0xFFFF6B6B) 
                            : const Color(0xFF7CB342),
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isMeetingActive ? Icons.play_circle_filled : Icons.check_circle,
                          color: isMeetingActive ? const Color(0xFFFF6B6B) : const Color(0xFF7CB342),
                          size: 32.sp,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isMeetingActive ? 'Pertemuan Sedang Berlangsung' : 'Pertemuan Sudah Selesai',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: isMeetingActive ? const Color(0xFFFF6B6B) : const Color(0xFF7CB342),
                                ),
                              ),
                              if (isMeetingActive)
                                Text(
                                  'Pertemuan ke-${activePertemuan.pertemuanKe}',
                                  style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                SizedBox(height: 20.h),

                // Action Buttons
                if (isMeetingActive)
                  Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.read<DosenPortalBloc>().add(StopMeeting(activePertemuan.pertemuanId!));
                          },
                          icon: const Icon(Icons.stop_circle_outlined, size: 20),
                          label: Text('Stop Pertemuan ${activePertemuan.pertemuanKe}', style: TextStyle(fontSize: 16.sp)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF6B6B),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                            elevation: 2,
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.push(
                              '/dosen/absensi/validasi/${activePertemuan.pertemuanId!}',
                              extra: {
                                'namaKelas': kelas.namaKelas,
                                'mataKuliah': kelas.mataKuliah?.namaMk ?? '',
                                'pertemuanKe': activePertemuan.pertemuanKe,
                              },
                            );
                          },
                          icon: const Icon(Icons.fact_check, size: 20),
                          label: Text('Validasi Absensi', style: TextStyle(fontSize: 16.sp)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                            elevation: 2,
                          ),
                        ),
                      ),
                    ],
                  )
                else if (isCompleted)
                  SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (dialogContext) => AlertDialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                            title: Row(
                              children: [
                                Icon(Icons.check_circle, color: const Color(0xFF7CB342), size: 28.sp),
                                SizedBox(width: 12.w),
                                const Text('Sudah Selesai'),
                              ],
                            ),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Pertemuan untuk jadwal ini sudah selesai.', style: TextStyle(fontSize: 14.sp)),
                                SizedBox(height: 8.h),
                                Text('Tidak dapat memulai pertemuan lagi.', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
                              ],
                            ),
                            actions: [
                              ElevatedButton(
                                onPressed: () => Navigator.pop(dialogContext),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF7CB342),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                                ),
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Icons.check_circle_outline, size: 20),
                      label: Text('Sudah Selesai', style: TextStyle(fontSize: 16.sp)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7CB342).withOpacity(0.2),
                        foregroundColor: const Color(0xFF7CB342),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                        elevation: 0,
                      ),
                    ),
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton.icon(
                      onPressed: isTime ? () => _showStartMeetingDialog(context) : null,
                      icon: const Icon(Icons.play_circle_outline, size: 20),
                      label: Text(
                        isTime ? 'Mulai Pertemuan' : 'Belum Waktunya',
                        style: TextStyle(fontSize: 16.sp),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isTime ? Theme.of(context).primaryColor : Colors.grey[300],
                        foregroundColor: isTime ? Colors.white : Colors.grey[600],
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                        elevation: isTime ? 2 : 0,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value, bool isDarkMode) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, size: 20.sp, color: Theme.of(context).primaryColor),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).textTheme.displayLarge?.color,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
