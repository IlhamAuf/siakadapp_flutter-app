import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/injection.dart';
import '../../../kelas/domain/entities/kelas.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenTugasListPage extends StatelessWidget {
  final int kelasId;
  final Kelas? kelas;

  const DosenTugasListPage({
    super.key,
    required this.kelasId,
    this.kelas,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadTugasKelas(kelasId)),
      child: _DosenTugasListView(kelasId: kelasId, kelas: kelas),
    );
  }
}

class _DosenTugasListView extends StatelessWidget {
  final int kelasId;
  final Kelas? kelas;

  const _DosenTugasListView({
    required this.kelasId,
    this.kelas,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF6366F1),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tugas',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            if (kelas != null)
              Text(
                kelas!.mataKuliah?.namaMk ?? '',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
              ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<DosenPortalBloc>().add(LoadTugasKelas(kelasId));
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.go('/dosen/tugas/$kelasId/create', extra: kelas);
        },
        backgroundColor: const Color(0xFF6366F1),
        icon: const Icon(Icons.add),
        label: const Text('Buat Tugas'),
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
          final tugasList = state.tugasMap[kelasId] ?? [];

          if (state.status == DosenStatus.loading && tugasList.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (tugasList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.assignment_outlined,
                    size: 64.sp,
                    color: Colors.grey[400],
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Belum ada tugas',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Tap tombol + untuk membuat tugas',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<DosenPortalBloc>().add(LoadTugasKelas(kelasId));
            },
            child: ListView.separated(
              padding: EdgeInsets.all(16.w),
              itemCount: tugasList.length,
              separatorBuilder: (context, index) => SizedBox(height: 12.h),
              itemBuilder: (context, index) {
                final tugas = tugasList[index];
                return _buildTugasCard(context, tugas);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildTugasCard(BuildContext context, tugas) {
    // Parse deadline
    DateTime? deadlineDate;
    try {
      deadlineDate = DateTime.parse(tugas.deadline);
    } catch (e) {
      // ignore
    }

    final isOverdue = deadlineDate != null && deadlineDate.isBefore(DateTime.now());
    
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isOverdue ? Colors.red.shade200 : Colors.grey.shade200),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: _getJenisColor(tugas.jenis).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: _getJenisColor(tugas.jenis)),
                  ),
                  child: Text(
                    tugas.jenis,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.bold,
                      color: _getJenisColor(tugas.jenis),
                    ),
                  ),
                ),
                const Spacer(),
                // Action menu
                PopupMenuButton(
                  icon: Icon(Icons.more_vert, size: 20.sp),
                  onSelected: (value) {
                    if (value == 'submissions') {
                      context.push('/dosen/nilai/$kelasId/${tugas.tugasId}');
                    } else if (value == 'edit') {
                      _showEditTugasDialog(context, tugas);
                    } else if (value == 'delete') {
                      _showDeleteTugasConfirmation(context, tugas);
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'submissions',
                      child: Row(
                        children: [
                          Icon(Icons.people_alt_outlined, size: 18.sp, color: Colors.blue),
                          SizedBox(width: 8.w),
                          const Text('Lihat Pengumpulan'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, size: 18.sp),
                          SizedBox(width: 8.w),
                          const Text('Edit'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, size: 18.sp, color: Colors.red),
                          SizedBox(width: 8.w),
                          const Text('Hapus', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
                if (isOverdue)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.warning, size: 12.sp, color: Colors.red),
                        SizedBox(width: 4.w),
                        Text(
                          'Terlambat',
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              tugas.judul,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15.sp,
                color: const Color(0xFF1F2937),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              tugas.deskripsi,
              style: TextStyle(
                fontSize: 13.sp,
                color: const Color(0xFF6B7280),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 12.h),
            Divider(),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 14.sp, color: isOverdue ? Colors.red : const Color(0xFF6366F1)),
                SizedBox(width: 6.w),
                Text(
                  deadlineDate != null
                      ? 'Deadline: ${DateFormat('dd MMM yyyy, HH:mm').format(deadlineDate)}'
                      : 'Deadline: ${tugas.deadline}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: isOverdue ? Colors.red : const Color(0xFF6B7280),
                    fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showEditTugasDialog(BuildContext context, tugas) {
    final judulController = TextEditingController(text: tugas.judul);
    final deskripsiController = TextEditingController(text: tugas.deskripsi);
    final deadlineController = TextEditingController(text: tugas.deadline);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Tugas'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: judulController,
                decoration: const InputDecoration(labelText: 'Judul'),
              ),
              SizedBox(height: 8.h),
              TextField(
                controller: deskripsiController,
                decoration: const InputDecoration(labelText: 'Deskripsi'),
                maxLines: 3,
              ),
              SizedBox(height: 8.h),
              TextField(
                controller: deadlineController,
                decoration: const InputDecoration(
                  labelText: 'Deadline',
                  hintText: 'YYYY-MM-DD HH:mm:ss',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<DosenPortalBloc>().add(UpdateTugas(
                tugasId: tugas.tugasId,
                judul: judulController.text,
                deskripsi: deskripsiController.text,
                deadline: deadlineController.text,
              ));
              Navigator.pop(dialogContext);
              // Refresh
              context.read<DosenPortalBloc>().add(LoadTugasKelas(kelasId));
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showDeleteTugasConfirmation(BuildContext context, tugas) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Tugas'),
        content: Text('Yakin ingin menghapus tugas "${tugas.judul}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              context.read<DosenPortalBloc>().add(DeleteTugas(tugas.tugasId, kelasId));
              Navigator.pop(dialogContext);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  Color _getJenisColor(String jenis) {
    switch (jenis.toLowerCase()) {
      case 'uts':
        return const Color(0xFFEF4444);
      case 'uas':
        return const Color(0xFFDC2626);
      case 'kuis':
        return const Color(0xFFF59E0B);
      case 'proyek':
        return const Color(0xFF8B5CF6);
      case 'tugas':
      default:
        return const Color(0xFF6366F1);
    }
  }
}
