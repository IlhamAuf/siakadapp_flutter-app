import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../bloc/tagihan_bloc.dart';
import '../bloc/tagihan_event.dart';
import '../bloc/tagihan_state.dart';
import 'tagihan_form_page.dart';

class TagihanListPage extends StatelessWidget {
  const TagihanListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TagihanBloc(
        getTagihan: getIt(),
        createTagihan: getIt(),
      )..add(GetTagihanList()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Daftar Tagihan'),
        ),
        body: BlocConsumer<TagihanBloc, TagihanState>(
          listener: (context, state) {
            if (state is TagihanSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state is TagihanError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is TagihanLoading) {
              return const AppLoading(message: 'Memuat data tagihan...');
            }

            if (state is TagihanError) {
              return AppErrorWidget(
                message: state.message,
                onRetry: () {
                  context.read<TagihanBloc>().add(GetTagihanList());
                },
              );
            }

            if (state is TagihanLoaded) {
              if (state.tagihanList.isEmpty) {
                return const AppEmptyState(
                  message: 'Belum ada data tagihan',
                  icon: Icons.receipt_outlined,
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<TagihanBloc>().add(GetTagihanList());
                },
                child: ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: state.tagihanList.length,
                  itemBuilder: (context, index) {
                    final tagihan = state.tagihanList[index];
                    return Card(
                      margin: EdgeInsets.only(bottom: 12.h),
                      child: ListTile(
                        title: Text(tagihan.mahasiswa?.namaMahasiswa ?? '-'),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Jumlah: Rp ${tagihan.jumlahTagihan.toStringAsFixed(0)}'),
                            Text('Status: ${tagihan.statusPembayaran}'),
                            Text('Jatuh Tempo: ${tagihan.tanggalJatuhTempo}'),
                          ],
                        ),
                        trailing: Chip(
                          label: Text(
                            tagihan.statusPembayaran,
                            style: const TextStyle(fontSize: 12),
                          ),
                          backgroundColor: tagihan.statusPembayaran == 'Lunas'
                              ? Colors.green.shade100
                              : Colors.orange.shade100,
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
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<TagihanBloc>(),
                  child: const TagihanFormPage(),
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
