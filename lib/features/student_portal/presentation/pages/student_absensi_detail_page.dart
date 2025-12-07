import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../../absensi/presentation/bloc/absensi_bloc.dart';
import '../../../absensi/data/models/absensi_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../../features/krs/domain/repositories/krs_repository.dart';
import '../../../../features/krs/domain/entities/krs.dart';
import '../../../../features/mahasiswa/domain/repositories/mahasiswa_repository.dart';

class StudentAbsensiDetailPage extends StatefulWidget {
  final String krsId; // NOTE: This is actually kelasId from navigation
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
  // State for KRS Resolution
  bool _isLoadingKrs = true;
  int? _resolvedKrsId;
  String? _krsError;

  @override
  void initState() {
    super.initState();
    _resolveKrsId();
  }

  /// Resolves the actual krsId because we are navigating with kelasId
  Future<void> _resolveKrsId() async {
    try {
      final profileRepo = GetIt.I<MahasiswaRepository>();
      final krsRepo = GetIt.I<KrsRepository>();
      final targetKelasId = int.parse(widget.krsId);

      // 1. Get User Profile to find mahasiswaId
      final profileResult = await profileRepo.getProfile();
      profileResult.fold(
        (failure) {
          if (mounted) {
            setState(() {
              _isLoadingKrs = false;
              _krsError = 'Gagal memuat profil: ${failure.message}';
            });
          }
        },
        (profile) async {
          // 2. Get Student's KRS List
          final krsResult = await krsRepo.getStudentKrs(profile.mahasiswaId);
          krsResult.fold(
            (failure) {
              if (mounted) {
                setState(() {
                  _isLoadingKrs = false;
                  _krsError = 'Gagal memuat KRS: ${failure.message}';
                });
              }
            },
            (krsList) {
              // 3. Find KRS matching the Kelas ID
              Krs? foundKrs;
              try {
                foundKrs = krsList.firstWhere(
                  (k) => k.kelasId == targetKelasId,
                );
              } catch (e) {
                foundKrs = null;
              }

              if (mounted) {
                setState(() {
                  _isLoadingKrs = false;
                  if (foundKrs != null) {
                    _resolvedKrsId = foundKrs!.krsId;
                  } else {
                    _krsError = 'Anda belum mengambil KRS untuk mata kuliah ini.';
                  }
                });
              }
            },
          );
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingKrs = false;
          _krsError = 'Terjadi kesalahan: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingKrs) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Absensi')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_resolvedKrsId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Absensi')),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 48.sp, color: Colors.orange),
                SizedBox(height: 16.h),
                Text(
                  _krsError ?? 'Data tidak ditemukan',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16.sp, color: Colors.grey[700]),
                ),
                SizedBox(height: 16.h),
                ElevatedButton(
                  onPressed: () {
                    setState(() => _isLoadingKrs = true);
                    _resolveKrsId();
                  },
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Pass resolved ID to Bloc
    return BlocProvider(
      create: (context) => GetIt.I<AbsensiBloc>()
        ..add(LoadAbsensiByKrs(_resolvedKrsId!)),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppBar(
          title: const Text('Detail Absensi'),
          elevation: 0,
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
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.read<AbsensiBloc>().add(
                                LoadAbsensiByKrs(_resolvedKrsId!),
                              );
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Coba Lagi'),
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
                        LoadAbsensiByKrs(_resolvedKrsId!),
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
                            gradient: const LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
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
                            color: const Color(0xFF1F2937),
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: 16.h),
                    
                    // Absensi List
                    if (absensiList.isEmpty)
                      Card(
                        child: Padding(
                          padding: EdgeInsets.all(32.w),
                          child: Column(
                            children: [
                              Icon(
                                Icons.event_busy,
                                size: 64.sp,
                                color: Colors.grey,
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                'Belum Ada Data Absensi',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'Belum ada riwayat kehadiran untuk mata kuliah ini',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.grey,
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
        floatingActionButton: BlocBuilder<AbsensiBloc, AbsensiState>(
          builder: (context, state) {
            if (state is AbsensiByKrsLoaded && state.nextMeeting != null) {
              final next = state.nextMeeting!;
              
              if (!next.isEligible) {
                return FloatingActionButton.extended(
                  onPressed: null,
                  label: Text(next.info),
                  icon: const Icon(Icons.block),
                  backgroundColor: Colors.grey,
                );
              }

              return FloatingActionButton.extended(
                onPressed: () async {
                  // We already have the Krs object (foundKrs) in the logic, 
                  // but we passed generic krs via router. 
                  // It's safer to pass just what we need. 
                  // IMPORTANT: Pass resolved Krs ID to the form page 
                  // Since form page ALSO resolves it, we can just pass what we have.
                  // BUT, to avoid double loading, we can pass resolved ID if we modify form page.
                  // For now, let's keep using the same router since Form page handles resolution.
                  
                  final result = await context.push(
                    '/student/absensi/detail/${widget.krsId}/form', // Keep original kelasId path param
                    extra: {
                      'krs': widget.krs,
                      'pertemuanKe': next.nextPertemuan,
                    },
                  );
                  
                  if (result == true && context.mounted) {
                    context.read<AbsensiBloc>().add(LoadAbsensiByKrs(_resolvedKrsId!));
                  }
                },
                label: Text('Absen Pertemuan ${next.nextPertemuan}'),
                icon: const Icon(Icons.camera_alt),
                backgroundColor: const Color(0xFF6366F1),
              );
            }
            
            return const SizedBox.shrink(); 
          },
        ),
      ),
    );
  }
}

class _CourseInfoCard extends StatelessWidget {
  final dynamic krs;

  const _CourseInfoCard({required this.krs});

  @override
  Widget build(BuildContext context) {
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
       // Serialize from Map if needed or access manually
       // Assuming standard structure if passed as JSON
       final kelas = krs['kelas'] as Map<String, dynamic>?;
       final mataKuliah = kelas?['mata_kuliah'] as Map<String, dynamic>?;
       final dosen = kelas?['dosen'] as Map<String, dynamic>?;
       
       namaMk = mataKuliah?['nama_mk'] ?? 'N/A';
       kodeMk = mataKuliah?['kode_mk'] ?? 'N/A';
       namaDosen = dosen?['nama_dosen'] ?? 'N/A';
       sks = (mataKuliah?['sks'] ?? 0).toString();
    } else {
       // Fallback for safety
       // Try to access via dynamic only if we are sure it's not null
       try {
         namaMk = krs.kelas?.mataKuliah?.namaMk ?? 'N/A';
         kodeMk = krs.kelas?.mataKuliah?.kodeMk ?? 'N/A';
         namaDosen = krs.kelas?.dosen?.namaDosen ?? 'N/A';
         sks = (krs.kelas?.mataKuliah?.sks ?? 0).toString();
       } catch (_) {}
    }

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withOpacity(0.3),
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
    final statusColor = _getStatusColor();
    
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: statusColor.withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.1),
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
                          color: const Color(0xFF111827),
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
                        color: const Color(0xFF6B7280),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        absensi.tanggal,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF6B7280),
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
