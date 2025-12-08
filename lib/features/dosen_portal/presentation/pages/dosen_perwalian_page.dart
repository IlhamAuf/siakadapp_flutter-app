import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../krs/data/models/krs_model.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenPerwalianPage extends StatelessWidget {
  const DosenPerwalianPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadAllKrs()),
      child: const _DosenPerwalianView(),
    );
  }
}

class _DosenPerwalianView extends StatefulWidget {
  const _DosenPerwalianView();

  @override
  State<_DosenPerwalianView> createState() => _DosenPerwalianViewState();
}

class _DosenPerwalianViewState extends State<_DosenPerwalianView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF6366F1),
        title: const Text(
          'Perwalian & KRS',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<DosenPortalBloc>().add(LoadAllKrs());
            },
          ),
        ],
      ),
      body: BlocConsumer<DosenPortalBloc, DosenState>(
        listener: (context, state) {
          if (state.message != null) {
            final isError = state.status == DosenStatus.failure;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: isError ? Colors.red : Colors.green,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          final krsList = state.krsList;

          if (state.status == DosenStatus.loading && krsList.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (krsList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.assignment_turned_in_outlined,
                    size: 64.sp,
                    color: Colors.grey[400],
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Belum ada pengajuan KRS',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<DosenPortalBloc>().add(LoadAllKrs());
            },
            child: ListView.separated(
              padding: EdgeInsets.all(16.w),
              itemCount: krsList.length,
              separatorBuilder: (context, index) => SizedBox(height: 12.h),
              itemBuilder: (context, index) {
                final krs = krsList[index];
                return _buildKrsCard(context, krs);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildKrsCard(BuildContext context, KrsModel krs) {
    final isApproved = krs.statusPersetujuan?.toLowerCase() == 'approved' || 
                       krs.statusPersetujuan?.toLowerCase() == 'disetujui';
    final isRejected = krs.statusPersetujuan?.toLowerCase() == 'rejected' ||
                       krs.statusPersetujuan?.toLowerCase() == 'ditolak';
    final isPending = !isApproved && !isRejected;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Student Info
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: const Color(0xFFE0E7FF),
                  child: Text(
                    (krs.mahasiswa?.namaMahasiswa ?? 'M')[0].toUpperCase(),
                    style: TextStyle(
                      color: const Color(0xFF6366F1),
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        krs.mahasiswa?.namaMahasiswa ?? 'Mahasiswa #${krs.mahasiswaId}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                          color: const Color(0xFF1F2937),
                        ),
                      ),
                      Text(
                        krs.mahasiswa?.nim ?? '-',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                _buildStatusChip(isApproved, isRejected, isPending),
              ],
            ),
            
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: const Divider(),
            ),

            // Course Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mata Kuliah',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        krs.kelas?.mataKuliah?.namaMk ?? '-',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: const Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        '${krs.kelas?.mataKuliah?.kodeMk ?? '-'} • ${krs.kelas?.mataKuliah?.sks ?? 0} SKS',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kelas',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        krs.kelas?.namaKelas ?? '-',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: const Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        krs.tahunAkademik?.namaTahun ?? '-',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            if (krs.catatan != null && krs.catatan!.isNotEmpty) ...[
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.note_outlined, size: 16.sp, color: Colors.grey),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        krs.catatan!,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey[700],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Actions
            if (isPending) ...[
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _showApprovalDialog(context, krs.krsId, false),
                      icon: const Icon(Icons.close, size: 18),
                      label: const Text('Tolak'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _showApprovalDialog(context, krs.krsId, true),
                      icon: const Icon(Icons.check, size: 18),
                      label: const Text('Setujui'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(bool isApproved, bool isRejected, bool isPending) {
    Color color;
    String text;
    IconData icon;

    if (isApproved) {
      color = const Color(0xFF10B981);
      text = 'Disetujui';
      icon = Icons.check_circle;
    } else if (isRejected) {
      color = const Color(0xFFEF4444);
      text = 'Ditolak';
      icon = Icons.cancel;
    } else {
      color = const Color(0xFFF59E0B);
      text = 'Menunggu';
      icon = Icons.schedule;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12.sp, color: color),
          SizedBox(width: 4.w),
          Text(
            text,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  void _showApprovalDialog(BuildContext context, int krsId, bool approve) {
    final catatanController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            approve ? 'Setujui KRS' : 'Tolak KRS',
            style: TextStyle(
              color: approve ? const Color(0xFF10B981) : const Color(0xFFEF4444),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Apakah Anda yakin ingin ${approve ? 'menyetujui' : 'menolak'} pengajuan KRS ini?',
                style: TextStyle(fontSize: 14.sp),
              ),
              SizedBox(height: 16.h),
              AppTextField(
                controller: catatanController,
                label: approve ? 'Catatan (Opsional)' : 'Alasan Penolakan *',
                hint: approve 
                  ? 'Tambahkan catatan untuk mahasiswa...'
                  : 'Jelaskan alasan penolakan (wajib diisi)',
                maxLines: 3,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'Batal',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: approve ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                // Validate rejection reason is required when rejecting
                if (!approve && catatanController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Alasan penolakan wajib diisi'),
                      backgroundColor: Colors.red,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                  return;
                }
                
                context.read<DosenPortalBloc>().add(ApproveKrs(
                  krsId: krsId,
                  disetujui: approve,
                  catatan: catatanController.text,
                ));
                Navigator.pop(dialogContext);
              },
              child: Text(approve ? 'Setujui' : 'Tolak'),
            ),
          ],
        );
      },
    );
  }
}
