import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/krs.dart';
import '../bloc/krs_bloc.dart';
import '../bloc/krs_event.dart';

class KrsDetailPage extends StatelessWidget {
  final Krs krs;

  const KrsDetailPage({super.key, required this.krs});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail KRS'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailItem('Mahasiswa', krs.mahasiswa?.namaMahasiswa ?? '-'),
            _buildDetailItem('NIM', krs.mahasiswa?.nim ?? '-'),
            _buildDetailItem('Mata Kuliah', krs.mataKuliah?.namaMk ?? '-'),
            _buildDetailItem('Kelas', krs.kelas?.namaKelas ?? '-'),
            _buildDetailItem('Dosen', krs.kelas?.dosen?.namaDosen ?? '-'),
            _buildDetailItem('Status', krs.statusPersetujuan),
            SizedBox(height: 24.h),
            if (krs.statusPersetujuan == 'Diajukan')
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: 'Setujui',
                      onPressed: () {
                        context.read<KrsBloc>().add(ApproveKrsEvent(
                          krs.krsId,
                          'Disetujui',
                          true,
                        ));
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: AppButton(
                      text: 'Tolak',
                      backgroundColor: Colors.red,
                      onPressed: () {
                        context.read<KrsBloc>().add(ApproveKrsEvent(
                          krs.krsId,
                          'Ditolak',
                          false,
                        ));
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
