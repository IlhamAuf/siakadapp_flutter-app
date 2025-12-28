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

  // Helper function to extract time from timestamp (e.g., "2000-01-01T08:00:00Z" -> "08:00")
  String _formatTime(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final hour = dateTime.hour.toString().padLeft(2, '0');
      final minute = dateTime.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } catch (e) {
      // If parsing fails, try to extract time directly if it's already in HH:mm format
      if (timestamp.contains(':') && timestamp.length <= 5) {
        return timestamp;
      }
      return timestamp; // Return as-is if can't parse
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Jadwal Mengajar'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen'),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: BlocBuilder<DosenPortalBloc, DosenState>(
        builder: (context, state) {
          if (state.status == DosenStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == DosenStatus.failure) {
            return Center(child: Text(state.message ?? 'Terjadi kesalahan'));
          }

          if (state.dosenKelas.isEmpty) {
            return const Center(child: Text('Belum ada kelas yang diampu'));
          }

          return ListView.builder(
            padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.w, bottom: 100.w),
            itemCount: state.dosenKelas.length,
            itemBuilder: (context, index) {
              final kelas = state.dosenKelas[index];
              return Card(
                margin: EdgeInsets.only(bottom: 16.h),
                child: ExpansionTile(
                  title: Text(
                    kelas.namaKelas,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                  ),
                  subtitle: Text('${kelas.mataKuliah?.namaMk ?? '-'} (${kelas.kodeKelas})'),
                  onExpansionChanged: (expanded) {
                    if (expanded) {
                      final jadwalList = state.jadwalMap[kelas.kelasId];
                      if (jadwalList == null) {
                        context.read<DosenPortalBloc>().add(LoadJadwalKelas(kelas.kelasId));
                      }
                    }
                  },
                  children: [
                    Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Kapasitas: ${kelas.kuota}'),
                          SizedBox(height: 8.h),
                          Text('Jadwal:', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 4.h),
                          Builder(
                            builder: (context) {
                              final jadwalList = state.jadwalMap[kelas.kelasId];
                              if (jadwalList == null) {
                                return const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Center(child: CircularProgressIndicator()),
                                );
                              }
                              
                              if (jadwalList.isEmpty) {
                                return const Text('Belum ada jadwal');
                              }

                              return Column(
                                children: jadwalList.map((jadwal) {
                                  // Check ongoing meeting for this kelas
                                  final ongoingPertemuan = state.ongoingMeetings[kelas.kelasId];
                                  final isMeetingActive = ongoingPertemuan != null;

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
                                            //Action buttons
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
                                          child: isMeetingActive
                                              ? ElevatedButton.icon(
                                                  onPressed: () {
                                                    _showStopMeetingDialog(context, ongoingPertemuan!);
                                                  },
                                                  icon: const Icon(Icons.stop_circle_outlined, color: Colors.white),
                                                  label: Text('Stop Pertemuan Ke-${ongoingPertemuan.pertemuanKe}'),
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Colors.red,
                                                    foregroundColor: Colors.white,
                                                  ),
                                                )
                                              : OutlinedButton.icon(
                                                  onPressed: () => _showStartMeetingDialog(context, kelas.kelasId),
                                                  icon: const Icon(Icons.play_circle_outline),
                                                  label: const Text('Mulai Pertemuan'),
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
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 70.h),
        child: FloatingActionButton(
          onPressed: () => context.push('/dosen/jadwal/create'),
          backgroundColor: const Color(0xFF667eea),
          child: const Icon(Icons.add),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  void _showEditJadwalDialog(BuildContext context, dynamic jadwal, int kelasId) {
    // Save bloc reference before dialog to avoid context issues
    final bloc = context.read<DosenPortalBloc>();
    
    // Extract time from timestamp for initial values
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
      // Parse existing time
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
                SizedBox(height: 8.h),
                TextField(
                  controller: jamMulaiController,
                  decoration: const InputDecoration(
                    labelText: 'Jam Mulai',
                    suffixIcon: Icon(Icons.access_time),
                  ),
                  readOnly: true,
                  onTap: () async {
                    await selectTime(builderContext, jamMulaiController);
                    setState(() {}); // Refresh dialog
                  },
                ),
                SizedBox(height: 8.h),
                TextField(
                  controller: jamSelesaiController,
                  decoration: const InputDecoration(
                    labelText: 'Jam Selesai',
                    suffixIcon: Icon(Icons.access_time),
                  ),
                  readOnly: true,
                  onTap: () async {
                    await selectTime(builderContext, jamSelesaiController);
                    setState(() {}); // Refresh dialog
                  },
                ),
                SizedBox(height: 8.h),
                TextField(
                  controller: ruanganController,
                  decoration: const InputDecoration(labelText: 'Ruangan'),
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
                // Use saved bloc reference instead of context.read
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
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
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

  void _showStartMeetingDialog(BuildContext context, int kelasId) {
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
                StartMeeting(kelasId, topikMateri: topik.isEmpty ? null : topik),
              );
              Navigator.pop(dialogContext);
            },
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

