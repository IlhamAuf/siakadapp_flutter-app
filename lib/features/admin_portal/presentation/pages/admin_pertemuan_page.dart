import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../bloc/admin_bloc.dart';
import '../bloc/admin_event.dart';
import '../bloc/admin_state.dart';
import '../../data/models/admin_pertemuan_model.dart';

class AdminPertemuanPage extends StatelessWidget {
  const AdminPertemuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AdminPortalBloc>()
        ..add(const LoadPertemuanList())
        ..add(const LoadAllJadwal()),
      child: const _AdminPertemuanView(),
    );
  }
}

class _AdminPertemuanView extends StatelessWidget {
  const _AdminPertemuanView();

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Admin - Pertemuan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dashboard'),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        foregroundColor: Theme.of(context).textTheme.displayLarge?.color,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDialog(context),
        backgroundColor: const Color(0xFF6366F1),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<AdminPortalBloc, AdminState>(
        builder: (context, state) {
          if (state.status == AdminStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == AdminStatus.failure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64.sp, color: Colors.red),
                  SizedBox(height: 16.h),
                  Text(state.message ?? 'Terjadi kesalahan'),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    onPressed: () {
                      context.read<AdminPortalBloc>().add(const LoadPertemuanList());
                    },
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          if (state.pertemuanList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.groups_outlined, size: 64.sp, color: Colors.grey),
                  SizedBox(height: 16.h),
                  Text(
                    'Belum ada pertemuan',
                    style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<AdminPortalBloc>().add(const LoadPertemuanList());
            },
            child: ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: state.pertemuanList.length,
              itemBuilder: (context, index) {
                final pertemuan = state.pertemuanList[index];
                return _buildPertemuanCard(context, pertemuan, isDarkMode);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildPertemuanCard(BuildContext context, AdminPertemuanModel pertemuan, bool isDarkMode) {
    Color statusColor;
    IconData statusIcon;

    switch (pertemuan.status.toLowerCase()) {
      case 'berlangsung':
        statusColor = Colors.green;
        statusIcon = Icons.play_circle;
        break;
      case 'selesai':
        statusColor = Colors.blue;
        statusIcon = Icons.check_circle;
        break;
      case 'dibatalkan':
        statusColor = Colors.red;
        statusIcon = Icons.cancel;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.help;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withOpacity(0.2)
                : const Color(0xFF64748B).withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [statusColor.withOpacity(0.8), statusColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(statusIcon, color: Colors.white, size: 24.sp),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${pertemuan.mataKuliah} - Pertemuan ${pertemuan.pertemuanKe}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                        color: Theme.of(context).textTheme.displayLarge?.color,
                      ),
                    ),
                    Text(
                      pertemuan.namaKelas,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  pertemuan.status,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          
          SizedBox(height: 12.h),
          
          // Info
          Row(
            children: [
              Icon(Icons.person_outline, size: 16.sp, color: Colors.grey),
              SizedBox(width: 6.w),
              Text(
                pertemuan.dosenNama ?? 'N/A',
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
              SizedBox(width: 16.w),
              Icon(Icons.calendar_today_outlined, size: 16.sp, color: Colors.grey),
              SizedBox(width: 6.w),
              Text(
                pertemuan.tanggalPertemuan ?? '-',
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
            ],
          ),

          if (pertemuan.topikMateri != null && pertemuan.topikMateri!.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Text(
              'Topik: ${pertemuan.topikMateri}',
              style: TextStyle(fontSize: 13.sp, fontStyle: FontStyle.italic),
            ),
          ],

          SizedBox(height: 12.h),
          
          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (pertemuan.status.toLowerCase() != 'dibatalkan') ...[
                TextButton.icon(
                  onPressed: () => _showEditDialog(context, pertemuan),
                  icon: Icon(Icons.edit, size: 18.sp),
                  label: const Text('Edit'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF6366F1),
                  ),
                ),
              ],
              if (pertemuan.status.toLowerCase() == 'selesai') ...[
                TextButton.icon(
                  onPressed: () => _showRestartConfirmation(context, pertemuan),
                  icon: Icon(Icons.refresh, size: 18.sp),
                  label: const Text('Restart'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.orange,
                  ),
                ),
              ],
              if (pertemuan.status.toLowerCase() == 'berlangsung') ...[
                TextButton.icon(
                  onPressed: () => _showCancelConfirmation(context, pertemuan),
                  icon: Icon(Icons.cancel_outlined, size: 18.sp),
                  label: const Text('Batalkan'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.red,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  void _showCreateDialog(BuildContext context) {
    int? selectedKelasId;
    final pertemuanKeController = TextEditingController();
    final tanggalController = TextEditingController(
      text: DateTime.now().toIso8601String().split('T')[0]
    );
    final topikController = TextEditingController();
    final catatanController = TextEditingController();
    final jamMulaiController = TextEditingController();
    final jamSelesaiController = TextEditingController();
    String status = 'Scheduled';

    final allJadwal = context.read<AdminPortalBloc>().state.allJadwalList;
    // Extract unique classes
    final uniqueClasses = <int, String>{};
    for (var j in allJadwal) {
      uniqueClasses[j.kelasId] = '${j.mataKuliah} - ${j.namaKelas}';
    }

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Buat Pertemuan Manual'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  value: selectedKelasId,
                  decoration: const InputDecoration(labelText: 'Pilih Kelas'),
                  items: uniqueClasses.entries.map((e) {
                    return DropdownMenuItem(
                      value: e.key,
                      child: Text(e.value, overflow: TextOverflow.ellipsis),
                    );
                  }).toList(),
                  onChanged: (val) => setState(() => selectedKelasId = val),
                  isExpanded: true,
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: pertemuanKeController,
                  decoration: const InputDecoration(labelText: 'Pertemuan Ke'),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: tanggalController,
                  decoration: const InputDecoration(
                    labelText: 'Tanggal (YYYY-MM-DD)',
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                  readOnly: true,
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() {
                        tanggalController.text = picked.toIso8601String().split('T')[0];
                      });
                    }
                  },
                ),
                SizedBox(height: 12.h),
                DropdownButtonFormField<String>(
                  value: status,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: ['Scheduled', 'Ongoing', 'Completed'].map((s) {
                    return DropdownMenuItem(value: s, child: Text(s));
                  }).toList(),
                  onChanged: (val) => setState(() => status = val!),
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: jamMulaiController,
                        decoration: const InputDecoration(labelText: 'Jam Mulai (HH:MM)', hintText: '08:00'),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: TextField(
                        controller: jamSelesaiController,
                        decoration: const InputDecoration(labelText: 'Jam Selesai (HH:MM)', hintText: '10:00'),
                      ),
                    ),
                  ],
                ),
                 SizedBox(height: 12.h),
                TextField(
                  controller: topikController,
                  decoration: const InputDecoration(labelText: 'Topik Materi'),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: catatanController,
                  decoration: const InputDecoration(labelText: 'Catatan Dosen'),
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
                if (selectedKelasId == null || pertemuanKeController.text.isEmpty) {
                   ScaffoldMessenger.of(context).showSnackBar(
                     const SnackBar(content: Text('Kelas dan Pertemuan Ke harus diisi')),
                   );
                   return; 
                }
                
                context.read<AdminPortalBloc>().add(CreatePertemuan(
                  kelasId: selectedKelasId!,
                  pertemuanKe: int.parse(pertemuanKeController.text),
                  tanggalPertemuan: tanggalController.text,
                  jamMulai: jamMulaiController.text.isNotEmpty ? jamMulaiController.text : null,
                  jamSelesai: jamSelesaiController.text.isNotEmpty ? jamSelesaiController.text : null,
                  status: status,
                  topikMateri: topikController.text,
                  catatanDosen: catatanController.text,
                ));
                Navigator.pop(dialogContext);
              },
              child: const Text('Buat'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, AdminPertemuanModel pertemuan) {
    final topikController = TextEditingController(text: pertemuan.topikMateri ?? '');
    final catatanController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Edit Pertemuan ${pertemuan.pertemuanKe}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: topikController,
              decoration: const InputDecoration(
                labelText: 'Topik Materi',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: catatanController,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AdminPortalBloc>().add(UpdatePertemuan(
                pertemuanId: pertemuan.pertemuanId,
                topikMateri: topikController.text,
                catatanDosen: catatanController.text.isNotEmpty ? catatanController.text : null,
              ));
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6366F1),
              foregroundColor: Colors.white,
            ),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showRestartConfirmation(BuildContext context, AdminPertemuanModel pertemuan) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Restart Pertemuan'),
        content: Text(
          'Restart pertemuan ke-${pertemuan.pertemuanKe}?\n\nStatus akan diubah menjadi "Berlangsung" dan mahasiswa akan bisa absen lagi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AdminPortalBloc>().add(RestartPertemuan(pertemuan.pertemuanId));
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Restart'),
          ),
        ],
      ),
    );
  }

  void _showCancelConfirmation(BuildContext context, AdminPertemuanModel pertemuan) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Batalkan Pertemuan'),
        content: Text(
          'Batalkan pertemuan ke-${pertemuan.pertemuanKe}?\n\nPertemuan yang dibatalkan tidak dapat diakses lagi oleh mahasiswa.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AdminPortalBloc>().add(CancelPertemuan(pertemuan.pertemuanId));
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Ya, Batalkan'),
          ),
        ],
      ),
    );
  }
}
