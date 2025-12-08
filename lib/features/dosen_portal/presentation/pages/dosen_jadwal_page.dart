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
                                children: jadwalList.map((jadwal) => Padding(
                                  padding: EdgeInsets.only(bottom: 4.h),
                                  child: Row(
                                    children: [
                                      Icon(Icons.access_time, size: 16.sp, color: Colors.blue),
                                      SizedBox(width: 8.w),
                                      Expanded(
                                        child: Text('${jadwal.hari}, ${jadwal.jamMulai} - ${jadwal.jamSelesai}'),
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
                                )).toList(),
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
    final hariController = TextEditingController(text: jadwal.hari);
    final jamMulaiController = TextEditingController(text: jadwal.jamMulai);
    final jamSelesaiController = TextEditingController(text: jadwal.jamSelesai);
    final ruanganController = TextEditingController(text: jadwal.ruangan);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Jadwal'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: hariController,
                decoration: const InputDecoration(labelText: 'Hari'),
              ),
              SizedBox(height: 8.h),
              TextField(
                controller: jamMulaiController,
                decoration: const InputDecoration(labelText: 'Jam Mulai (HH:mm)'),
              ),
              SizedBox(height: 8.h),
              TextField(
                controller: jamSelesaiController,
                decoration: const InputDecoration(labelText: 'Jam Selesai (HH:mm)'),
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
              context.read<DosenPortalBloc>().add(UpdateJadwal(
                jadwalId: jadwal.jadwalId,
                hari: hariController.text,
                jamMulai: jamMulaiController.text,
                jamSelesai: jamSelesaiController.text,
                ruangan: ruanganController.text,
              ));
              Navigator.pop(dialogContext);
              // Refresh
              context.read<DosenPortalBloc>().add(LoadJadwalKelas(kelasId));
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showDeleteJadwalConfirmation(BuildContext context, dynamic jadwal, int kelasId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Jadwal'),
        content: Text('Yakin ingin menghapus jadwal ${jadwal.hari}, ${jadwal.jamMulai}-${jadwal.jamSelesai}?'),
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
}

