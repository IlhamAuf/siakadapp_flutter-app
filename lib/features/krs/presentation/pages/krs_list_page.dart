import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../bloc/krs_bloc.dart';
import '../bloc/krs_event.dart';
import '../bloc/krs_state.dart';
import 'krs_detail_page.dart';
import 'krs_form_page.dart';

class KrsListPage extends StatelessWidget {
  const KrsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<KrsBloc>()..add(GetKrsList()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppBar(
          title: const Text('Daftar KRS'),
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
        body: BlocConsumer<KrsBloc, KrsState>(
          listener: (context, state) {
            if (state.status == KrsStatus.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state.status == KrsStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.status == KrsStatus.loading) {
              return const AppLoading(message: 'Memuat data KRS...');
            }

            if (state.status == KrsStatus.failure) {
              return AppErrorWidget(
                message: state.message,
                onRetry: () {
                  context.read<KrsBloc>().add(GetKrsList());
                },
              );
            }

            if (state.status == KrsStatus.loaded || state.status == KrsStatus.success) {
              if (state.krsList.isEmpty) {
                return const AppEmptyState(
                  message: 'Belum ada data KRS',
                  icon: Icons.assignment_outlined,
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<KrsBloc>().add(GetKrsList());
                },
                child: ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: state.krsList.length,
                  itemBuilder: (context, index) {
                    final krs = state.krsList[index];
                    return Card(
                      margin: EdgeInsets.only(bottom: 12.h),
                      child: ListTile(
                        title: Text(krs.mahasiswa?.namaMahasiswa ?? '-'),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Mata Kuliah: ${krs.mataKuliah?.namaMk ?? krs.kelas?.mataKuliah?.namaMk ?? '-'}'),
                            Text('Kelas: ${krs.kelas?.namaKelas ?? '-'}'),
                            Text('Status: ${krs.statusPersetujuan}'),
                          ],
                        ),
                        trailing: Icon(
                          krs.disetujuiOlehDosenPa
                              ? Icons.check_circle
                              : Icons.pending,
                          color: krs.disetujuiOlehDosenPa
                              ? Colors.green
                              : Colors.orange,
                        ),
                        onTap: () {
                          // TODO: Navigate to detail page
                        },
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
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const KrsFormPage()),
            );
            if (result == true) {
              context.read<KrsBloc>().add(GetKrsList());
            }
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
