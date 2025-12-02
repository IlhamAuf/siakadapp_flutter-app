import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';
import '../../../krs/domain/entities/krs.dart';
import '../../../krs/presentation/bloc/krs_bloc.dart';
import '../../../krs/presentation/bloc/krs_event.dart';
import '../../../krs/presentation/bloc/krs_state.dart';
import '../../../kelas/domain/entities/kelas.dart';

class StudentKrsPage extends StatefulWidget {
  const StudentKrsPage({super.key});

  @override
  State<StudentKrsPage> createState() => _StudentKrsPageState();
}

class _StudentKrsPageState extends State<StudentKrsPage> {
  @override
  void initState() {
    super.initState();
    // Ensure profile is loaded
    final mahasiswaBloc = context.read<MahasiswaBloc>();
    if (mahasiswaBloc.state.mahasiswaProfile == null) {
      mahasiswaBloc.add(LoadMahasiswaProfile());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MahasiswaBloc, MahasiswaState>(
      builder: (context, mahasiswaState) {
        final profile = mahasiswaState.mahasiswaProfile;
        
        if (mahasiswaState.status == MahasiswaStatus.loading && profile == null) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  SizedBox(height: 16.h),
                  Text(
                    'Memuat data mahasiswa...',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (profile == null) {
          return Scaffold(
            body: Center(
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
                      'Gagal memuat data mahasiswa',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1F2937),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<MahasiswaBloc>().add(LoadMahasiswaProfile());
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6366F1),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 12.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return BlocProvider(
          create: (context) => getIt<KrsBloc>()..add(GetStudentKrsList(profile.mahasiswaId)),
          child: Scaffold(
            backgroundColor: const Color(0xFFF8F9FD),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () => _showAddKrsDialog(context, profile.mahasiswaId),
              label: const Text('Tambah KRS'),
              icon: const Icon(Icons.add),
              backgroundColor: const Color(0xFF6366F1),
            ),
            body: SafeArea(
              bottom: false,
              child: BlocConsumer<KrsBloc, KrsState>(
                listener: (context, state) {
                  if (state.status == KrsStatus.success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  } else if (state.status == KrsStatus.failure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.red,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<KrsBloc>().add(GetStudentKrsList(profile.mahasiswaId));
                      await Future.delayed(const Duration(seconds: 1));
                    },
                    child: CustomScrollView(
                      slivers: [
                        // Modern Gradient Header
                        SliverAppBar(
                          expandedHeight: 120.h,
                          floating: false,
                          pinned: true,
                          backgroundColor: const Color(0xFF6366F1),
                          elevation: 0,
                          leading: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () => context.go('/student'),
                          ),
                          flexibleSpace: FlexibleSpaceBar(
                            background: Stack(
                              fit: StackFit.expand,
                              children: [
                                // Gradient Background
                                Container(
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0xFF6366F1),
                                        Color(0xFF8B5CF6),
                                        Color(0xFFA855F7),
                                      ],
                                    ),
                                  ),
                                ),
                                // Decorative circles
                                Positioned(
                                  top: -80,
                                  right: -80,
                                  child: Container(
                                    width: 200.w,
                                    height: 200.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white.withOpacity(0.1),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            titlePadding: EdgeInsets.only(left: 16.w, bottom: 16.h),
                            title: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(10.w),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.assignment,
                                    color: Colors.white,
                                    size: 24.sp,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Text(
                                  'Kartu Rencana Studi',
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Content
                        if (state.status == KrsStatus.loading && state.krsList.isEmpty)
                          SliverFillRemaining(
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const CircularProgressIndicator(),
                                  SizedBox(height: 16.h),
                                  Text(
                                    'Memuat data KRS...',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: const Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        else if (state.status == KrsStatus.failure && state.krsList.isEmpty)
                          SliverFillRemaining(
                            child: Center(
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
                                      'Gagal memuat data',
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF1F2937),
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      state.message,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                    SizedBox(height: 24.h),
                                    ElevatedButton.icon(
                                      onPressed: () {
                                        context.read<KrsBloc>().add(GetStudentKrsList(profile.mahasiswaId));
                                      },
                                      icon: const Icon(Icons.refresh),
                                      label: const Text('Coba Lagi'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF6366F1),
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 24.w,
                                          vertical: 12.h,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        else if (state.krsList.isEmpty)
                          SliverFillRemaining(
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.all(24.w),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.assignment_outlined,
                                      size: 80.sp,
                                      color: const Color(0xFF9CA3AF),
                                    ),
                                    SizedBox(height: 16.h),
                                    Text(
                                      'Belum Ada KRS',
                                      style: TextStyle(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF1F2937),
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      'Anda belum mengambil mata kuliah untuk semester ini',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                    SizedBox(height: 100.h),
                                  ],
                                ),
                              ),
                            ),
                          )
                        else
                          SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                if (index == 0) {
                                  return SizedBox(height: 16.h);
                                }
                                if (index == state.krsList.length + 1) {
                                  return SizedBox(height: 16.h); // Bottom spacing
                                }
                                final krs = state.krsList[index - 1];
                                return _buildKrsCard(context, krs, profile.mahasiswaId);
                              },
                              childCount: state.krsList.length + 2,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildKrsCard(BuildContext context, Krs krs, int mahasiswaId) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.only(bottom: 12.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    (krs.kelas?.mataKuliah?.namaMk ?? 'Mata Kuliah').toString(),
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1F2937),
                    ),
                  ),
                ),
                _buildStatusChip(krs),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.class_outlined, size: 16.sp, color: Colors.grey),
                SizedBox(width: 4.w),
                Text(
                  'Kelas ${(krs.kelas?.namaKelas ?? '-').toString()}',
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                ),
                SizedBox(width: 16.w),
                Icon(Icons.credit_card, size: 16.sp, color: Colors.grey),
                SizedBox(width: 4.w),
                Text(
                  '${(krs.kelas?.mataKuliah?.sks ?? 0).toString()} SKS',
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              // TODO: Show detail dialog
            },
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              krs.mataKuliah?.namaMk ?? 'Nama Mata Kuliah',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1F2937),
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              krs.mataKuliah?.kodeMk ?? '-',
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12.w),
                      // SKS Badge
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFF59E0B), Color(0xFFF97316)],
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${krs.mataKuliah?.sks ?? 0} SKS',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12.h),

                  // Divider
                  Container(
                    height: 1,
                    color: const Color(0xFFE5E7EB),
                  ),

                  SizedBox(height: 12.h),

                  // Class Info
                  Row(
                    children: [
                      Icon(
                        Icons.class_outlined,
                        size: 16.sp,
                        color: const Color(0xFF6366F1),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          'Kelas ${krs.kelas?.namaKelas ?? '-'}',
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: const Color(0xFF4B5563),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8.h),

                  // Lecturer Info
                  Row(
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 16.sp,
                        color: const Color(0xFF6366F1),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          krs.kelas?.dosen?.namaDosen ?? 'Dosen belum ditentukan',
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: const Color(0xFF4B5563),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12.h),

                  // Status Badge and Delete Button
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: isApproved
                              ? const Color(0xFF10B981).withOpacity(0.1)
                              : isPending
                                  ? const Color(0xFFF59E0B).withOpacity(0.1)
                                  : const Color(0xFFEF4444).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: isApproved
                                ? const Color(0xFF10B981)
                                : isPending
                                    ? const Color(0xFFF59E0B)
                                    : const Color(0xFFEF4444),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isApproved
                                  ? Icons.check_circle
                                  : isPending
                                      ? Icons.schedule
                                      : Icons.cancel,
                              size: 14.sp,
                              color: isApproved
                                  ? const Color(0xFF10B981)
                                  : isPending
                                      ? const Color(0xFFF59E0B)
                                      : const Color(0xFFEF4444),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              isApproved
                                  ? 'Disetujui'
                                  : isPending
                                      ? 'Menunggu'
                                      : 'Ditolak',
                              style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                                color: isApproved
                                    ? const Color(0xFF10B981)
                                    : isPending
                                        ? const Color(0xFFF59E0B)
                                        : const Color(0xFFEF4444),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isPending || isRejected) ...[
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () {
                            _showDeleteConfirmation(context, krs, mahasiswaId);
                          },
                          icon: Icon(Icons.delete_outline, size: 16.sp, color: Colors.red),
                          label: Text(
                            'Batalkan',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.red,
                            ),
                          ),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Krs krs, int mahasiswaId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Batalkan KRS'),
        content: Text('Apakah Anda yakin ingin membatalkan mata kuliah ${krs.mataKuliah?.namaMk}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Tidak'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<KrsBloc>().add(DeleteStudentKrsEvent(krs.krsId, mahasiswaId));
            },
            child: const Text('Ya, Batalkan', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showAddKrsDialog(BuildContext context, int mahasiswaId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => BlocProvider.value(
        value: context.read<KrsBloc>(),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
          ),
          child: _AddKrsForm(mahasiswaId: mahasiswaId),
        ),
      ),
    );
  }
}

class _AddKrsForm extends StatefulWidget {
  final int mahasiswaId;

  const _AddKrsForm({required this.mahasiswaId});

  @override
  State<_AddKrsForm> createState() => _AddKrsFormState();
}

class _AddKrsFormState extends State<_AddKrsForm> {
  Kelas? _selectedKelas;

  @override
  void initState() {
    super.initState();
    context.read<KrsBloc>().add(LoadStudentKrsForm());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24.w),
      constraints: BoxConstraints(maxHeight: 0.8.sh),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tambah Mata Kuliah',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 24.h),
          BlocBuilder<KrsBloc, KrsState>(
            builder: (context, state) {
              if (state.status == KrsStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.status == KrsStatus.failure) {
                return Center(
                  child: Column(
                    children: [
                      Text(state.message, style: const TextStyle(color: Colors.red)),
                      TextButton(
                        onPressed: () {
                          context.read<KrsBloc>().add(LoadStudentKrsForm());
                        },
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                );
              }

              return Column(
                children: [
                  DropdownButtonFormField<Kelas>(
                    value: _selectedKelas,
                    decoration: const InputDecoration(
                      labelText: 'Pilih Kelas / Mata Kuliah',
                      border: OutlineInputBorder(),
                    ),
                    isExpanded: true,
                    items: state.kelasList.map((kelas) {
                      return DropdownMenuItem(
                        value: kelas,
                        child: Text(
                          '${kelas.mataKuliah?.namaMk ?? '-'} - ${kelas.namaKelas} (${kelas.mataKuliah?.sks ?? 0} SKS)',
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedKelas = value;
                      });
                    },
                  ),
                  SizedBox(height: 24.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (_selectedKelas != null)
                          ? () {
                              final krs = Krs(
                                krsId: 0,
                                mahasiswaId: widget.mahasiswaId,
                                kelasId: _selectedKelas!.kelasId,
                                tahunAkademikId: _selectedKelas!.tahunAkademikId,
                                statusPersetujuan: 'Pending',
                                disetujuiOlehDosenPa: false,
                              );
                              context.read<KrsBloc>().add(CreateStudentKrsEvent(krs));
                              Navigator.pop(context);
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6366F1),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Simpan KRS'),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
