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
      appBar: AppBar(
        title: const Text('Jadwal Mengajar'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen'),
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
            padding: EdgeInsets.all(16.w),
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
                                      Text('${jadwal.hari}, ${jadwal.jamMulai} - ${jadwal.jamSelesai}'),
                                      SizedBox(width: 16.w),
                                      Icon(Icons.room, size: 16.sp, color: Colors.red),
                                      SizedBox(width: 8.w),
                                      Text(jadwal.ruangan),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/dosen/jadwal/create'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
