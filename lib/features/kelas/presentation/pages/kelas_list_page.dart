import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../data/repositories/kelas_repository_impl.dart';
import '../bloc/kelas_bloc.dart';
import '../bloc/kelas_event.dart';
import '../bloc/kelas_state.dart';
import 'kelas_form_page.dart';

class KelasListPage extends StatelessWidget {
  const KelasListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => KelasBloc(
        getKelas: getIt(),
        createKelas: getIt(),
        updateKelas: getIt(),
        deleteKelas: getIt(),
        mataKuliahRepository: getIt(),
        dosenRepository: getIt(),
      )..add(GetKelasEvent()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppBar(
          title: const Text('Daftar Kelas'),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF10B981), Color(0xFF059669)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        body: BlocConsumer<KelasBloc, KelasState>(
          listener: (context, state) {
            if (state is KelasOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state is KelasError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is KelasLoading) {
              return const AppLoading(message: 'Memuat data kelas...');
            }

            if (state is KelasError) {
              return AppErrorWidget(
                message: state.message,
                onRetry: () {
                  context.read<KelasBloc>().add(GetKelasEvent());
                },
              );
            }

            if (state is KelasLoaded) {
              if (state.kelasList.isEmpty) {
                return const AppEmptyState(
                  message: 'Belum ada data kelas',
                  icon: Icons.class_outlined,
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<KelasBloc>().add(GetKelasEvent());
                },
                child: ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: state.kelasList.length,
                  itemBuilder: (context, index) {
                    final kelas = state.kelasList[index];
                    return Card(
                      margin: EdgeInsets.only(bottom: 12.h),
                      child: ListTile(
                        title: Text('${kelas.mataKuliah?.namaMk ?? '-'} - ${kelas.namaKelas}'),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dosen: ${kelas.dosen?.namaDosen ?? '-'}'),
                            Text('Kuota: ${kelas.kuota}'),
                          ],
                        ),
                        trailing: PopupMenuButton(
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'edit',
                              child: Text('Edit'),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Text('Hapus'),
                            ),
                          ],
                          onSelected: (value) {
                            if (value == 'delete') {
                              _showDeleteConfirmation(context, kelas.kelasId);
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
              );
            }

            return const SizedBox();
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<KelasBloc>(),
                  child: const KelasFormPage(),
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Kelas'),
        content: const Text('Apakah Anda yakin ingin menghapus kelas ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<KelasBloc>().add(DeleteKelasEvent(id));
            },
            child: const Text(
              'Hapus',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
