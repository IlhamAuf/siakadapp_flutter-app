import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/injection.dart';
import '../../../kelas/domain/entities/kelas.dart';
import '../../../kelas/domain/repositories/kelas_repository.dart';
import '../../data/models/admin_pertemuan_model.dart';
import '../../data/models/admin_jadwal_model.dart';
import '../../data/models/ruangan_model.dart';
import '../../data/models/ruangan_detail_model.dart';
import '../bloc/admin_bloc.dart';
import '../bloc/admin_event.dart';
import '../bloc/admin_state.dart';

class AdminJadwalPage extends StatefulWidget {
  final Kelas? initialKelas;
  final int? initialKelasId;
  
  const AdminJadwalPage({
    super.key, 
    this.initialKelas,
    this.initialKelasId,
  });

  @override
  State<AdminJadwalPage> createState() => _AdminJadwalPageState();
}

class _AdminJadwalPageState extends State<AdminJadwalPage> {
  List<Kelas> _kelasList = [];
  List<Kelas> _filteredKelasList = [];
  bool _isLoadingKelas = true;
  Kelas? _selectedKelas;
  late final TextEditingController _searchController;
  bool _isInitializing = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _selectedKelas = widget.initialKelas; // Set initial selected class
    _loadKelasList();
    
    // If initial kelas is provided, load its jadwal immediately
    if (widget.initialKelas != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadDataForSelectedKelas(widget.initialKelas!.kelasId);
      });
    } else if (widget.initialKelasId != null) {
      // If only ID is provided, try to find the class
      _fetchAndSelectKelas(widget.initialKelasId!);
    }
  }

  Future<void> _fetchAndSelectKelas(int kelasId) async {
    setState(() => _isInitializing = true);
    final repo = getIt<KelasRepository>();
    // Ideally we should have getKelasById, but getKelas returns all, filtering is okay for now as list is small
    // Or we wait for _loadKelasList to finish? 
    // Let's do a quick fetch
    final result = await repo.getKelas();
    result.fold(
      (failure) {
         setState(() => _isInitializing = false);
         ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Gagal memuat data kelas: ${failure.message}'))
         );
      },
      (kelasList) {
        final targetKelas = kelasList.where((k) => k.kelasId == kelasId).firstOrNull;
        if (targetKelas != null) {
           setState(() {
             _selectedKelas = targetKelas;
             _isInitializing = false;
           });
           _loadDataForSelectedKelas(kelasId);
        } else {
           setState(() => _isInitializing = false);
        }
      },
    );
  }

  void _loadDataForSelectedKelas(int kelasId) {
    if (!mounted) return;
    context.read<AdminPortalBloc>().add(LoadJadwalByKelas(kelasId));
    context.read<AdminPortalBloc>().add(LoadPertemuanList(kelasId: kelasId));
  }

  Future<void> _loadKelasList() async {
    try {
      final repo = getIt<KelasRepository>();
      final result = await repo.getKelas();
      result.fold(
        (failure) {
          if (mounted) setState(() => _isLoadingKelas = false);
        },
        (kelasList) {
          if (mounted) {
            setState(() {
              _kelasList = kelasList;
              _filteredKelasList = kelasList;
              _isLoadingKelas = false;
            });
          }
        },
      );
    } catch (e) {
      if (mounted) setState(() => _isLoadingKelas = false);
    }
  }

  void _filterKelas(String query) {
    setState(() {
      _filteredKelasList = _kelasList
          .where((kelas) =>
              kelas.namaKelas.toLowerCase().contains(query.toLowerCase()) ||
              (kelas.mataKuliah?.namaMk ?? "")
                  .toLowerCase()
                  .contains(query.toLowerCase()))
          .toList();
    });
  }

  String _formatTime(String timestamp) {
    try {
      if (!timestamp.contains('T')) {
        // Handle simple HH:mm:ss
         if (timestamp.contains(':')) {
           final parts = timestamp.split(':');
           if (parts.length >= 2) {
             return '${parts[0]}:${parts[1]}';
           }
         }
         return timestamp;
      }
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

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '-';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('EEEE, d MMM yyyy', 'id_ID').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AdminPortalBloc, AdminState>(
      listener: (context, state) {
        if (state.status == AdminStatus.failure && state.message != null) {
          String errorMessage = state.message!;
          if (errorMessage.contains('500')) {
            errorMessage = 'Terjadi kesalahan pada server (500). Silakan hubungi admin atau coba lagi nanti.';
          } else if (errorMessage.contains('404')) {
            errorMessage = 'Data tidak ditemukan (404).';
          } else if (errorMessage.contains('403')) {
            errorMessage = 'Anda tidak memiliki akses (403).';
          }
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        } else if (state.status == AdminStatus.success && state.message != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message!),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      child: Builder(builder: (context) {
        if (_selectedKelas == null) {
          return _buildKelasSelectionScaffold(context);
        } else {
          return _buildDetailScaffold(context);
        }
      }),
    );
  }

  Widget _buildKelasSelectionScaffold(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Admin - Jadwal & Pertemuan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dashboard'),
        ),
        backgroundColor: const Color(0xFF6366F1),
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: _buildKelasGrid(context, isDarkMode),
    );
  }

  Widget _buildDetailScaffold(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _selectedKelas!.namaKelas,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              Text(
                '${_selectedKelas!.mataKuliah?.namaMk ?? ""} - ${_selectedKelas!.dosen?.namaDosen ?? ""}',
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.normal, color: Colors.white.withOpacity(0.8)),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              // Navigate back to kelas list
              context.go('/dashboard/kelas');
            },
          ),
          backgroundColor: const Color(0xFF6366F1),
          elevation: 0,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            isScrollable: true,
            tabs: [
              Tab(text: 'Ringkasan'),
              Tab(text: 'Jadwal Mingguan'),
              Tab(text: 'Daftar Pertemuan'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildRingkasanTab(isDarkMode),
            _buildJadwalDetail(isDarkMode),
            _buildPertemuanTab(isDarkMode),
          ],
        ),
        floatingActionButton: _buildFloatingActionButton(context),
      ),
    );
  }

  Widget? _buildFloatingActionButton(BuildContext context) {
    // Only show FAB on Jadwal tab? Or maybe handle dynamic switching?
    // For now, let's keep it simple: FAB is for adding Jadwal (since Pertemuan is generated)
    // We can rely on context to know which tab but simpler to just show it always or check.
    // However, with TabBarView, FAB stays. User might be confused if they add Jadwal while in Pertemuan tab.
    // Let's hide FAB for now, or just show it for 'Jadwal'. 
    // To properly handle this we need to track tab index, but let's just leave FAB for Jadwal for now.
    return FloatingActionButton(
      onPressed: () => _showCreateJadwalDialog(context),
      backgroundColor: const Color(0xFF6366F1),
      child: const Icon(Icons.add, color: Colors.white),
      tooltip: 'Tambah Jadwal',
    );
  }

  Widget _buildKelasGrid(BuildContext context, bool isDarkMode) {
    if (_isLoadingKelas) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
          child: TextField(
            controller: _searchController,
            onChanged: _filterKelas,
            decoration: InputDecoration(
              hintText: 'Cari kelas atau mata kuliah...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: ValueListenableBuilder<TextEditingValue>(
                valueListenable: _searchController,
                builder: (context, value, child) {
                  return value.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            _filterKelas('');
                          },
                        )
                      : const SizedBox.shrink();
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: const Color(0xFF6366F1), width: 2),
              ),
              filled: true,
              fillColor: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
            ),
          ),
        ),
        Expanded(
          child: _filteredKelasList.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off, size: 64.sp, color: Colors.grey),
                      SizedBox(height: 16.h),
                      Text(
                        'Tidak ada hasil ditemukan',
                        style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: EdgeInsets.all(16.w),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
                    childAspectRatio: 0.85, // Even more space for vertical content
                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h,
                  ),
                  itemCount: _filteredKelasList.length,
                  itemBuilder: (context, index) {
                    final kelas = _filteredKelasList[index];
                    return _buildKelasCard(context, kelas, isDarkMode);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildKelasCard(BuildContext context, Kelas kelas, bool isDarkMode) {
    return Material(
      color: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
      borderRadius: BorderRadius.circular(16.r),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: () {
          setState(() => _selectedKelas = kelas);
          _loadDataForSelectedKelas(kelas.kelasId);
        },
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: const Color(0xFF6366F1).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(Icons.class_rounded, color: const Color(0xFF6366F1), size: 28.sp),
              ),
              const Spacer(),
              Text(
                kelas.namaKelas,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18.sp,
                  color: Theme.of(context).textTheme.displayLarge?.color,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                kelas.mataKuliah?.namaMk ?? 'N/A',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(Icons.person, size: 14.sp, color: Colors.grey),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      kelas.dosen?.namaDosen ?? "N/A",
                      style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- TAB 0: RINGKASAN ---

  Widget _buildRingkasanTab(bool isDarkMode) {
    return BlocBuilder<AdminPortalBloc, AdminState>(
      builder: (context, state) {
        final adminJadwal = state.allJadwalList.firstWhere(
          (element) => element.kelasId == _selectedKelas!.kelasId,
          orElse: () => AdminJadwalModel(
            jadwalId: 0,
            kelasId: _selectedKelas!.kelasId,
            hari: '',
            jamMulai: '',
            jamSelesai: '',
            ruangan: '',
            tahunAkademik: 'N/A',
          ),
        );

        final ruanganUtama = state.jadwalList.firstOrNull?.ruangan ?? 'Belum ditentukan';

        return SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoCard(
                context,
                isDarkMode,
                title: 'Informasi Kelas',
                items: [
                  _InfoItem(Icons.class_rounded, 'Nama Kelas', _selectedKelas!.namaKelas),
                  _InfoItem(Icons.book, 'Mata Kuliah', _selectedKelas!.mataKuliah?.namaMk ?? 'N/A'),
                  _InfoItem(Icons.code, 'Kode MK', _selectedKelas!.mataKuliah?.kodeMk ?? 'N/A'),
                  _InfoItem(Icons.person, 'Dosen Pengajar', _selectedKelas!.dosen?.namaDosen ?? 'N/A'),
                ],
              ),
              SizedBox(height: 16.h),
              _buildInfoCard(
                context,
                isDarkMode,
                title: 'Detail Akademik',
                items: [
                  _InfoItem(Icons.calendar_today, 'Tahun Akademik', adminJadwal.tahunAkademik ?? 'N/A'),
                  _InfoItem(Icons.people, 'Kapasitas', '${_selectedKelas!.kuota ?? 0} Mahasiswa'),
                  _InfoItem(Icons.room, 'Ruangan Utama', ruanganUtama),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoCard(BuildContext context, bool isDarkMode, {required String title, required List<_InfoItem> items}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF6366F1),
            ),
          ),
          SizedBox(height: 16.h),
          ...items.map((item) => Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6366F1).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(item.icon, size: 16.sp, color: const Color(0xFF6366F1)),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.label,
                        style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                      ),
                      Text(
                        item.value,
                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )).toList(),
        ],
      ),
    );
  }

  // --- TAB 1: JADWAL ---

  Widget _buildJadwalDetail(bool isDarkMode) {
    return BlocBuilder<AdminPortalBloc, AdminState>(
      buildWhen: (previous, current) => 
          previous.status != current.status || previous.jadwalList != current.jadwalList,
      builder: (context, state) {
        if (state.status == AdminStatus.loading && state.jadwalList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.jadwalList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.event_note, size: 64.sp, color: Colors.grey.withOpacity(0.5)),
                SizedBox(height: 16.h),
                Text('Belum ada jadwal mingguan', style: TextStyle(color: Colors.grey, fontSize: 16.sp)),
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
                    color: Colors.black.withOpacity(0.05),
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
                      color: const Color(0xFF6366F1).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Center(
                      child: Text(
                        jadwal.hari.substring(0, 3).toUpperCase(),
                        style: TextStyle(
                          color: const Color(0xFF6366F1),
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${_formatTime(jadwal.jamMulai)} - ${_formatTime(jadwal.jamSelesai)}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          jadwal.ruangan,
                          style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.indigo, size: 20.sp),
                    onPressed: () => _showEditJadwalDialog(context, jadwal),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red, size: 20.sp),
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

  // --- TAB 2: PERTEMUAN ---

  Widget _buildPertemuanTab(bool isDarkMode) {
    return BlocConsumer<AdminPortalBloc, AdminState>(
      listener: (context, state) {
        if (state.status == AdminStatus.success && state.message != null) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message!)));
        }
      },
      builder: (context, state) {
        if (state.status == AdminStatus.loading && state.pertemuanList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (state.pertemuanList.isEmpty) {
           return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 Icon(Icons.history, size: 64.sp, color: Colors.grey.withOpacity(0.5)),
                 SizedBox(height: 16.h),
                 const Text('Belum ada data pertemuan'),
              ],
            ),
           );
        }

        return RefreshIndicator(
          onRefresh: () async {
            if (_selectedKelas != null) {
              context.read<AdminPortalBloc>().add(LoadPertemuanList(kelasId: _selectedKelas!.kelasId));
            }
          },
          child: ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: state.pertemuanList.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final pertemuan = state.pertemuanList[index];
              return _buildPertemuanCard(context, pertemuan, isDarkMode);
            },
          ),
        );
      },
    );
  }

  Widget _buildPertemuanCard(BuildContext context, AdminPertemuanModel pertemuan, bool isDarkMode) {
    Color statusColor;
    switch (pertemuan.status) {
      case 'Scheduled': statusColor = Colors.blue; break;
      case 'Ongoing': statusColor = Colors.green; break;
      case 'Completed': statusColor = Colors.grey; break;
      case 'Cancelled': statusColor = Colors.red; break;
      default: statusColor = Colors.grey;
    }

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ExpansionTile(
        tilePadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        leading: Container(
          width: 40.w,
          height: 40.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFF6366F1).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Text(
            '${pertemuan.pertemuanKe}',
            style: TextStyle(fontWeight: FontWeight.bold, color: const Color(0xFF6366F1), fontSize: 16.sp),
          ),
        ),
        title: Text(
          pertemuan.topikMateri ?? 'Topik belum diisi',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4.h),
            Wrap(
              spacing: 12.w,
              runSpacing: 4.h,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.calendar_today, size: 14.sp, color: Colors.grey),
                    SizedBox(width: 4.w),
                    Text(
                      _formatDate(pertemuan.tanggalPertemuan),
                      style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.access_time, size: 14.sp, color: Colors.grey),
                    SizedBox(width: 4.w),
                    Text(
                      (pertemuan.waktuMulai != null && pertemuan.waktuSelesai != null)
                          ? '${_formatTime(pertemuan.waktuMulai!)} - ${_formatTime(pertemuan.waktuSelesai!)}'
                          : (pertemuan.jamTerjadwal != null && pertemuan.jamTerjadwal!.contains(' - '))
                              ? '${_formatTime(pertemuan.jamTerjadwal!.split(' - ')[0])} - ${_formatTime(pertemuan.jamTerjadwal!.split(' - ')[1])}'
                              : pertemuan.jamTerjadwal ?? '-',
                      style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 6.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Text(
                pertemuan.status,
                style: TextStyle(color: statusColor, fontSize: 12.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Wrap(
                  spacing: 8.w,
                  runSpacing: 4.h,
                  alignment: WrapAlignment.end,
                  children: [
                    // Edit Button - only show for non-completed pertemuan
                    if (pertemuan.status != 'Completed')
                      TextButton.icon(
                        onPressed: () => _showEditPertemuanDialog(context, pertemuan),
                        icon: const Icon(Icons.edit, size: 18),
                        label: const Text('Edit'),
                      ),
                    // Readonly indicator for completed
                    if (pertemuan.status == 'Completed')
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.lock_outline, size: 16.sp, color: Colors.grey),
                            SizedBox(width: 4.w),
                            Text(
                              'Selesai',
                              style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                            ),
                          ],
                        ),
                      ),
                    // Cancel button
                    if (pertemuan.status != 'Cancelled' &&
                        pertemuan.status != 'Completed')
                      TextButton.icon(
                        onPressed: () => _showCancelPertemuanDialog(context, pertemuan),
                        icon: const Icon(Icons.cancel, size: 18, color: Colors.red),
                        label: const Text('Batal', style: TextStyle(color: Colors.red)),
                      ),
                    // Restart button
                    if (pertemuan.status == 'Cancelled' ||
                        pertemuan.status == 'Completed')
                      TextButton.icon(
                        onPressed: () => _showRestartPertemuanDialog(context, pertemuan),
                        icon: const Icon(Icons.replay, size: 18, color: Colors.orange),
                        label: const Text('Restart', style: TextStyle(color: Colors.orange)),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- DIALOGS FOR PERTEMUAN ---

  void _showEditPertemuanDialog(BuildContext context, AdminPertemuanModel pertemuan) {
     // Capture the bloc from the parent context
     final bloc = context.read<AdminPortalBloc>();
     
     // Load rooms for dropdown
     bloc.add(const LoadAllRuangan(activeOnly: true));

     final topikController = TextEditingController(text: pertemuan.topikMateri);
     final catatanController = TextEditingController(text: ""); // Model doesn't expose it yet, keep empty or bind if available
     final pertemuanKeController = TextEditingController(text: pertemuan.pertemuanKe.toString());
     
     // Parse Date
     DateTime? selectedDate;
     if (pertemuan.tanggalPertemuan != null) {
       try {
         selectedDate = DateFormat('yyyy-MM-dd').parse(pertemuan.tanggalPertemuan!);
       } catch (_) {}
     }
     
     // Parse Time
     TimeOfDay? startTime;
     TimeOfDay? endTime;

     if (pertemuan.waktuMulai != null) {
        try {
          startTime = TimeOfDay.fromDateTime(DateTime.parse(pertemuan.waktuMulai!));
        } catch (_) {}
     } else if (pertemuan.jamTerjadwal != null && pertemuan.jamTerjadwal!.contains('-')) {
        try {
          final parts = pertemuan.jamTerjadwal!.split('-');
          final startParts = parts[0].trim().split(':');
          startTime = TimeOfDay(hour: int.parse(startParts[0]), minute: int.parse(startParts[1]));
        } catch (_) {}
     }

     if (pertemuan.waktuSelesai != null) {
        try {
          endTime = TimeOfDay.fromDateTime(DateTime.parse(pertemuan.waktuSelesai!));
        } catch (_) {}
     } else if (pertemuan.jamTerjadwal != null && pertemuan.jamTerjadwal!.contains('-')) {
        try {
          final parts = pertemuan.jamTerjadwal!.split('-');
          final endParts = parts[1].trim().split(':');
          endTime = TimeOfDay(hour: int.parse(endParts[0]), minute: int.parse(endParts[1]));
        } catch (_) {}
     }

     String selectedStatus = pertemuan.status;
     int? selectedRuanganId = pertemuan.ruanganId;

     final List<String> statusOptions = ['Scheduled', 'Ongoing', 'Completed', 'Cancelled'];

     showDialog(
       context: context,
       builder: (dialogContext) => BlocProvider.value(
         value: bloc,
         child: StatefulBuilder(
           builder: (context, setState) {
             return AlertDialog(
               title: Text('Edit Pertemuan Ke-${pertemuan.pertemuanKe}'),
               content: SingleChildScrollView(
                 child: Column(
                   mainAxisSize: MainAxisSize.min,
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     // Pertemuan Ke
                     TextField(
                       controller: pertemuanKeController,
                       keyboardType: TextInputType.number,
                       decoration: const InputDecoration(
                         labelText: 'Pertemuan Ke',
                         border: OutlineInputBorder(),
                       ),
                     ),
                     SizedBox(height: 16.h),
                     
                     // Date Picker
                     InkWell(
                       onTap: () async {
                         final picked = await showDatePicker(
                           context: context,
                           initialDate: selectedDate ?? DateTime.now(),
                           firstDate: DateTime(2020),
                           lastDate: DateTime(2030),
                         );
                         if (picked != null) {
                           setState(() => selectedDate = picked);
                         }
                       },
                       child: InputDecorator(
                         decoration: const InputDecoration(
                           labelText: 'Tanggal Pertemuan',
                           border: OutlineInputBorder(),
                           suffixIcon: Icon(Icons.calendar_today),
                         ),
                         child: Text(
                           selectedDate != null 
                             ? DateFormat('yyyy-MM-dd').format(selectedDate!) 
                             : 'Pilih Tanggal',
                         ),
                       ),
                     ),
                     SizedBox(height: 16.h),

                     // Time Pickers
                     Row(
                       children: [
                         Expanded(
                           child: InkWell(
                             onTap: () async {
                               final picked = await showTimePicker(
                                 context: context,
                                 initialTime: startTime ?? const TimeOfDay(hour: 8, minute: 0),
                               );
                               if (picked != null) {
                                 setState(() => startTime = picked);
                               }
                             },
                             child: InputDecorator(
                               decoration: const InputDecoration(
                                 labelText: 'Mulai',
                                 border: OutlineInputBorder(),
                               ),
                               child: Text(startTime?.format(context) ?? '--:--'),
                             ),
                           ),
                         ),
                         SizedBox(width: 8.w),
                         Expanded(
                           child: InkWell(
                             onTap: () async {
                               final picked = await showTimePicker(
                                 context: context,
                                 initialTime: endTime ?? const TimeOfDay(hour: 10, minute: 0),
                               );
                               if (picked != null) {
                                 setState(() => endTime = picked);
                               }
                             },
                             child: InputDecorator(
                               decoration: const InputDecoration(
                                 labelText: 'Selesai',
                                 border: OutlineInputBorder(),
                               ),
                               child: Text(endTime?.format(context) ?? '--:--'),
                             ),
                           ),
                         ),
                       ],
                     ),
                     SizedBox(height: 16.h),

                     // Status Dropdown
                     DropdownButtonFormField<String>(
                       value: statusOptions.contains(selectedStatus) ? selectedStatus : null,
                       decoration: const InputDecoration(
                         labelText: 'Status',
                         border: OutlineInputBorder(),
                       ),
                       items: statusOptions.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                       onChanged: (val) {
                         if (val != null) setState(() => selectedStatus = val);
                       },
                     ),
                     SizedBox(height: 16.h),

                     // Ruangan Dropdown (BlocBuilder)
                     BlocBuilder<AdminPortalBloc, AdminState>(
                       builder: (context, state) {
                         if (state.status == AdminStatus.loading && state.allRuanganList == null) {
                           return const Center(child: CircularProgressIndicator());
                         }
                         
                         final ruanganItems = state.allRuanganList ?? [];
                         // Ensure selectedRuanganId exists in list or add placeholder if needed?
                         // If list is empty, maybe fetch failed or still loading.
                         
                         return DropdownButtonFormField<int>(
                           value: selectedRuanganId,
                           decoration: const InputDecoration(
                             labelText: 'Ruangan',
                             border: OutlineInputBorder(),
                           ),
                           items: [
                             const DropdownMenuItem<int>(value: null, child: Text('Default / Tidak ada')),
                             ...ruanganItems.map((r) => DropdownMenuItem(
                               value: r.ruanganId,
                               child: Text('${r.namaRuangan} (${r.kodeRuangan})'),
                             )),
                           ],
                           onChanged: (val) {
                             setState(() => selectedRuanganId = val);
                           },
                         );
                       },
                     ),
                     SizedBox(height: 16.h),

                     // Topik & Catatan
                     TextField(
                       controller: topikController,
                       decoration: const InputDecoration(
                         labelText: 'Topik Materi',
                         border: OutlineInputBorder(),
                       ),
                       maxLines: 2,
                     ),
                     SizedBox(height: 16.h),
                     TextField(
                       controller: catatanController,
                       decoration: const InputDecoration(
                         labelText: 'Catatan (Opsional)',
                         border: OutlineInputBorder(),
                       ),
                       maxLines: 2,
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
                     // Helper to format TimeOfDay to HH:MM
                     String formatTime(TimeOfDay t) {
                       final h = t.hour.toString().padLeft(2, '0');
                       final m = t.minute.toString().padLeft(2, '0');
                       return '$h:$m';
                     }

                     bloc.add(UpdatePertemuan(
                       pertemuanId: pertemuan.pertemuanId,
                       pertemuanKe: int.tryParse(pertemuanKeController.text),
                       tanggalPertemuan: selectedDate != null 
                          ? DateFormat('yyyy-MM-dd').format(selectedDate!) 
                          : null,
                       status: selectedStatus,
                       topikMateri: topikController.text,
                       catatanDosen: catatanController.text.isNotEmpty ? catatanController.text : null,
                       ruanganId: selectedRuanganId,
                       jamMulai: startTime != null ? formatTime(startTime!) : null,
                       jamSelesai: endTime != null ? formatTime(endTime!) : null,
                     ));
                     Navigator.pop(dialogContext);
                   },
                   child: const Text('Simpan'),
                 ),
               ],
             );
           },
         ),
       ),
     );
  }

  void _showCancelPertemuanDialog(BuildContext context, AdminPertemuanModel pertemuan) {
    final bloc = context.read<AdminPortalBloc>();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Batalkan Pertemuan'),
        content: Text('Yakin ingin membatalkan pertemuan ke-${pertemuan.pertemuanKe}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Tidak'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () {
              bloc.add(CancelPertemuan(pertemuan.pertemuanId));
              Navigator.pop(dialogContext);
            },
            child: const Text('Ya, Batalkan'),
          ),
        ],
      ),
    );
  }

  void _showRestartPertemuanDialog(BuildContext context, AdminPertemuanModel pertemuan) {
    final bloc = context.read<AdminPortalBloc>();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Mulai Ulang Pertemuan'),
        content: Text('Aktifkan kembali pertemuan ke-${pertemuan.pertemuanKe}? Status akan berubah menjadi Berlangsung.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Tidak'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
            onPressed: () {
              bloc.add(RestartPertemuan(pertemuan.pertemuanId));
              Navigator.pop(dialogContext);
            },
            child: const Text('Mulai Ulang'),
          ),
        ],
      ),
    );
  }


  // --- DIALOGS FOR JADWAL ---
  // (Copied and adapted from original file)

  void _showCreateJadwalDialog(BuildContext context) {
    final bloc = context.read<AdminPortalBloc>();
    bloc.add(const LoadAvailableRuangan());

    final List<String> typeList = [
      'Jadwal Mingguan',
      'Pertemuan Tunggal',
      'Pertemuan Bulk'
    ];
    String selectedType = 'Jadwal Mingguan';

    final List<String> hariList = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu'
    ];
    String selectedHari = 'Senin';

    final jamMulaiController = TextEditingController(text: '08:00');
    final jamSelesaiController = TextEditingController(text: '10:00');
    final tanggalController = TextEditingController(
        text: DateFormat('yyyy-MM-dd').format(DateTime.now()));
    final pertemuanKeController = TextEditingController(text: '1');
    final dariPertemuanController = TextEditingController(text: '1');
    final sampaiPertemuanController = TextEditingController(text: '14');

    RuanganModel? selectedRuangan;

    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: bloc,
        child: BlocBuilder<AdminPortalBloc, AdminState>(
          buildWhen: (previous, current) =>
              previous.ruanganList != current.ruanganList,
          builder: (blocContext, state) => StatefulBuilder(
            builder: (builderContext, setState) => AlertDialog(
              title: const Text('Tambah Penjadwalan'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      value: selectedType,
                      decoration: const InputDecoration(
                          labelText: 'Tipe Penjadwalan',
                          border: OutlineInputBorder()),
                      items: typeList
                          .map((type) =>
                              DropdownMenuItem(value: type, child: Text(type)))
                          .toList(),
                      onChanged: (value) => setState(() => selectedType = value!),
                    ),
                    SizedBox(height: 16.h),

                    if (selectedType == 'Jadwal Mingguan')
                      DropdownButtonFormField<String>(
                        value: selectedHari,
                        decoration: const InputDecoration(
                            labelText: 'Hari', border: OutlineInputBorder()),
                        items: hariList
                            .map((hari) =>
                                DropdownMenuItem(value: hari, child: Text(hari)))
                            .toList(),
                        onChanged: (value) =>
                            setState(() => selectedHari = value!),
                      ),

                    if (selectedType != 'Jadwal Mingguan')
                      TextField(
                        controller: tanggalController,
                        decoration: InputDecoration(
                          labelText: selectedType == 'Pertemuan Bulk'
                              ? 'Tanggal Mulai'
                              : 'Tanggal Pertemuan',
                          suffixIcon: const Icon(Icons.calendar_today),
                          border: const OutlineInputBorder(),
                        ),
                        readOnly: true,
                        onTap: () async {
                          final date = await showDatePicker(
                            context: builderContext,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now().subtract(const Duration(days: 365)),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (date != null) {
                            tanggalController.text =
                                DateFormat('yyyy-MM-dd').format(date);
                          }
                        },
                      ),

                    if (selectedType == 'Pertemuan Tunggal') ...[
                      SizedBox(height: 12.h),
                      TextField(
                        controller: pertemuanKeController,
                        decoration: const InputDecoration(
                            labelText: 'Pertemuan Ke',
                            border: OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                      ),
                    ],

                    if (selectedType == 'Pertemuan Bulk') ...[
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: dariPertemuanController,
                              decoration: const InputDecoration(
                                  labelText: 'Dari Pertemuan',
                                  border: OutlineInputBorder()),
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: TextField(
                              controller: sampaiPertemuanController,
                              decoration: const InputDecoration(
                                  labelText: 'Sampai Pertemuan',
                                  border: OutlineInputBorder()),
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                    ],

                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: jamMulaiController,
                            decoration: const InputDecoration(
                                labelText: 'Jam Mulai',
                                suffixIcon: Icon(Icons.access_time),
                                border: OutlineInputBorder()),
                            readOnly: true,
                            onTap: () async {
                              final time = await _selectTime(
                                  builderContext, jamMulaiController.text);
                              if (time != null) jamMulaiController.text = time;
                            },
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: TextField(
                            controller: jamSelesaiController,
                            decoration: const InputDecoration(
                                labelText: 'Jam Selesai',
                                suffixIcon: Icon(Icons.access_time),
                                border: OutlineInputBorder()),
                            readOnly: true,
                            onTap: () async {
                              final time = await _selectTime(
                                  builderContext, jamSelesaiController.text);
                              if (time != null) jamSelesaiController.text = time;
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    DropdownButtonFormField<RuanganModel>(
                      value: selectedRuangan,
                      decoration: const InputDecoration(
                        labelText: 'Ruangan',
                        border: OutlineInputBorder(),
                        hintText: 'Pilih ruangan',
                      ),
                      items: state.ruanganList
                          .map((ruangan) => DropdownMenuItem(
                                value: ruangan,
                                child: Text(ruangan.displayName),
                              ))
                          .toList(),
                      onChanged: (value) => setState(() => selectedRuangan = value),
                      isExpanded: true,
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Batal')),
                ElevatedButton(
                  onPressed: () {
                    if (selectedRuangan == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Ruangan harus dipilih')));
                      return;
                    }

                    try {
                      if (selectedType == 'Jadwal Mingguan') {
                        bloc.add(CreateJadwal(
                          kelasId: _selectedKelas!.kelasId,
                          hari: selectedHari,
                          jamMulai: jamMulaiController.text,
                          jamSelesai: jamSelesaiController.text,
                          ruanganId: selectedRuangan!.ruanganId,
                          ruangan: selectedRuangan!.namaRuangan,
                        ));
                      } else if (selectedType == 'Pertemuan Tunggal') {
                        final pKe = int.tryParse(pertemuanKeController.text);
                        if (pKe == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Nomor pertemuan tidak valid')));
                          return;
                        }
                        bloc.add(CreatePertemuan(
                          kelasId: _selectedKelas!.kelasId,
                          tahunAkademikId: _selectedKelas!.tahunAkademikId,
                          pertemuanKe: pKe,
                          tanggalPertemuan: tanggalController.text,
                          waktuMulai: jamMulaiController.text,
                          waktuSelesai: jamSelesaiController.text,
                          ruanganId: selectedRuangan!.ruanganId,
                        ));
                      } else if (selectedType == 'Pertemuan Bulk') {
                        final dari = int.tryParse(dariPertemuanController.text);
                        final sampai = int.tryParse(sampaiPertemuanController.text);
                        if (dari == null || sampai == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Nomor pertemuan tidak valid')));
                          return;
                        }
                        bloc.add(GeneratePertemuanBulk(
                          kelasId: _selectedKelas!.kelasId,
                          tahunAkademikId: _selectedKelas!.tahunAkademikId,
                          dariPertemuan: dari,
                          sampaiPertemuan: sampai,
                          tanggalMulai: tanggalController.text,
                          waktuMulai: jamMulaiController.text,
                          waktuSelesai: jamSelesaiController.text,
                          ruanganId: selectedRuangan!.ruanganId,
                        ));
                      }
                      Navigator.pop(dialogContext);
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Terjadi kesalahan: $e')));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6366F1),
                      foregroundColor: Colors.white),
                  child: const Text('Simpan'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showEditJadwalDialog(BuildContext context, dynamic jadwal) {
    // Get bloc instance before showing dialog
    final bloc = context.read<AdminPortalBloc>();
    bloc.add(const LoadAvailableRuangan());
    
    final List<String> hariList = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];
    String selectedHari = jadwal.hari;
    final jamMulaiController = TextEditingController(text: _formatTime(jadwal.jamMulai));
    final jamSelesaiController = TextEditingController(text: _formatTime(jadwal.jamSelesai));
    // Note: jadwal.ruanganId may be null for old data, we need to handle that
    int? selectedRuanganId = jadwal.ruanganId;

    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: bloc,
        child: BlocBuilder<AdminPortalBloc, AdminState>(
          buildWhen: (previous, current) => previous.ruanganList != current.ruanganList,
          builder: (blocContext, state) {
            // Try to find matching ruangan from list
            RuanganModel? selectedRuangan;
            if (selectedRuanganId != null && state.ruanganList.isNotEmpty) {
              selectedRuangan = state.ruanganList.where((r) => r.ruanganId == selectedRuanganId).firstOrNull;
            }
            
            return StatefulBuilder(
              builder: (builderContext, setState) => AlertDialog(
                title: const Text('Edit Jadwal'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<String>(
                        value: selectedHari,
                        decoration: const InputDecoration(labelText: 'Hari', border: OutlineInputBorder()),
                        items: hariList.map((hari) => DropdownMenuItem(value: hari, child: Text(hari))).toList(),
                        onChanged: (value) => setState(() => selectedHari = value!),
                      ),
                      SizedBox(height: 12.h),
                      TextField(
                        controller: jamMulaiController,
                        decoration: const InputDecoration(labelText: 'Jam Mulai', suffixIcon: Icon(Icons.access_time), border: OutlineInputBorder()),
                        readOnly: true,
                        onTap: () async {
                          final time = await _selectTime(builderContext, jamMulaiController.text);
                          if (time != null) jamMulaiController.text = time;
                        },
                      ),
                      SizedBox(height: 12.h),
                      TextField(
                        controller: jamSelesaiController,
                        decoration: const InputDecoration(labelText: 'Jam Selesai', suffixIcon: Icon(Icons.access_time), border: OutlineInputBorder()),
                        readOnly: true,
                        onTap: () async {
                          final time = await _selectTime(builderContext, jamSelesaiController.text);
                          if (time != null) jamSelesaiController.text = time;
                        },
                      ),
                      SizedBox(height: 12.h),
                      DropdownButtonFormField<RuanganModel>(
                        value: selectedRuangan,
                        decoration: InputDecoration(
                          labelText: 'Ruangan',
                          border: const OutlineInputBorder(),
                          hintText: jadwal.ruangan ?? 'Pilih ruangan',
                        ),
                        items: state.ruanganList.map((ruangan) => DropdownMenuItem(
                          value: ruangan,
                          child: Text(ruangan.displayName),
                        )).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedRuangan = value;
                            selectedRuanganId = value?.ruanganId;
                          });
                        },
                        isExpanded: true,
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Batal')),
                  ElevatedButton(
                    onPressed: () {
                      if (selectedRuanganId == null) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ruangan harus dipilih')));
                        return;
                      }
                      bloc.add(UpdateJadwal(
                        jadwalId: jadwal.jadwalId,
                        kelasId: _selectedKelas!.kelasId,
                        hari: selectedHari,
                        jamMulai: jamMulaiController.text,
                        jamSelesai: jamSelesaiController.text,
                        ruanganId: selectedRuanganId!,
                        ruangan: selectedRuangan?.namaRuangan ?? jadwal.ruangan,
                      ));
                      Navigator.pop(dialogContext);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6366F1), foregroundColor: Colors.white),
                    child: const Text('Simpan'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, dynamic jadwal) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Jadwal'),
        content: Text('Yakin ingin menghapus jadwal ${jadwal.hari}, ${_formatTime(jadwal.jamMulai)}-${_formatTime(jadwal.jamSelesai)}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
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
      if (parts.length >= 2) {
        initialTime = TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
      }
    } catch (e) {
      initialTime = TimeOfDay.now();
    }

    final TimeOfDay? picked = await showTimePicker(context: context, initialTime: initialTime);

    if (picked != null) {
      final hour = picked.hour.toString().padLeft(2, '0');
      final minute = picked.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    }
    return null;
  }
}

class _InfoItem {
  final IconData icon;
  final String label;
  final String value;

  _InfoItem(this.icon, this.label, this.value);
}
