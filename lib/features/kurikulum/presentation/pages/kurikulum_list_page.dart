import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../../program_studi/data/repositories/program_studi_repository_impl.dart';
import '../../data/repositories/kurikulum_repository_impl.dart';
import '../bloc/kurikulum_bloc.dart';
import '../widgets/kurikulum_card.dart';
import 'kurikulum_form_page.dart';

class KurikulumListPage extends StatelessWidget {
  const KurikulumListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => KurikulumBloc(
        repository: KurikulumRepositoryImpl(remoteDataSource: getIt()),
        prodiRepository: ProgramStudiRepositoryImpl(remoteDataSource: getIt()),
      )..add(LoadKurikulumList()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppBar(
          title: const Text('Daftar Kurikulum'),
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
        body: BlocConsumer<KurikulumBloc, KurikulumState>(
          listener: (context, state) {
            if (state.status == KurikulumStatus.success && state.message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message!),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state.status == KurikulumStatus.failure && state.message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message!),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.status == KurikulumStatus.loading && state.kurikulumList.isEmpty) {
              return const AppLoading(message: 'Memuat data kurikulum...');
            }

            if (state.status == KurikulumStatus.failure && state.kurikulumList.isEmpty) {
              return AppErrorWidget(
                message: state.message ?? 'Terjadi kesalahan',
                onRetry: () {
                  context.read<KurikulumBloc>().add(LoadKurikulumList());
                },
              );
            }

            if (state.kurikulumList.isEmpty) {
              return const AppEmptyState(
                message: 'Belum ada data kurikulum',
                icon: Icons.book_outlined,
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<KurikulumBloc>().add(LoadKurikulumList());
              },
              child: ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: state.kurikulumList.length,
                itemBuilder: (context, index) {
                  final kurikulum = state.kurikulumList[index];
                  return KurikulumCard(
                    kurikulum: kurikulum,
                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: context.read<KurikulumBloc>(),
                            child: KurikulumFormPage(kurikulum: kurikulum),
                          ),
                        ),
                      );
                    },
                    onDelete: () {
                      _showDeleteConfirmation(
                        context,
                        kurikulum.kurikulumId,
                      );
                    },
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
                  value: context.read<KurikulumBloc>(),
                  child: const KurikulumFormPage(),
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
        title: const Text('Hapus Kurikulum'),
        content:
            const Text('Apakah Anda yakin ingin menghapus kurikulum ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<KurikulumBloc>().add(DeleteKurikulum(id));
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
