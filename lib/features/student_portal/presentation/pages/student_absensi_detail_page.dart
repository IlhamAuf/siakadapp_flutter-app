import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../../absensi/presentation/bloc/absensi_bloc.dart';
import '../../../absensi/data/models/absensi_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../../features/krs/domain/entities/krs.dart';

class StudentAbsensiDetailPage extends StatefulWidget {
  final String krsId;
  final dynamic krs; // KRS data or JadwalModel

  const StudentAbsensiDetailPage({
    super.key,
    required this.krsId,
    this.krs,
  });

  @override
  State<StudentAbsensiDetailPage> createState() => _StudentAbsensiDetailPageState();
}

class _StudentAbsensiDetailPageState extends State<StudentAbsensiDetailPage> {

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocProvider(
      create: (context) => GetIt.I<AbsensiBloc>()..add(LoadAbsensiByKrs(int.parse(widget.krsId))),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(
            'Detail Absensi',
            style: TextStyle(
              color: Theme.of(context).textTheme.displayLarge?.color,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: Theme.of(context).textTheme.displayLarge?.color,
            ),
            onPressed: () => context.pop(),
          ),
        ),
        body: BlocBuilder<AbsensiBloc, AbsensiState>(
          builder: (context, state) {
            if (state is AbsensiLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is AbsensiFailure) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(24.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64.sp,
                        color: Colors.red,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'Gagal Memuat Data',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isDark ? const Color(0xFFCBD5E1) : Colors.grey,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.read<AbsensiBloc>().add(
                                LoadAbsensiByKrs(int.parse(widget.krsId)),
                              );
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Coba Lagi'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDark ? const Color(0xFF1E40AF) : null,
                          foregroundColor: isDark ? Colors.white : null,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state is AbsensiByKrsLoaded) {
              final absensiList = state.absensiList;
              
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<AbsensiBloc>().add(
                        LoadAbsensiByKrs(int.parse(widget.krsId)),
                      );
                  await Future.delayed(const Duration(seconds: 1));
                },
                child: ListView(
                  padding: EdgeInsets.all(16.w),
                  children: [
                    // Course Info Card
                    if (widget.krs != null) _CourseInfoCard(krs: widget.krs),
                    
                    SizedBox(height: 20.h),
                    
                    // Section Header
                    Row(
                      children: [
                        Container(
                          width: 4.w,
                          height: 24.h,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: isDark
                                  ? [const Color(0xFF38BDF8), const Color(0xFF818CF8)]
                                  : [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          'Riwayat Kehadiran',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : const Color(0xFF1F2937),
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 16.h),
                    
                    // Absensi List
                    if (absensiList.isEmpty)
                      Card(
                        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                        child: Padding(
                          padding: EdgeInsets.all(32.w),
                          child: Column(
                            children: [
                              Icon(
                                Icons.event_busy,
                                size: 64.sp,
                                color: isDark ? Colors.grey.shade600 : Colors.grey,
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                'Belum Ada Data Absensi',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'Belum ada riwayat kehadiran untuk mata kuliah ini',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: isDark ? const Color(0xFFCBD5E1) : Colors.grey,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      ...absensiList.map((absensi) {
                        return _AbsensiCard(absensi: absensi);
                      }).toList(),
                    
                    SizedBox(height: 100.h),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: Padding(
          padding: EdgeInsets.only(bottom: 70.h),
          child: BlocBuilder<AbsensiBloc, AbsensiState>(
            builder: (context, state) {
              if (state is AbsensiByKrsLoaded && state.nextMeeting != null) {
                final next = state.nextMeeting!;
                
                if (!next.isEligible) {
                  return FloatingActionButton.extended(
                    onPressed: null,
                    label: Text(next.info),
                    icon: const Icon(Icons.block),
                    backgroundColor: isDark ? Colors.grey.shade800 : Colors.grey,
                  );
                }

                return FloatingActionButton.extended(
                  onPressed: () async {
                    final result = await context.push(
                      '/student/absensi/detail/${widget.krsId}/form', 
                      extra: {
                        'krs': widget.krs,
                        'pertemuanKe': next.nextPertemuan,
                      },
                    );
                    
                    if (result == true && context.mounted) {
                      context.read<AbsensiBloc>().add(LoadAbsensiByKrs(int.parse(widget.krsId)));
                    }
                  },
                  label: Text('Absen Pertemuan ${next.nextPertemuan}'),
                  icon: const Icon(Icons.camera_alt),
                  backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                );
              }
              
              return const SizedBox.shrink(); 
            },
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }
}

class _CourseInfoCard extends StatelessWidget {
  final dynamic krs;

  const _CourseInfoCard({required this.krs});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    String namaMk = 'N/A';
    String kodeMk = 'N/A';
    String namaDosen = 'N/A';
    String sks = '0';

    if (krs is JadwalModel) {
      final jadwal = krs as JadwalModel;
      namaMk = jadwal.mataKuliah;
      kodeMk = jadwal.kodeMk;
      namaDosen = jadwal.dosen;
      sks = jadwal.sks.toString();
    } else if (krs is Krs) {
       final krsData = krs as Krs;
       namaMk = krsData.kelas?.mataKuliah?.namaMk ?? 'N/A';
       kodeMk = krsData.kelas?.mataKuliah?.kodeMk ?? 'N/A';
       namaDosen = krsData.kelas?.dosen?.namaDosen ?? 'N/A';
       sks = (krsData.kelas?.mataKuliah?.sks ?? 0).toString();
    } else if (krs is Map<String, dynamic>) {
       final kelas = krs['kelas'] as Map<String, dynamic>?;
       final mataKuliah = kelas?['mata_kuliah'] as Map<String, dynamic>?;
       final dosen = kelas?['dosen'] as Map<String, dynamic>?;
       
       namaMk = mataKuliah?['nama_mk'] ?? 'N/A';
       kodeMk = mataKuliah?['kode_mk'] ?? 'N/A';
       namaDosen = dosen?['nama_dosen'] ?? 'N/A';
       sks = (mataKuliah?['sks'] ?? 0).toString();
    } else {
       try {
         namaMk = krs.kelas?.mataKuliah?.namaMk ?? 'N/A';
         kodeMk = krs.kelas?.mataKuliah?.kodeMk ?? 'N/A';
         namaDosen = krs.kelas?.dosen?.namaDosen ?? 'N/A';
         sks = (krs.kelas?.mataKuliah?.sks ?? 0).toString();
       } catch (_) {}
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
              : [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.black : const Color(0xFF6366F1)).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.book,
                    color: Colors.white,
                    size: 24.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        namaMk,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        kodeMk,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.person_outline,
                    color: Colors.white,
                    size: 16.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      namaDosen,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13.sp,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '$sks SKS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AbsensiCard extends StatelessWidget {
  final AbsensiModel absensi;

  const _AbsensiCard({required this.absensi});

  Color _getStatusColor() {
    switch (absensi.statusKehadiran.toLowerCase()) {
      case 'hadir':
        return const Color(0xFF10B981);
      case 'izin':
        return const Color(0xFF3B82F6);
      case 'sakit':
        return const Color(0xFFF59E0B);
      case 'alpha':
        return const Color(0xFFEF4444);
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon() {
    switch (absensi.statusKehadiran.toLowerCase()) {
      case 'hadir':
        return Icons.check_circle;
      case 'izin':
        return Icons.info;
      case 'sakit':
        return Icons.local_hospital;
        case 'alpha':
        return Icons.cancel;
      default:
        return Icons.help;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final statusColor = _getStatusColor();
    
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : statusColor.withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : statusColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getStatusIcon(),
                color: statusColor,
                size: 24.sp,
              ),
            ),
            
            SizedBox(width: 12.w),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Pertemuan ${absensi.pertemuanKe}',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : const Color(0xFF111827),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          absensi.statusKehadiran,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 12.sp,
                        color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        absensi.tanggal,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
