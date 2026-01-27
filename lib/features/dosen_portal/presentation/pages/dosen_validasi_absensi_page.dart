import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../data/models/dosen_absensi_model.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

const String _baseUrl = 'https://siakad.yusufsoftware.my.id';

class DosenValidasiAbsensiPage extends StatelessWidget {
  final int pertemuanId;
  final String namaKelas;
  final String mataKuliah;
  final int pertemuanKe;

  const DosenValidasiAbsensiPage({
    super.key,
    required this.pertemuanId,
    this.namaKelas = '',
    this.mataKuliah = '',
    this.pertemuanKe = 0,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadAbsensiPertemuan(pertemuanId)),
      child: _DosenValidasiAbsensiView(
        pertemuanId: pertemuanId,
        namaKelas: namaKelas,
        mataKuliah: mataKuliah,
        pertemuanKe: pertemuanKe,
      ),
    );
  }
}

class _DosenValidasiAbsensiView extends StatelessWidget {
  final int pertemuanId;
  final String namaKelas;
  final String mataKuliah;
  final int pertemuanKe;

  const _DosenValidasiAbsensiView({
    required this.pertemuanId,
    required this.namaKelas,
    required this.mataKuliah,
    required this.pertemuanKe,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Validasi Absensi',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            if (mataKuliah.isNotEmpty)
              Text(
                '$mataKuliah - Pertemuan $pertemuanKe',
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.normal),
              ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        foregroundColor: Theme.of(context).textTheme.displayLarge?.color,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<DosenPortalBloc>().add(LoadAbsensiPertemuan(pertemuanId));
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: BlocConsumer<DosenPortalBloc, DosenState>(
        listener: (context, state) {
          if (state.status == DosenStatus.success && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
              ),
            );
          } else if (state.status == DosenStatus.failure && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.status == DosenStatus.loading && 
              (state.absensiPertemuanMap[pertemuanId] == null || state.absensiPertemuanMap[pertemuanId]!.isEmpty)) {
            return const Center(child: CircularProgressIndicator());
          }

          final absensiList = state.absensiPertemuanMap[pertemuanId] ?? [];

          if (absensiList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 64.sp,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Belum ada absensi untuk pertemuan ini',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Mahasiswa belum melakukan absensi',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            );
          }

          // Calculate stats
          final totalAbsensi = absensiList.length;
          final totalValidated = absensiList.where((a) => a.isValidated).length;
          final totalValid = absensiList.where((a) => a.validationStatus == 'Valid').length;
          final totalInvalid = absensiList.where((a) => a.validationStatus == 'Invalid').length;
          final totalPending = totalAbsensi - totalValidated;

          return Column(
            children: [
              // Stats Card
              _buildStatsCard(context, isDarkMode, totalAbsensi, totalValidated, totalValid, totalInvalid, totalPending),
              
              // Absensi List
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<DosenPortalBloc>().add(LoadAbsensiPertemuan(pertemuanId));
                  },
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    itemCount: absensiList.length,
                    itemBuilder: (context, index) {
                      final absensi = absensiList[index];
                      return _buildAbsensiCard(context, absensi, isDarkMode);
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: BlocBuilder<DosenPortalBloc, DosenState>(
        builder: (context, state) {
          final absensiList = state.absensiPertemuanMap[pertemuanId] ?? [];
          final hasUnvalidated = absensiList.any((a) => !a.isValidated);
          
          if (!hasUnvalidated) return const SizedBox.shrink();

          return FloatingActionButton.extended(
            onPressed: () => _showBulkValidateDialog(context, absensiList),
            backgroundColor: const Color(0xFF6366F1),
            icon: const Icon(Icons.check_circle, color: Colors.white),
            label: const Text('Validasi Semua', style: TextStyle(color: Colors.white)),
          );
        },
      ),
    );
  }

  Widget _buildStatsCard(
    BuildContext context,
    bool isDarkMode,
    int total,
    int validated,
    int valid,
    int invalid,
    int pending,
  ) {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF6366F1),
            const Color(0xFF8B5CF6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Total', total, Icons.people, Colors.white),
          _buildStatItem('Valid', valid, Icons.check_circle, Colors.greenAccent),
          _buildStatItem('Invalid', invalid, Icons.cancel, Colors.redAccent),
          _buildStatItem('Pending', pending, Icons.pending, Colors.yellowAccent),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, int value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24.sp),
        SizedBox(height: 4.h),
        Text(
          value.toString(),
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget _buildAbsensiCard(BuildContext context, DosenAbsensiModel absensi, bool isDarkMode) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withOpacity(0.2)
                : const Color(0xFF64748B).withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: Photo + Name + Status
            Row(
              children: [
                // Photo
                GestureDetector(
                  onTap: () {
                    if (absensi.fotoUrl != null) {
                      _showPhotoDialog(context, absensi.fotoUrl!);
                    }
                  },
                  child: Container(
                    width: 60.w,
                    height: 60.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: Colors.grey[300],
                    ),
                    child: absensi.fotoUrl != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: Image.network(
                              _getFullPhotoUrl(absensi.fotoUrl!),
                              fit: BoxFit.cover,
                              width: 60.w,
                              height: 60.w,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.person, size: 32.sp, color: Colors.grey);
                              },
                            ),
                          )
                        : Icon(Icons.person, size: 32.sp, color: Colors.grey),
                  ),
                ),
                SizedBox(width: 12.w),
                
                // Name and Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        absensi.mahasiswaNama,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.displayLarge?.color,
                        ),
                      ),
                      if (absensi.mahasiswaNim != null)
                        Text(
                          absensi.mahasiswaNim!,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                        ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          _buildStatusChip(absensi.statusKehadiran),
                          SizedBox(width: 8.w),
                          if (absensi.isValidated)
                            _buildValidationChip(absensi.validationStatus ?? 'Unknown'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12.h),
            
            // Info Row: Time + Location
            Row(
              children: [
                Icon(Icons.access_time, size: 16.sp, color: Colors.blue),
                SizedBox(width: 4.w),
                Text(
                  _formatTime(absensi.waktuAbsen),
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                ),
                SizedBox(width: 16.w),
                Icon(Icons.location_on, size: 16.sp, color: Colors.red),
                SizedBox(width: 4.w),
                Expanded(
                  child: Text(
                    absensi.latitude != null && absensi.longitude != null
                        ? '${absensi.latitude!.toStringAsFixed(4)}, ${absensi.longitude!.toStringAsFixed(4)}'
                        : 'Lokasi tidak tersedia',
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12.h),
            
            // Validation Buttons
            if (!absensi.isValidated)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _validateAbsensi(context, absensi.absensiId, true),
                      icon: const Icon(Icons.check, color: Colors.green),
                      label: const Text('Valid', style: TextStyle(color: Colors.green)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.green),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _validateAbsensi(context, absensi.absensiId, false),
                      icon: const Icon(Icons.close, color: Colors.red),
                      label: const Text('Invalid', style: TextStyle(color: Colors.red)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                    ),
                  ),
                ],
              )
            else
              // Already validated display
              Container(
                padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
                decoration: BoxDecoration(
                  color: absensi.validationStatus == 'Valid'
                      ? Colors.green.withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      absensi.validationStatus == 'Valid' ? Icons.check_circle : Icons.cancel,
                      color: absensi.validationStatus == 'Valid' ? Colors.green : Colors.red,
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Divalidasi: ${absensi.validationStatus}',
                      style: TextStyle(
                        color: absensi.validationStatus == 'Valid' ? Colors.green : Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (absensi.validatedByNama != null) ...[
                      Text(
                        ' oleh ${absensi.validatedByNama}',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color chipColor;
    switch (status.toLowerCase()) {
      case 'hadir':
        chipColor = Colors.green;
        break;
      case 'izin':
        chipColor = Colors.blue;
        break;
      case 'sakit':
        chipColor = Colors.orange;
        break;
      case 'alpha':
        chipColor = Colors.red;
        break;
      default:
        chipColor = Colors.grey;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: chipColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(color: chipColor, width: 1),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10.sp,
          color: chipColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildValidationChip(String status) {
    final isValid = status == 'Valid';
    final color = isValid ? Colors.green : Colors.red;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isValid ? Icons.check : Icons.close,
            size: 12.sp,
            color: color,
          ),
          SizedBox(width: 2.w),
          Text(
            status,
            style: TextStyle(
              fontSize: 10.sp,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(String? timestamp) {
    if (timestamp == null) return '-';
    try {
      final dateTime = DateTime.parse(timestamp);
      final hour = dateTime.hour.toString().padLeft(2, '0');
      final minute = dateTime.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } catch (e) {
      return timestamp;
    }
  }

  String _getFullPhotoUrl(String photoUrl) {
    if (photoUrl.startsWith('http://') || photoUrl.startsWith('https://')) {
      return photoUrl;
    }
    return '$_baseUrl$photoUrl';
  }

  void _validateAbsensi(BuildContext context, int absensiId, bool isValid) {
    context.read<DosenPortalBloc>().add(
      ValidateSingleAbsensi(
        absensiId: absensiId,
        isValid: isValid,
        pertemuanId: pertemuanId,
      ),
    );
  }

  void _showPhotoDialog(BuildContext context, String photoUrl) {
    final fullUrl = _getFullPhotoUrl(photoUrl);
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppBar(
              title: const Text('Foto Absensi'),
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            Image.network(
              fullUrl,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return SizedBox(
                  height: 200.h,
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return SizedBox(
                  height: 200.h,
                  child: const Center(
                    child: Icon(Icons.error_outline, size: 48, color: Colors.red),
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }

  void _showBulkValidateDialog(BuildContext context, List<DosenAbsensiModel> absensiList) {
    final unvalidatedList = absensiList.where((a) => !a.isValidated).toList();
    
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Bulk Validasi Absensi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${unvalidatedList.length} absensi belum divalidasi.'),
            SizedBox(height: 16.h),
            const Text('Pilih aksi:'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final validations = unvalidatedList
                  .map((a) => {'absensi_id': a.absensiId, 'is_valid': false})
                  .toList();
              context.read<DosenPortalBloc>().add(
                BulkValidateAbsensi(
                  pertemuanId: pertemuanId,
                  validations: validations,
                ),
              );
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Semua Invalid'),
          ),
          ElevatedButton(
            onPressed: () {
              final validations = unvalidatedList
                  .map((a) => {'absensi_id': a.absensiId, 'is_valid': true})
                  .toList();
              context.read<DosenPortalBloc>().add(
                BulkValidateAbsensi(
                  pertemuanId: pertemuanId,
                  validations: validations,
                ),
              );
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Semua Valid'),
          ),
        ],
      ),
    );
  }
}
