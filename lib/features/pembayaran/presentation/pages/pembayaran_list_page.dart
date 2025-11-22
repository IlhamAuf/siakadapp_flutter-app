import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../bloc/pembayaran_bloc.dart';
import '../bloc/pembayaran_event.dart';
import '../bloc/pembayaran_state.dart';
import 'pembayaran_form_page.dart';

class PembayaranListPage extends StatelessWidget {
  const PembayaranListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PembayaranBloc>()..add(GetPembayaranList()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Daftar Pembayaran'),
        ),
        body: BlocConsumer<PembayaranBloc, PembayaranState>(
          listener: (context, state) {
            if (state is PembayaranError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is PembayaranLoading) {
              return const AppLoading(message: 'Memuat data pembayaran...');
            }

            if (state is PembayaranError) {
              return AppErrorWidget(
                message: state.message,
                onRetry: () {
                  context.read<PembayaranBloc>().add(GetPembayaranList());
                },
              );
            }

            if (state is PembayaranLoaded) {
              if (state.pembayaranList.isEmpty) {
                return const AppEmptyState(
                  message: 'Belum ada data pembayaran',
                  icon: Icons.payment_outlined,
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<PembayaranBloc>().add(GetPembayaranList());
                },
                child: ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: state.pembayaranList.length,
                  itemBuilder: (context, index) {
                    final pembayaran = state.pembayaranList[index];
                    return Card(
                      margin: EdgeInsets.only(bottom: 12.h),
                      child: ListTile(
                        title: Text(pembayaran.mahasiswa?.namaMahasiswa ?? '-'),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Jumlah: Rp ${pembayaran.jumlahBayar.toStringAsFixed(0)}'),
                            Text('Tanggal: ${pembayaran.tanggalBayar}'),
                            Text('Metode: ${pembayaran.metodeBayar}'),
                          ],
                        ),
                        trailing: const Icon(Icons.check_circle, color: Colors.green),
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
              MaterialPageRoute(builder: (context) => const PembayaranFormPage()),
            );
            if (result == true) {
              context.read<PembayaranBloc>().add(GetPembayaranList());
            }
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
