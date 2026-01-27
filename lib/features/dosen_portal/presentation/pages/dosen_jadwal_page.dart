import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenJadwalPage extends StatelessWidget {
  const DosenJadwalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadDosenKelas()),
      child: const _DosenJadwalView(),
    );
  }
}

class _DosenJadwalView extends StatelessWidget {
  const _DosenJadwalView();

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
    const days = [
      'Minggu',
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
    ];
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

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Jadwal Mengajar'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen'),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        foregroundColor: Theme.of(context).textTheme.displayLarge?.color,
      ),
      body: BlocBuilder<DosenPortalBloc, DosenState>(
        builder: (context, state) {
          if (state.status == DosenStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == DosenStatus.failure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64.sp, color: Colors.red),
                  SizedBox(height: 16.h),
                  Text(state.message ?? 'Terjadi kesalahan'),
                ],
              ),
            );
          }

          if (state.dosenKelas.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 64.sp,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Belum ada kelas yang diampu',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h, bottom: 100.h),
            itemCount: state.dosenKelas.length,
            itemBuilder: (context, index) {
              final kelas = state.dosenKelas[index];
              return _buildKelasCard(context, kelas, state, isDarkMode);
            },
          );
        },
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 70.h),
        child: FloatingActionButton(
          onPressed: () => context.push('/dosen/jadwal/create'),
          backgroundColor: const Color(0xFF6366F1),
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildKelasCard(BuildContext context, dynamic kelas, DosenState state, bool isDarkMode) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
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
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
          childrenPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          leading: Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.school_rounded,
              color: Colors.white,
              size: 24.sp,
            ),
          ),
          title: Text(
            kelas.mataKuliah?.namaMk ?? kelas.namaKelas,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
              color: Theme.of(context).textTheme.displayLarge?.color,
            ),
          ),
          subtitle: Text(
            '${kelas.namaKelas} • Kuota: ${kelas.kuota}',
            style: TextStyle(
              fontSize: 12.sp,
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
          onExpansionChanged: (expanded) {
            if (expanded) {
              final jadwalList = state.jadwalMap[kelas.kelasId];
              if (jadwalList == null) {
                context.read<DosenPortalBloc>().add(LoadJadwalKelas(kelas.kelasId));
              }
              // Always check for ongoing meetings when expanded
              context.read<DosenPortalBloc>().add(CheckOngoingMeeting(kelas.kelasId));
            }
          },
          children: [
            Builder(
              builder: (context) {
                final jadwalList = state.jadwalMap[kelas.kelasId];
                
                if (jadwalList == null) {
                  return Padding(
                    padding: EdgeInsets.all(20.h),
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }
                
                if (jadwalList.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.all(20.h),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(Icons.event_busy, size: 48.sp, color: Colors.grey),
                          SizedBox(height: 8.h),
                          Text(
                            'Belum ada jadwal',
                            style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                          ),
                        ],
                      ),
                    ),
                  );
                }


                return Column(
                  children: jadwalList.map((jadwal) {
                    final activePertemuan = (state.ongoingMeetings ?? {})[kelas.kelasId];
                    final isMeetingActive = activePertemuan != null;

                    return Padding(
                      padding: EdgeInsets.only(bottom: 4.h),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.access_time, size: 16.sp, color: Colors.blue),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: Text('${jadwal.hari}, ${_formatTime(jadwal.jamMulai)} - ${_formatTime(jadwal.jamSelesai)}'),
                              ),
                              Icon(Icons.room, size: 16.sp, color: Colors.red),
                              SizedBox(width: 8.w),
                              Expanded(child: Text(jadwal.ruangan)),
                              // Action buttons
                              IconButton(
                                icon: Icon(Icons.edit, size: 18.sp),
                                onPressed: () => _showEditJadwalDialog(context, jadwal, kelas.kelasId),
                                tooltip: 'Edit',
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, size: 18.sp, color: Colors.red),
                                onPressed: () => _showDeleteJadwalConfirmation(context, jadwal, kelas.kelasId),
                                tooltip: 'Hapus',
                              ),
                            ],
                          ),
                          // Meeting Control
                          Container(
                            width: double.infinity,
                            margin: EdgeInsets.only(bottom: 8.h),
                            child: Builder(
                              builder: (context) {
                                if (isMeetingActive) {
                                  return Column(
                                    children: [
                                      // Row with Stop and Validasi buttons
                                      Row(
                                        children: [
                                          Expanded(
                                            child: ElevatedButton.icon(
                                              onPressed: () {
                                                context.read<DosenPortalBloc>().add(StopMeeting(activePertemuan.pertemuanId!));
                                              },
                                              icon: const Icon(Icons.stop_circle_outlined, color: Colors.white, size: 18),
                                              label: Text('Stop Pertemuan ${activePertemuan.pertemuanKe}', style: TextStyle(fontSize: 12.sp)),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.red,
                                                foregroundColor: Colors.white,
                                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8.w),
                                          Expanded(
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
                                              icon: const Icon(Icons.fact_check, color: Colors.white, size: 18),
                                              label: Text('Validasi Absensi', style: TextStyle(fontSize: 12.sp)),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: const Color(0xFF6366F1),
                                                foregroundColor: Colors.white,
                                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                }

                                // Priority 1: Check if meeting is marked as completed
                                final isCompleted = (state.completedMeetings ?? {}).containsKey(kelas.kelasId);
                                
                                // Priority 2: Check if meeting is ongoing
                                // Priority 3: Check if schedule time allows starting
                                
                                // If completed: show green button regardless of schedule time
                                if (isCompleted) {
                                  return ElevatedButton.icon(
                                    onPressed: () {
                                      // Show alert when clicking completed meeting button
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
                                              Text(
                                                'Pertemuan untuk jadwal ini sudah selesai.',
                                                style: TextStyle(fontSize: 14.sp),
                                              ),
                                              SizedBox(height: 8.h),
                                              Text(
                                                'Tidak dapat memulai pertemuan lagi.',
                                                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                                              ),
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
                                    },
                                    icon: const Icon(Icons.check_circle_outline, size: 18),
                                    label: const Text('Sudah selesai'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green.withOpacity(0.2),
                                      foregroundColor: Colors.green,
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      elevation: 0,
                                    ),
                                  );
                                }

                                // If not completed, check schedule time
                                final isTime = _isScheduleTime(jadwal);
                                return OutlinedButton.icon(
                                  onPressed: isTime ? () => _showStartMeetingDialog(context, jadwal) : null,
                                  icon: const Icon(Icons.play_circle_outline),
                                  label: Text(isTime ? 'Mulai Pertemuan' : 'Belum Waktunya'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: isTime ? const Color(0xFF6366F1) : Colors.grey,
                                    side: BorderSide(color: isTime ? const Color(0xFF6366F1) : Colors.grey.withOpacity(0.5)),
                                  ),
                                );
                              },
                            ),
                          ),

                          const Divider(),

                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showEditJadwalDialog(BuildContext context, dynamic jadwal, int kelasId) {
    final bloc = context.read<DosenPortalBloc>();
    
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

    final List<String> hariList = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
    ];

    String selectedHari = jadwal.hari;
    final jamMulaiController = TextEditingController(text: _extractTime(jadwal.jamMulai));
    final jamSelesaiController = TextEditingController(text: _extractTime(jadwal.jamSelesai));
    final ruanganController = TextEditingController(text: jadwal.ruangan);

    Future<void> selectTime(BuildContext context, TextEditingController controller) async {
      TimeOfDay initialTime = TimeOfDay.now();
      try {
        final parts = controller.text.split(':');
        if (parts.length == 2) {
          initialTime = TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
        }
      } catch (e) {
        initialTime = TimeOfDay.now();
      }

      final TimeOfDay? picked = await showTimePicker(
        context: context,
        initialTime: initialTime,
      );
      if (picked != null) {
        final hour = picked.hour.toString().padLeft(2, '0');
        final minute = picked.minute.toString().padLeft(2, '0');
        controller.text = '$hour:$minute';
      }
    }

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (builderContext, setState) => AlertDialog(
          title: const Text('Edit Jadwal'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: selectedHari,
                  decoration: const InputDecoration(
                    labelText: 'Hari',
                    border: OutlineInputBorder(),
                  ),
                  items: hariList.map((hari) {
                    return DropdownMenuItem<String>(
                      value: hari,
                      child: Text(hari),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedHari = value!;
                    });
                  },
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: jamMulaiController,
                  decoration: const InputDecoration(
                    labelText: 'Jam Mulai',
                    suffixIcon: Icon(Icons.access_time),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () async {
                    await selectTime(builderContext, jamMulaiController);
                    setState(() {});
                  },
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: jamSelesaiController,
                  decoration: const InputDecoration(
                    labelText: 'Jam Selesai',
                    suffixIcon: Icon(Icons.access_time),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () async {
                    await selectTime(builderContext, jamSelesaiController);
                    setState(() {});
                  },
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: ruanganController,
                  decoration: const InputDecoration(
                    labelText: 'Ruangan',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                bloc.add(UpdateJadwal(
                  jadwalId: jadwal.jadwalId,
                  kelasId: kelasId,
                  hari: selectedHari,
                  jamMulai: jamMulaiController.text,
                  jamSelesai: jamSelesaiController.text,
                  ruangan: ruanganController.text,
                ));
                Navigator.pop(dialogContext);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6366F1),
                foregroundColor: Colors.white,
              ),
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteJadwalConfirmation(BuildContext context, dynamic jadwal, int kelasId) {
    final jamMulai = _formatTime(jadwal.jamMulai);
    final jamSelesai = _formatTime(jadwal.jamSelesai);
    
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Jadwal'),
        content: Text('Yakin ingin menghapus jadwal ${jadwal.hari}, $jamMulai-$jamSelesai?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              context.read<DosenPortalBloc>().add(DeleteJadwal(jadwal.jadwalId, kelasId));
              Navigator.pop(dialogContext);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _showStartMeetingDialog(BuildContext context, dynamic jadwal) {
    // First check if this meeting is already completed
    final bloc = context.read<DosenPortalBloc>();
    final isCompleted = (bloc.state.completedMeetings ?? {}).containsKey(jadwal.kelasId);
    
    if (isCompleted) {
      // Show modern alert for completed meeting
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
              Text(
                'Pertemuan untuk jadwal ini sudah selesai.',
                style: TextStyle(fontSize: 14.sp),
              ),
              SizedBox(height: 8.h),
              Text(
                'Tidak dapat memulai pertemuan lagi.',
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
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
    
    // Proceed with normal start meeting dialog
    final topikController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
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
                StartMeeting(jadwal.kelasId, topikMateri: topik.isEmpty ? null : topik),
              );
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6366F1),
              foregroundColor: Colors.white,
            ),
            child: const Text('Mulai'),
          ),
        ],
      ),
    );
  }

  void _showStopMeetingDialog(BuildContext context, dynamic pertemuan) {
    final catatanController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Akhiri Pertemuan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Akhiri pertemuan ke-${pertemuan.pertemuanKe}?'),
            SizedBox(height: 16.h),
            TextField(
              controller: catatanController,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
                border: OutlineInputBorder(),
                hintText: 'Contoh: Materi selesai sampai slide 15',
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              final catatan = catatanController.text.trim();
              context.read<DosenPortalBloc>().add(
                StopMeeting(pertemuan.pertemuanId, catatanDosen: catatan.isEmpty ? null : catatan),
              );
              Navigator.pop(dialogContext);
            },
            child: const Text('Akhiri'),
          ),
        ],
      ),
    );
  }
}
