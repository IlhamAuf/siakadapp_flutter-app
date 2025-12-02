import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';
import '../../../krs/domain/entities/krs.dart';
import '../../../krs/presentation/bloc/krs_bloc.dart';
import '../../../krs/presentation/bloc/krs_event.dart';
import '../../../krs/presentation/bloc/krs_state.dart';
import '../../../kelas/domain/entities/kelas.dart';
import '../../../tahun_akademik/data/models/tahun_akademik_model.dart';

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
          return const Scaffold(body: AppLoading(message: 'Memuat data mahasiswa...'));
        }

        if (profile == null) {
          return Scaffold(
            body: AppErrorWidget(
              message: 'Gagal memuat data mahasiswa',
              onRetry: () {
                context.read<MahasiswaBloc>().add(LoadMahasiswaProfile());
              },
            ),
          );
        }

        return BlocProvider(
          create: (context) => getIt<KrsBloc>()..add(GetStudentKrsList(profile.mahasiswaId)),
          child: Scaffold(
            backgroundColor: const Color(0xFFF8F9FD),
            appBar: AppBar(
              title: const Text('Kartu Rencana Studi'),
              elevation: 0,
              backgroundColor: Colors.white,
              foregroundColor: Colors.black87,
            ),
            body: BlocConsumer<KrsBloc, KrsState>(
              listener: (context, state) {
                if (state.status == KrsStatus.success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: Colors.green,
                    ),
                  );
                } else if (state.status == KrsStatus.failure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state.status == KrsStatus.loading && state.krsList.isEmpty) {
                  return const AppLoading(message: 'Memuat data KRS...');
                }

                if (state.status == KrsStatus.failure && state.krsList.isEmpty) {
                  return AppErrorWidget(
                    message: state.message,
                    onRetry: () {
                      context.read<KrsBloc>().add(GetStudentKrsList(profile.mahasiswaId));
                    },
                  );
                }

                if (state.krsList.isEmpty) {
                  return const AppEmptyState(
                    message: 'Belum ada mata kuliah yang diambil',
                    icon: Icons.assignment_outlined,
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<KrsBloc>().add(GetStudentKrsList(profile.mahasiswaId));
                  },
                  child: ListView.builder(
                    padding: EdgeInsets.all(16.w),
                    itemCount: state.krsList.length,
                    itemBuilder: (context, index) {
                      final krs = state.krsList[index];
                      return _buildKrsCard(context, krs, profile.mahasiswaId);
                    },
                  ),
                );
              },
            ),
            floatingActionButton: Builder(
              builder: (context) => FloatingActionButton.extended(
                onPressed: () => _showAddKrsDialog(context, profile.mahasiswaId),
                label: const Text('Tambah KRS'),
                icon: const Icon(Icons.add),
                backgroundColor: const Color(0xFF6366F1),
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
            if (krs.statusPersetujuan == 'Pending' || krs.statusPersetujuan == 'Ditolak') ...[
              SizedBox(height: 12.h),
              const Divider(),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {
                    _showDeleteConfirmation(context, krs, mahasiswaId);
                  },
                  icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                  label: const Text('Batalkan', style: TextStyle(color: Colors.red)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(Krs krs) {
    Color color;
    String label;

    if (krs.disetujuiOlehDosenPa) {
      color = Colors.green;
      label = 'Disetujui';
    } else if (krs.statusPersetujuan == 'Ditolak') {
      color = Colors.red;
      label = 'Ditolak';
    } else {
      color = Colors.orange;
      label = 'Menunggu';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.sp,
          color: color,
          fontWeight: FontWeight.w500,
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
