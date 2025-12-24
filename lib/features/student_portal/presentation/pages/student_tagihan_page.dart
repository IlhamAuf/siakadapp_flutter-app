import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import '../../../tagihan/presentation/bloc/tagihan_bloc.dart';
import '../../../tagihan/presentation/bloc/tagihan_event.dart';
import '../../../tagihan/presentation/bloc/tagihan_state.dart';
import '../../../tagihan/domain/entities/tagihan.dart';

class StudentTagihanPage extends StatelessWidget {
  const StudentTagihanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<TagihanBloc>()
        ..add(const LoadTagihan())
        ..add(const LoadPembayaranHistory()),
      child: const _TagihanPageContent(),
    );
  }
}

class _TagihanPageContent extends StatelessWidget {
  const _TagihanPageContent();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: Text(
            'Keuangan',
            style: TextStyle(
              color: Theme.of(context).textTheme.displayLarge?.color,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: Theme.of(context).textTheme.displayLarge?.color,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          bottom: TabBar(
            tabs: const [
              Tab(text: 'Tagihan'),
              Tab(text: 'Riwayat Pembayaran'),
            ],
            labelColor: isDark ? Colors.blue.shade300 : const Color(0xFF6366F1),
            unselectedLabelColor: isDark ? Colors.grey.shade500 : Colors.grey.shade600,
            indicatorColor: isDark ? Colors.blue.shade300 : const Color(0xFF6366F1),
            indicatorWeight: 3,
          ),
          actions: [
            IconButton(
              icon: Icon(
                Icons.refresh,
                color: isDark ? Colors.blue.shade300 : Theme.of(context).primaryColor,
              ),
              onPressed: () {
                context.read<TagihanBloc>().add(const LoadTagihan());
                context.read<TagihanBloc>().add(const LoadPembayaranHistory());
              },
            ),
          ],
        ),
        body: const TabBarView(
          children: [
            _TagihanTab(),
            _HistoryTab(),
          ],
        ),
      ),
    );
  }
}

class _TagihanTab extends StatelessWidget {
  const _TagihanTab();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<TagihanBloc, TagihanState>(
      builder: (context, state) {
        if (state.status == TagihanStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == TagihanStatus.failure) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 48.sp, color: Colors.red),
                SizedBox(height: 16.h),
                Text(
                  state.message ?? 'Gagal memuat data',
                  style: TextStyle(color: isDark ? Colors.white : Colors.black),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<TagihanBloc>().add(const LoadTagihan());
          },
          child: ListView(
            padding: EdgeInsets.all(16.w),
            children: [
              _buildSummaryCard(context, state),
              SizedBox(height: 24.h),
              Text(
                'Daftar Tagihan',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : const Color(0xFF111827),
                ),
              ),
              SizedBox(height: 12.h),
              if (state.tagihanList.isEmpty)
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 40.h),
                    child: Column(
                      children: [
                        Icon(
                          Icons.receipt_long_outlined, 
                          size: 64.sp, 
                          color: isDark ? Colors.grey.shade600 : Colors.grey.shade300,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'Tidak ada tagihan',
                          style: TextStyle(
                            color: isDark ? const Color(0xFF94A3B8) : Colors.grey,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...state.tagihanList.map((tagihan) => _buildTagihanCard(context, tagihan)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSummaryCard(BuildContext context, TagihanState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark 
              ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
              : [const Color(0xFF0EA5E9), const Color(0xFF38BDF8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.black : const Color(0xFF0EA5E9)).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sisa Tagihan',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            currencyFormat.format(state.totalBelumDibayar),
            style: TextStyle(
              color: Colors.white,
              fontSize: 32.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              _buildSummaryItem('Total Tagihan', state.totalTagihan),
              Container(
                height: 30.h,
                width: 1,
                color: Colors.white.withOpacity(0.3),
                margin: EdgeInsets.symmetric(horizontal: 16.w),
              ),
              _buildSummaryItem('Sudah Dibayar', state.totalDibayar),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, double amount) {
    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 12.sp,
          ),
        ),
        Text(
          currencyFormat.format(amount),
          style: TextStyle(
            color: Colors.white,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTagihanCard(BuildContext context, Tagihan tagihan) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    final dateFormat = DateFormat('dd MMM yyyy');

    final isLunas = tagihan.statusBayar == 'Lunas';
    final isJatuhTempo = !isLunas && 
        tagihan.tanggalJatuhTempo.isBefore(DateTime.now());

    Color statusColor;
    if (isLunas) {
      statusColor = const Color(0xFF10B981);
    } else if (isJatuhTempo) {
      statusColor = const Color(0xFFEF4444);
    } else {
      statusColor = const Color(0xFFF59E0B);
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.transparent,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tagihan.jenisTagihan,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : const Color(0xFF111827),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  tagihan.statusBayar,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            tagihan.semester,
            style: TextStyle(
              fontSize: 13.sp,
              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF6B7280),
            ),
          ),
          Divider(
            height: 24.h,
            color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade200,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Jatuh Tempo',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: isDark ? const Color(0xFF64748B) : const Color(0xFF9CA3AF),
                    ),
                  ),
                  Text(
                    dateFormat.format(tagihan.tanggalJatuhTempo),
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF374151),
                    ),
                  ),
                ],
              ),
              Text(
                currencyFormat.format(tagihan.jumlah),
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.blue.shade300 : const Color(0xFF0EA5E9),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HistoryTab extends StatelessWidget {
  const _HistoryTab();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<TagihanBloc, TagihanState>(
      builder: (context, state) {
        if (state.historyList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.history, 
                  size: 64.sp, 
                  color: isDark ? Colors.grey.shade600 : Colors.grey[300],
                ),
                SizedBox(height: 16.h),
                Text(
                  'Belum ada riwayat pembayaran',
                  style: TextStyle(color: isDark ? const Color(0xFF94A3B8) : Colors.grey[500]),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: state.historyList.length,
          itemBuilder: (context, index) {
            return _buildHistoryCard(context, state.historyList[index]);
          },
        );
      },
    );
  }

  Widget _buildHistoryCard(BuildContext context, PembayaranHistory history) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    final dateFormat = DateFormat('dd MMM yyyy HH:mm');

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.transparent,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child:  Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Color(0xFF10B981)),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pembayaran Berhasil',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF111827),
                  ),
                ),
                Text(
                  dateFormat.format(history.tanggalBayar),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF6B7280),
                  ),
                ),
                SizedBox(height: 4.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    history.metodeBayar,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF4B5563),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Text(
            currencyFormat.format(history.jumlahBayar),
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF10B981),
            ),
          ),
        ],
      ),
    );
  }
}
