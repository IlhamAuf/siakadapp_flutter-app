import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../../dosen/data/repositories/dosen_repository_impl.dart';
import '../../../program_studi/data/repositories/program_studi_repository_impl.dart';
import '../../data/repositories/mahasiswa_repository_impl.dart';
import '../bloc/mahasiswa_bloc.dart';
import '../widgets/mahasiswa_card.dart';
import 'mahasiswa_form_page.dart';

class MahasiswaListPage extends StatelessWidget {
  const MahasiswaListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MahasiswaBloc(
        repository: MahasiswaRepositoryImpl(remoteDataSource: getIt()),
        prodiRepository: ProgramStudiRepositoryImpl(remoteDataSource: getIt()),
        dosenRepository: DosenRepositoryImpl(remoteDataSource: getIt()),
      )..add(LoadMahasiswaList()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Daftar Mahasiswa')),
        body: BlocConsumer<MahasiswaBloc, MahasiswaState>(
          listener: (context, state) {
            if (state.status == MahasiswaStatus.success && state.message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message!),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state.status == MahasiswaStatus.failure && state.message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message!),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.status == MahasiswaStatus.loading && state.mahasiswaList.isEmpty) {
              return const AppLoading(message: 'Memuat data mahasiswa...');
            }

            if (state.status == MahasiswaStatus.failure && state.mahasiswaList.isEmpty) {
              return AppErrorWidget(
                message: state.message ?? 'Terjadi kesalahan',
                onRetry: () =>
                    context.read<MahasiswaBloc>().add(LoadMahasiswaList()),
              );
            }

            if (state.mahasiswaList.isEmpty) {
              return const AppEmptyState(
                message: 'Belum ada data mahasiswa',
                icon: Icons.school_outlined,
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<MahasiswaBloc>().add(LoadMahasiswaList());
              },
              child: ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: state.mahasiswaList.length,
                itemBuilder: (context, index) {
                  final mahasiswa = state.mahasiswaList[index];
                  return MahasiswaCard(
                    mahasiswa: mahasiswa,
                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: context.read<MahasiswaBloc>(),
                            child: MahasiswaFormPage(mahasiswa: mahasiswa),
                          ),
                        ),
                      );
                    },
                    onDelete: () => _showDeleteConfirmation(
                      context,
                      mahasiswa.mahasiswaId,
                    ),
                  );
                },
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<MahasiswaBloc>(),
                  child: const MahasiswaFormPage(),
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
        title: const Text('Hapus Mahasiswa'),
        content:
            const Text('Apakah Anda yakin ingin menghapus mahasiswa ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<MahasiswaBloc>().add(DeleteMahasiswa(id));
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
