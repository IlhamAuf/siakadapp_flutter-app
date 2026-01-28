import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../kelas/domain/entities/kelas.dart';
import '../../../kelas/domain/repositories/kelas_repository.dart';
import '../bloc/admin_bloc.dart';
import '../bloc/admin_event.dart';
import '../bloc/admin_state.dart';

class AdminJadwalPage extends StatefulWidget {
  const AdminJadwalPage({super.key});

  @override
  State<AdminJadwalPage> createState() => _AdminJadwalPageState();
}

class _AdminJadwalPageState extends State<AdminJadwalPage> {
  List<Kelas> _kelasList = [];
  bool _isLoadingKelas = true;
  Kelas? _selectedKelas;

  @override
  void initState() {
    super.initState();
    _loadKelasList();
  }

  Future<void> _loadKelasList() async {
    try {
      final repo = getIt<KelasRepository>();
      final result = await repo.getKelas();
      result.fold(
        (failure) {
          setState(() => _isLoadingKelas = false);
        },
        (kelasList) {
          setState(() {
            _kelasList = kelasList;
            _isLoadingKelas = false;
          });
        },
      );
    } catch (e) {
      setState(() => _isLoadingKelas = false);
    }
  }

  String _formatTime(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final hour = dateTime.hour.toString().padLeft(2, '0');
      final minute = dateTime.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } catch (e) {
      if (timestamp.contains(':') && timestamp.length <= 5) {
        return timestamp;
      }
      return timestamp;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return BlocProvider(
      create: (context) => getIt<AdminPortalBloc>(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(_selectedKelas == null 
            ? 'Admin - Jadwal' 
            : '${_selectedKelas!.namaKelas} - ${_selectedKelas!.mataKuliah?.namaMk ?? ""}'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if (_selectedKelas != null) {
                setState(() => _selectedKelas = null);
              } else {
                context.go('/dashboard');
              }
            },
          ),
          backgroundColor: const Color(0xFF6366F1),
          elevation: 0,
          foregroundColor: Colors.white,
        ),
        body: _selectedKelas == null 
          ? _buildKelasList(isDarkMode)
          : _buildJadwalDetail(isDarkMode),
        floatingActionButton: _selectedKelas != null
            ? FloatingActionButton(
                onPressed: () => _showCreateJadwalDialog(context),
                backgroundColor: const Color(0xFF6366F1),
                child: const Icon(Icons.add, color: Colors.white),
              )
            : null,
      ),
    );
  }

  // List semua kelas
  Widget _buildKelasList(bool isDarkMode) {
    if (_isLoadingKelas) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_kelasList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.class_outlined, size: 64.sp, color: Colors.grey),
            SizedBox(height: 16.h),
            Text(
              'Belum ada kelas',
              style: TextStyle(fontSize: 16.sp, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: _kelasList.length,
      itemBuilder: (context, index) {
        final kelas = _kelasList[index];
        return Container(
          margin: EdgeInsets.only(bottom: 12.h),
          child: Material(
            color: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            elevation: 2,
            child: InkWell(
              borderRadius: BorderRadius.circular(16.r),
              onTap: () {
                setState(() => _selectedKelas = kelas);
                context.read<AdminPortalBloc>().add(LoadJadwalByKelas(kelas.kelasId));
              },
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  children: [
                    // Icon
                    Container(
                      width: 56.w,
                      height: 56.w,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: Icon(
                        Icons.class_rounded,
                        color: Colors.white,
                        size: 28.sp,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    // Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            kelas.namaKelas,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                              color: Theme.of(context).textTheme.displayLarge?.color,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            kelas.mataKuliah?.namaMk ?? 'N/A',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Theme.of(context).textTheme.bodyMedium?.color,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'Dosen: ${kelas.dosen?.namaLengkap ?? "N/A"}',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Arrow
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6366F1).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 16.sp,
                        color: const Color(0xFF6366F1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Detail jadwal untuk kelas terpilih
  Widget _buildJadwalDetail(bool isDarkMode) {
    return BlocBuilder<AdminPortalBloc, AdminState>(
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
              ],
            ),
          );
        }

        if (state.jadwalList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.event_busy, size: 64.sp, color: Colors.grey),
                SizedBox(height: 16.h),
                Text(
                  'Belum ada jadwal untuk kelas ini',
                  style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                ),
                SizedBox(height: 16.h),
                ElevatedButton.icon(
                  onPressed: () => _showCreateJadwalDialog(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah Jadwal'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6366F1),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: state.jadwalList.length,
          itemBuilder: (context, index) {
            final jadwal = state.jadwalList[index];
            return Container(
              margin: EdgeInsets.only(bottom: 12.h),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: isDarkMode
                        ? Colors.black.withOpacity(0.2)
                        : const Color(0xFF64748B).withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 48.w,
                    height: 48.w,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      Icons.schedule_rounded,
                      color: Colors.white,
                      size: 24.sp,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          jadwal.hari,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                            color: Theme.of(context).textTheme.displayLarge?.color,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          '${_formatTime(jadwal.jamMulai)} - ${_formatTime(jadwal.jamSelesai)}',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Theme.of(context).textTheme.bodyMedium?.color,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'Ruangan: ${jadwal.ruangan}',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Actions
                  IconButton(
                    icon: Icon(Icons.edit, size: 20.sp, color: const Color(0xFF6366F1)),
                    onPressed: () => _showEditJadwalDialog(context, jadwal),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, size: 20.sp, color: Colors.red),
                    onPressed: () => _showDeleteConfirmation(context, jadwal),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showCreateJadwalDialog(BuildContext context) {
    final List<String> hariList = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];
    String selectedHari = 'Senin';
    final jamMulaiController = TextEditingController(text: '08:00');
    final jamSelesaiController = TextEditingController(text: '10:00');
    final ruanganController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (builderContext, setState) => AlertDialog(
          title: const Text('Tambah Jadwal'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: selectedHari,
                  decoration: const InputDecoration(
                    labelText: 'Hari',
                    border: OutlineInputBorder(),
                  ),
                  items: hariList.map((hari) {
                    return DropdownMenuItem<String>(value: hari, child: Text(hari));
                  }).toList(),
                  onChanged: (value) => setState(() => selectedHari = value!),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: jamMulaiController,
                  decoration: const InputDecoration(
                    labelText: 'Jam Mulai',
                    suffixIcon: Icon(Icons.access_time),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () async {
                    final time = await _selectTime(builderContext, jamMulaiController.text);
                    if (time != null) jamMulaiController.text = time;
                  },
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: jamSelesaiController,
                  decoration: const InputDecoration(
                    labelText: 'Jam Selesai',
                    suffixIcon: Icon(Icons.access_time),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () async {
                    final time = await _selectTime(builderContext, jamSelesaiController.text);
                    if (time != null) jamSelesaiController.text = time;
                  },
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: ruanganController,
                  decoration: const InputDecoration(
                    labelText: 'Ruangan',
                    border: OutlineInputBorder(),
                    hintText: 'Contoh: Lab 101',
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
                if (ruanganController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Ruangan tidak boleh kosong')),
                  );
                  return;
                }
                context.read<AdminPortalBloc>().add(CreateJadwal(
                  kelasId: _selectedKelas!.kelasId,
                  hari: selectedHari,
                  jamMulai: jamMulaiController.text,
                  jamSelesai: jamSelesaiController.text,
                  ruangan: ruanganController.text,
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
      ),
    );
  }

  void _showEditJadwalDialog(BuildContext context, dynamic jadwal) {
    final List<String> hariList = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];
    String selectedHari = jadwal.hari;
    final jamMulaiController = TextEditingController(text: _formatTime(jadwal.jamMulai));
    final jamSelesaiController = TextEditingController(text: _formatTime(jadwal.jamSelesai));
    final ruanganController = TextEditingController(text: jadwal.ruangan);

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (builderContext, setState) => AlertDialog(
          title: const Text('Edit Jadwal'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: selectedHari,
                  decoration: const InputDecoration(
                    labelText: 'Hari',
                    border: OutlineInputBorder(),
                  ),
                  items: hariList.map((hari) {
                    return DropdownMenuItem<String>(value: hari, child: Text(hari));
                  }).toList(),
                  onChanged: (value) => setState(() => selectedHari = value!),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: jamMulaiController,
                  decoration: const InputDecoration(
                    labelText: 'Jam Mulai',
                    suffixIcon: Icon(Icons.access_time),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () async {
                    final time = await _selectTime(builderContext, jamMulaiController.text);
                    if (time != null) jamMulaiController.text = time;
                  },
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: jamSelesaiController,
                  decoration: const InputDecoration(
                    labelText: 'Jam Selesai',
                    suffixIcon: Icon(Icons.access_time),
                    border: OutlineInputBorder(),
                  ),
                  readOnly: true,
                  onTap: () async {
                    final time = await _selectTime(builderContext, jamSelesaiController.text);
                    if (time != null) jamSelesaiController.text = time;
                  },
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: ruanganController,
                  decoration: const InputDecoration(
                    labelText: 'Ruangan',
                    border: OutlineInputBorder(),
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
                context.read<AdminPortalBloc>().add(UpdateJadwal(
                  jadwalId: jadwal.jadwalId,
                  kelasId: _selectedKelas!.kelasId,
                  hari: selectedHari,
                  jamMulai: jamMulaiController.text,
                  jamSelesai: jamSelesaiController.text,
                  ruangan: ruanganController.text,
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
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, dynamic jadwal) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Jadwal'),
        content: Text(
          'Yakin ingin menghapus jadwal ${jadwal.hari}, ${_formatTime(jadwal.jamMulai)}-${_formatTime(jadwal.jamSelesai)}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              context.read<AdminPortalBloc>().add(DeleteJadwal(jadwal.jadwalId, _selectedKelas!.kelasId));
              Navigator.pop(dialogContext);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  Future<String?> _selectTime(BuildContext context, String currentTime) async {
    TimeOfDay initialTime = TimeOfDay.now();
    try {
      final parts = currentTime.split(':');
      if (parts.length == 2) {
        initialTime = TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
      }
    } catch (e) {
      initialTime = TimeOfDay.now();
    }

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

    if (picked != null) {
      final hour = picked.hour.toString().padLeft(2, '0');
      final minute = picked.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    }
    return null;
  }
}
