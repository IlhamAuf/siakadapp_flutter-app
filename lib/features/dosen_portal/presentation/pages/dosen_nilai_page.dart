import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenNilaiPage extends StatelessWidget {
  const DosenNilaiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadDosenKelas()),
      child: const _DosenNilaiView(),
    );
  }
}

class _DosenNilaiView extends StatelessWidget {
  const _DosenNilaiView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Nilai'),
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
                child: ListTile(
                  title: Text(
                    kelas.namaKelas,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                  ),
                  subtitle: Text('${kelas.mataKuliah?.namaMk ?? '-'} (${kelas.kodeKelas})'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Input Nilai Akademik (UTS/UAS/Akhir)
                      ElevatedButton.icon(
                        onPressed: () {
                          context.go(
                            '/dosen/input-nilai/${kelas.kelasId}',
                            extra: {
                              'namaKelas': kelas.namaKelas,
                              'namaMataKuliah': kelas.mataKuliah?.namaMk ?? '',
                            },
                          );
                        },
                        icon: const Icon(Icons.edit_note, size: 18),
                        label: const Text('Nilai'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Nilai Tugas (existing)
                      IconButton(
                        icon: const Icon(Icons.assignment),
                        tooltip: 'Nilai Tugas',
                        onPressed: () {
                          context.go('/dosen/nilai/${kelas.kelasId}');
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

