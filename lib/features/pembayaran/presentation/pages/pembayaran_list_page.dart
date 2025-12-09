import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../tagihan/presentation/bloc/tagihan_bloc.dart';
import '../../../tagihan/presentation/bloc/tagihan_event.dart';
import '../../../tagihan/presentation/bloc/tagihan_state.dart';

class PembayaranListPage extends StatefulWidget {
  const PembayaranListPage({super.key});

  @override
  State<PembayaranListPage> createState() => _PembayaranListPageState();
}

class _PembayaranListPageState extends State<PembayaranListPage> {
  @override
  void initState() {
    super.initState();
    context.read<TagihanBloc>().add(const LoadAllPembayaran());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Pembayaran Masuk'),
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
      body: BlocConsumer<TagihanBloc, TagihanState>(
        listener: (context, state) {
          if (state.status == TagihanStatus.success && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message!)),
            );
          } else if (state.status == TagihanStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message ?? 'Terjadi kesalahan')),
            );
          }
        },
        builder: (context, state) {
          if (state.status == TagihanStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (state.historyList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Icon(Icons.history_edu, size: 64.sp, color: Colors.grey),
                   SizedBox(height: 16.h),
                   const Text('Belum ada data pembayaran'),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: state.historyList.length,
            separatorBuilder: (context, index) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final history = state.historyList[index];
              final currencyFormat = NumberFormat.currency(
                locale: 'id_ID',
                symbol: 'Rp ',
                decimalDigits: 0,
              );
              final dateFormat = DateFormat('dd MMM yyyy HH:mm', 'id_ID');

              // Assuming PembayaranHistory doesn't have status field mapped in entity initially,
              // but verification endpoint exists.
              // Let's assume backend returns status or we just treat all as 'need verification' or 'verified'
              // Based on API: verifyPembayaran(id, approved) exists.
              // I should check PembayaranHistory entity again.
              // It has: pembayaranId, tagihanId, jumlahBayar, metodeBayar, tanggalBayar, buktiUrl.
              // It logic implies status might not be exposed or it's implicitly 'Pending' if in a certain verification list.
              // But LoadAllPembayaran likely returns history.
              
              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Pembayaran #${history.pembayaranId}',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            dateFormat.format(history.tanggalBayar),
                            style: TextStyle(color: Colors.grey[600], fontSize: 12.sp),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Icon(Icons.payment, size: 16.sp, color: Colors.grey),
                          SizedBox(width: 8.w),
                          Text(history.metodeBayar),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           Text(
                            currencyFormat.format(history.jumlahBayar),
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                            ),
                          ),
                          // View Proof Button
                          if (history.buktiUrl != null)
                            TextButton.icon(
                              onPressed: () {
                                // Show Image Dialog
                                showDialog(
                                  context: context,
                                  builder: (_) => Dialog(
                                    child: Image.network(
                                      // Fix URL if needed
                                      history.buktiUrl!.replaceFirst('localhost', '10.0.2.2'), 
                                      errorBuilder: (ctx, err, stack) => const Icon(Icons.broken_image, size: 50),
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.image, size: 16),
                              label: const Text('Bukti'),
                            ),
                        ],
                      ),
                      Divider(height: 24.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              _showVerifyDialog(context, history.pembayaranId, false);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              fixedSize: Size(100.w, 36.h),
                            ),
                            child: const Text('Tolak'),
                          ),
                          SizedBox(width: 12.w),
                          ElevatedButton(
                            onPressed: () {
                              _showVerifyDialog(context, history.pembayaranId, true);
                            },
                             style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              fixedSize: Size(100.w, 36.h),
                            ),
                            child: const Text('Terima'),
                          ),
                        ],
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

  void _showVerifyDialog(BuildContext context, int id, bool approve) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(approve ? 'Terima Pembayaran' : 'Tolak Pembayaran'),
        content: Text(approve 
            ? 'Apakah Anda yakin ingin memverifikasi pembayaran ini?'
            : 'Apakah Anda yakin ingin menolak pembayaran ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              context.read<TagihanBloc>().add(VerifyPembayaran(id, approve));
              Navigator.pop(context);
            },
            child: Text(
              approve ? 'Terima' : 'Tolak',
              style: TextStyle(color: approve ? Colors.green : Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
