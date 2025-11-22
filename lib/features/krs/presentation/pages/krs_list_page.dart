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

class KrsListPage extends StatelessWidget {
  const KrsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => KrsBloc(
        getAllKrs: getIt(),
        createKrs: getIt(),
        approveKrs: getIt(),
        deleteKrs: getIt(),
      )..add(GetKrsList()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Daftar KRS'),
        ),
        body: BlocConsumer<KrsBloc, KrsState>(
          listener: (context, state) {
            if (state is KrsSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state is KrsError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is KrsLoading) {
              return const AppLoading(message: 'Memuat data KRS...');
            }

            if (state is KrsError) {
              return AppErrorWidget(
                message: state.message,
                onRetry: () {
                  context.read<KrsBloc>().add(GetKrsList());
                },
              );
            }

            if (state is KrsLoaded) {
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
                            Text('Mata Kuliah: ${krs.mataKuliah?.namaMk ?? '-'}'),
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
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Fitur tambah KRS akan tersedia di halaman detail mahasiswa'),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
