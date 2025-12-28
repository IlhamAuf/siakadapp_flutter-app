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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Jadwal Pertemuan',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                        color: Theme.of(context).textTheme.displayLarge?.color,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    ...jadwalList.map((jadwal) {
                      final activePertemuan = state.activeMeetings[jadwal.jadwalId];
                      final isMeetingActive = activePertemuan != null;

                      return Container(
                        margin: EdgeInsets.only(bottom: 12.h),
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: isDarkMode
                              ? const Color(0xFF1E1E1E)
                              : const Color(0xFFF8F9FD),
                          borderRadius: BorderRadius.circular(12.r),
                          border: isMeetingActive
                              ? Border.all(color: Colors.green, width: 2)
                              : null,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Schedule Info
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF6366F1).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Text(
                                    jadwal.hari,
                                    style: TextStyle(
                                      color: const Color(0xFF6366F1),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Icon(Icons.access_time, size: 16.sp, color: Colors.grey),
                                SizedBox(width: 4.w),
                                Text(
                                  '${_formatTime(jadwal.jamMulai)} - ${_formatTime(jadwal.jamSelesai)}',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Theme.of(context).textTheme.bodyMedium?.color,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                Icon(Icons.room, size: 16.sp, color: Colors.red),
                                SizedBox(width: 4.w),
                                Text(
                                  jadwal.ruangan,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Theme.of(context).textTheme.bodyMedium?.color,
                                  ),
                                ),
                                const Spacer(),
                                // Edit & Delete buttons
                                IconButton(
                                  icon: Icon(Icons.edit_outlined, size: 18.sp),
                                  onPressed: () => _showEditJadwalDialog(context, jadwal, kelas.kelasId),
                                  tooltip: 'Edit',
                                  color: const Color(0xFF6366F1),
                                ),
                                IconButton(
                                  icon: Icon(Icons.delete_outline, size: 18.sp),
                                  onPressed: () => _showDeleteJadwalConfirmation(context, jadwal, kelas.kelasId),
                                  tooltip: 'Hapus',
                                  color: Colors.red,
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            // Meeting Control
                            SizedBox(
                              width: double.infinity,
                              child: isMeetingActive
                                  ? ElevatedButton.icon(
                                      onPressed: () {
                                        context.read<DosenPortalBloc>().add(StopMeeting(jadwal.jadwalId));
                                      },
                                      icon: const Icon(Icons.stop_circle_outlined),
                                      label: Text('Stop Pertemuan Ke-$activePertemuan'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.symmetric(vertical: 12.h),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8.r),
                                        ),
                                      ),
                                    )
                                  : ElevatedButton.icon(
                                      onPressed: () => _showStartMeetingDialog(context, jadwal),
                                      icon: const Icon(Icons.play_circle_outline),
                                      label: const Text('Mulai Pertemuan'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF6366F1),
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.symmetric(vertical: 12.h),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8.r),
                                        ),
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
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
                SizedBox(height: 12. h),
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
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Jadwal'),
        content: Text('Yakin ingin menghapus jadwal ${jadwal.hari}, ${_formatTime(jadwal.jamMulai)}-${_formatTime(jadwal.jamSelesai)}?'),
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
    final pertemuanController = TextEditingController(text: '1');
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Mulai Pertemuan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Masukkan pertemuan ke berapa ini:'),
            SizedBox(height: 16.h),
            TextField(
              controller: pertemuanController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Pertemuan Ke',
                border: OutlineInputBorder(),
              ),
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
              final pertemuan = int.tryParse(pertemuanController.text);
              if (pertemuan != null && pertemuan > 0) {
                context.read<DosenPortalBloc>().add(StartMeeting(jadwal.jadwalId, pertemuan));
                Navigator.pop(dialogContext);
              }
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
}
