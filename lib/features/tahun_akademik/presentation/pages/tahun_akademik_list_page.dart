import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../data/repositories/tahun_akademik_repository_impl.dart';
import '../bloc/tahun_akademik_bloc.dart';
import '../widgets/tahun_akademik_card.dart';
import 'tahun_akademik_form_page.dart';

class TahunAkademikListPage extends StatelessWidget {
  const TahunAkademikListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TahunAkademikBloc(
        repository: TahunAkademikRepositoryImpl(remoteDataSource: getIt()),
      )..add(LoadTahunAkademikList()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppBar(
          title: const Text('Daftar Tahun Akademik'),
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
        body: BlocConsumer<TahunAkademikBloc, TahunAkademikState>(
          listener: (context, state) {
            if (state is TahunAkademikOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state is TahunAkademikError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is TahunAkademikLoading) {
              return const AppLoading(message: 'Memuat data tahun akademik...');
            }

            if (state is TahunAkademikError) {
              return AppErrorWidget(
                message: state.message,
                onRetry: () => context
                    .read<TahunAkademikBloc>()
                    .add(LoadTahunAkademikList()),
              );
            }

            if (state is TahunAkademikLoaded) {
              if (state.tahunAkademikList.isEmpty) {
                return const AppEmptyState(
                  message: 'Belum ada data tahun akademik',
                  icon: Icons.calendar_today_outlined,
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context
                      .read<TahunAkademikBloc>()
                      .add(LoadTahunAkademikList());
                },
                child: ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: state.tahunAkademikList.length,
                  itemBuilder: (context, index) {
                    final tahunAkademik = state.tahunAkademikList[index];
                    return TahunAkademikCard(
                      tahunAkademik: tahunAkademik,
                      onEdit: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<TahunAkademikBloc>(),
                              child: TahunAkademikFormPage(
                                tahunAkademik: tahunAkademik,
                              ),
                            ),
                          ),
                        );
                      },
                      onDelete: () => _showDeleteConfirmation(
                        context,
                        tahunAkademik.tahunAkademikId,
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
                  value: context.read<TahunAkademikBloc>(),
                  child: const TahunAkademikFormPage(),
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
        title: const Text('Hapus Tahun Akademik'),
        content: const Text(
          'Apakah Anda yakin ingin menghapus tahun akademik ini?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context
                  .read<TahunAkademikBloc>()
                  .add(DeleteTahunAkademik(id));
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
