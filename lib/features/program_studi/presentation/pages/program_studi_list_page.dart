import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../../fakultas/data/repositories/fakultas_repository_impl.dart';
import '../../data/repositories/program_studi_repository_impl.dart';
import '../bloc/program_studi_bloc.dart';
import '../widgets/program_studi_card.dart';
import 'program_studi_form_page.dart';

class ProgramStudiListPage extends StatelessWidget {
  const ProgramStudiListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProgramStudiBloc(
        repository: ProgramStudiRepositoryImpl(remoteDataSource: getIt()),
        fakultasRepository: FakultasRepositoryImpl(remoteDataSource: getIt()),
      )..add(LoadProgramStudiList()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppBar(
          title: const Text('Daftar Program Studi'),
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
        body: BlocConsumer<ProgramStudiBloc, ProgramStudiState>(
          listener: (context, state) {
            if (state.status == ProgramStudiStatus.success && state.message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message!),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state.status == ProgramStudiStatus.failure && state.message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message!),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.status == ProgramStudiStatus.loading && state.prodiList.isEmpty) {
              return const AppLoading(message: 'Memuat data program studi...');
            }

            if (state.status == ProgramStudiStatus.failure && state.prodiList.isEmpty) {
              return AppErrorWidget(
                message: state.message ?? 'Terjadi kesalahan',
                onRetry: () => context
                    .read<ProgramStudiBloc>()
                    .add(LoadProgramStudiList()),
              );
            }

            if (state.prodiList.isEmpty) {
              return const AppEmptyState(
                message: 'Belum ada data program studi',
                icon: Icons.school_outlined,
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<ProgramStudiBloc>().add(LoadProgramStudiList());
              },
              child: ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: state.prodiList.length,
                itemBuilder: (context, index) {
                  final prodi = state.prodiList[index];
                  return ProgramStudiCard(
                    programStudi: prodi,
                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: context.read<ProgramStudiBloc>(),
                            child: ProgramStudiFormPage(programStudi: prodi),
                          ),
                        ),
                      );
                    },
                    onDelete: () =>
                        _showDeleteConfirmation(context, prodi.prodiId),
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
                  value: context.read<ProgramStudiBloc>(),
                  child: const ProgramStudiFormPage(),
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
        title: const Text('Hapus Program Studi'),
        content:
            const Text('Apakah Anda yakin ingin menghapus program studi ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<ProgramStudiBloc>().add(DeleteProgramStudi(id));
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
