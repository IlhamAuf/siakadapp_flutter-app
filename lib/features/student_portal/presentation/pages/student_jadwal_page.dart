import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import '../../../jadwal/presentation/bloc/jadwal_bloc.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../../core/theme/app_colors.dart';

class StudentJadwalPage extends StatelessWidget {
  const StudentJadwalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<JadwalBloc>()..add(LoadJadwal()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Jadwal Kuliah'),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
        ),
        body: BlocBuilder<JadwalBloc, JadwalState>(
          builder: (context, state) {
            if (state.status == JadwalStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.status == JadwalStatus.failure) {
              return Center(child: Text(state.message ?? 'Gagal memuat jadwal'));
            } else if (state.status == JadwalStatus.success) {
              if (state.jadwalList.isEmpty) {
                return const Center(child: Text('Belum ada jadwal kuliah'));
              }
              return ListView.separated(
                padding: EdgeInsets.all(16.w),
                itemCount: state.jadwalList.length,
                separatorBuilder: (context, index) => SizedBox(height: 12.h),
                itemBuilder: (context, index) {
                  final jadwal = state.jadwalList[index];
                  return _JadwalCard(jadwal: jadwal);
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _JadwalCard extends StatelessWidget {
  final JadwalModel jadwal;

  const _JadwalCard({required this.jadwal});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border(
          left: BorderSide(
            color: AppColors.primary,
            width: 4.w,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  jadwal.hari,
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                  ),
                ),
              ),
              Text(
                '${jadwal.jamMulai} - ${jadwal.jamSelesai}',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            jadwal.mataKuliah,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            '${jadwal.kodeMk} • ${jadwal.sks} SKS • Kelas ${jadwal.namaKelas}',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Icon(Icons.person_outline, size: 16.sp, color: Colors.grey),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(
                  jadwal.dosen,
                  style: TextStyle(fontSize: 12.sp),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Icons.room_outlined, size: 16.sp, color: Colors.grey),
              SizedBox(width: 4.w),
              Text(
                jadwal.ruangan,
                style: TextStyle(fontSize: 12.sp),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
