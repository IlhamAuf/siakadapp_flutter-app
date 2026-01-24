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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<MahasiswaBloc, MahasiswaState>(
      builder: (context, mahasiswaState) {
        final profile = mahasiswaState.mahasiswaProfile;
        
        if (mahasiswaState.status == MahasiswaStatus.loading && profile == null) {
          return Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
                      color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (profile == null) {
          return Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
                        color: isDark ? Colors.white : const Color(0xFF1F2937),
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
                        backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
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
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () => _showAddKrsDialog(context, profile.mahasiswaId),
              label: const Text('Tambah KRS'),
              icon: const Icon(Icons.add),
              backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
              foregroundColor: Colors.white,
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
                          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                          elevation: 0,
                          leading: IconButton(
                            icon: Icon(
                              Icons.arrow_back, 
                              color: Theme.of(context).textTheme.displayLarge?.color,
                            ),
                            onPressed: () => context.go('/student'),
                          ),
                          flexibleSpace: FlexibleSpaceBar(
                            background: Container(
                              color: Theme.of(context).scaffoldBackgroundColor,
                            ),
                            titlePadding: EdgeInsets.only(left: 16.w, bottom: 16.h),
                            title: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(10.w),
                                  decoration: BoxDecoration(
                                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade100,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.assignment,
                                    color: isDark ? Colors.blue.shade300 : Colors.blue,
                                    size: 20.sp,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Text(
                                  'Kartu Rencana Studi',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: Theme.of(context).textTheme.displayLarge?.color,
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
                                      color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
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
                                        color: isDark ? Colors.white : const Color(0xFF1F2937),
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      state.message,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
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
                                        backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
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
                                      color: isDark ? Colors.grey.shade600 : const Color(0xFF9CA3AF),
                                    ),
                                    SizedBox(height: 16.h),
                                    Text(
                                      'Belum Ada KRS',
                                      style: TextStyle(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.bold,
                                        color: isDark ? Colors.white : const Color(0xFF1F2937),
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      'Anda belum mengambil mata kuliah untuk semester ini',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade200,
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Optional: Show detail or delete confirmation
          },
          borderRadius: BorderRadius.circular(16),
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
                        (krs.mataKuliah?.namaMk ?? krs.kelas?.mataKuliah?.namaMk ?? 'Mata Kuliah').toString(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : const Color(0xFF1F2937),
                        ),
                      ),
                    ),
                    _buildStatusChip(context, krs),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Icon(
                      Icons.class_outlined, 
                      size: 14.sp, 
                      color: isDark ? const Color(0xFFCBD5E1) : Colors.grey,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'Kelas ${(krs.kelas?.namaKelas ?? '-').toString()}',
                      style: TextStyle(
                        fontSize: 13.sp, 
                        color: isDark ? const Color(0xFFCBD5E1) : Colors.grey[600],
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Icon(
                      Icons.credit_card, 
                      size: 14.sp, 
                      color: isDark ? const Color(0xFFCBD5E1) : Colors.grey,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '${(krs.kelas?.mataKuliah?.sks ?? 0).toString()} SKS',
                      style: TextStyle(
                        fontSize: 13.sp, 
                        color: isDark ? const Color(0xFFCBD5E1) : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(BuildContext context, Krs krs) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final status = krs.statusPersetujuan?.toLowerCase() ?? '';
    final isApproved = status == 'approved' || status == 'disetujui';
    final isPending = status == 'pending' || status == 'menunggu persetujuan' || status == 'menunggu';
    
    final Color statusColor = isApproved
        ? const Color(0xFF10B981)
        : isPending
            ? const Color(0xFFF59E0B)
            : const Color(0xFFEF4444);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: statusColor.withOpacity(isDark ? 0.5 : 1),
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
            size: 12.sp,
            color: statusColor,
          ),
          SizedBox(width: 6.w),
          Text(
            isApproved
                ? 'Disetujui'
                : isPending
                    ? 'Menunggu'
                    : 'Ditolak',
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Krs krs, int mahasiswaId) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E293B) : Theme.of(context).cardColor,
        title: Text(
          'Batalkan KRS',
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
        ),
        content: Text(
          'Apakah Anda yakin ingin membatalkan mata kuliah ${krs.kelas?.mataKuliah?.namaMk ?? 'ini'}?',
          style: TextStyle(color: isDark ? const Color(0xFFCBD5E1) : Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              'Tidak',
              style: TextStyle(color: isDark ? const Color(0xFFCBD5E1) : Colors.grey),
            ),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => BlocProvider.value(
        value: context.read<KrsBloc>(),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E293B) : Theme.of(context).cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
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
                    dropdownColor: isDark ? const Color(0xFF1E293B) : Theme.of(context).cardColor,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Pilih Kelas / Mata Kuliah',
                      labelStyle: TextStyle(color: isDark ? const Color(0xFFCBD5E1) : Colors.grey),
                      border: const OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey),
                      ),
                    ),
                    isExpanded: true,
                    items: state.kelasList.map((kelas) {
                      return DropdownMenuItem(
                        value: kelas,
                        child: Text(
                          '${kelas.mataKuliah?.namaMk ?? '-'} - ${kelas.namaKelas} (${kelas.mataKuliah?.sks ?? 0} SKS)',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: isDark ? Colors.white : Colors.black),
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
                        backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                        foregroundColor: Colors.white,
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
