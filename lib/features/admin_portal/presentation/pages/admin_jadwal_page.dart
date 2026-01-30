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
         _showModernAlert(
            context,
            title: 'Kesalahan',
            message: 'Gagal memuat data kelas: ${failure.message}',
            type: 'error',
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
          
          _showModernAlert(
            context,
            title: 'Gagal',
            message: errorMessage,
            type: 'error',
          );
        } else if (state.status == AdminStatus.success && state.message != null) {
          _showModernAlert(
            context,
            title: 'Berhasil',
            message: state.message!,
            type: 'success',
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
        backgroundColor: isDarkMode ? const Color(0xFF121212) : const Color(0xFFF8F9FD),
        appBar: AppBar(
          toolbarHeight: 90.h,
          backgroundColor: Colors.transparent,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          title: Padding(
            padding: EdgeInsets.only(top: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _selectedKelas!.namaKelas,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                     Icon(Icons.person_pin_rounded, size: 16.sp, color: Colors.white70),
                     SizedBox(width: 6.w),
                     Expanded(
                       child: Text(
                        _selectedKelas!.dosen?.namaDosen ?? "Dosen N/A",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withOpacity(0.9),
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                     ),
                  ],
                ),
              ],
            ),
          ),
          leading: Padding(
            padding: EdgeInsets.only(top: 12.h, left: 8.w),
            child: IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded, size: 22.sp, color: Colors.white),
              onPressed: () => context.go('/dashboard/kelas'),
            ),
          ),
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(32.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4F46E5).withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
          ),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(60.h),
            child: Container(
              margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 16.h),
              height: 44.h,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: TabBar(
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: Colors.white,
                ),
                indicatorPadding: EdgeInsets.all(3.w),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: const Color(0xFF4F46E5),
                unselectedLabelColor: Colors.white.withOpacity(0.9),
                labelStyle: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
                unselectedLabelStyle: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.normal),
                tabs: const [
                  Tab(text: 'Ringkasan'),
                  Tab(text: 'Jadwal'),
                  Tab(text: 'Pertemuan'),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildRingkasanTab(isDarkMode),
            _buildJadwalDetail(isDarkMode),
            _buildPertemuanTab(isDarkMode),
          ],
        ),
        floatingActionButton: Padding(
          padding: EdgeInsets.only(bottom: 12.h), // Extra padding to avoid cut-off
          child: _buildFloatingActionButton(context),
        ),
      ),
    );
  }

  Widget? _buildFloatingActionButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFFA855F7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: FloatingActionButton.extended(
        onPressed: () => _showCreateJadwalDialog(context),
        backgroundColor: Colors.transparent,
        elevation: 0,
        icon: Icon(Icons.add_rounded, color: Colors.white, size: 22.sp),
        label: Text(
          'Tambah Jadwal',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13.sp,
          ),
        ),
      ),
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
              // Top Lecturer Card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDarkMode 
                      ? [const Color(0xFF1E1E2E), const Color(0xFF2D2D44)]
                      : [Colors.white, const Color(0xFFF0F2F5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 64.w,
                      height: 64.w,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6366F1), Color(0xFFA855F7)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Center(
                        child: Icon(Icons.person, color: Colors.white, size: 32.sp),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _selectedKelas!.dosen?.namaDosen ?? 'Dosen N/A',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: isDarkMode ? Colors.white : const Color(0xFF1F2937),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'Dosen Pengampu',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 16.h),
              
              // Course Section
              _buildModernSectionTitle('Detail Mata Kuliah', isDarkMode),
              SizedBox(height: 10.h),
              GridView.count(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 1.8,
                mainAxisSpacing: 10.w,
                crossAxisSpacing: 10.w,
                children: [
                   _buildInfoTile('Kode MK', _selectedKelas!.mataKuliah?.kodeMk ?? 'N/A', Icons.qr_code_rounded, const Color(0xFF6366F1), isDarkMode),
                   _buildInfoTile('Nama MK', _selectedKelas!.mataKuliah?.namaMk ?? 'N/A', Icons.book_rounded, const Color(0xFF10B981), isDarkMode),
                   _buildInfoTile('SKS', '${_selectedKelas!.mataKuliah?.sks ?? 0} SKS', Icons.auto_awesome_rounded, const Color(0xFFF59E0B), isDarkMode),
                   _buildInfoTile('Jenis', _selectedKelas!.mataKuliah?.tipeMk ?? 'Wajib', Icons.category_rounded, const Color(0xFFEC4899), isDarkMode),
                ],
              ),

              SizedBox(height: 16.h),
              
              // Academic Section
              _buildModernSectionTitle('Informasi Akademik', isDarkMode),
              SizedBox(height: 10.h),
              _buildInfoCard(
                context,
                isDarkMode,
                items: [
                  _InfoItem(Icons.calendar_month_rounded, 'Tahun Akademik', adminJadwal.tahunAkademik ?? 'N/A'),
                  _InfoItem(Icons.people_alt_rounded, 'Kapasitas Kelas', '${_selectedKelas!.kuota ?? 0} Mahasiswa'),
                  _InfoItem(Icons.room_preferences_rounded, 'Ruangan Utama', ruanganUtama),
                ],
              ),
              
              SizedBox(height: 100.h), // Provide space for FAB
            ],
          ),
        );
      },
    );
  }

  Widget _buildModernSectionTitle(String title, bool isDarkMode) {
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 16.h,
          decoration: BoxDecoration(
            color: const Color(0xFF6366F1),
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          title,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.grey[300] : const Color(0xFF374151),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTile(String label, String value, IconData icon, Color color, bool isDarkMode) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E2E) : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 14.sp, color: color),
              SizedBox(width: 6.w),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: isDarkMode ? Colors.grey[500] : Colors.grey[500],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : const Color(0xFF1F2937),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, bool isDarkMode, {required List<_InfoItem> items}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E2E) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 6.h),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6366F1).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(item.icon, size: 20.sp, color: const Color(0xFF6366F1)),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.label,
                            style: TextStyle(fontSize: 12.sp, color: Colors.grey[500]),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            item.value,
                            style: TextStyle(
                              fontSize: 14.sp, 
                              fontWeight: FontWeight.bold,
                              color: isDarkMode ? Colors.white : const Color(0xFF1F2937),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (index < items.length - 1)
                Divider(height: 1, color: isDarkMode ? Colors.grey[800] : Colors.grey[100]),
            ],
          );
        }).toList(),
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
          return _buildEmptyState(
            'Belum ada jadwal mingguan',
            'Tambahkan jadwal rutin untuk kelas ini.',
            Icons.calendar_month_rounded,
          );
        }

        return ListView.builder(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 80.h),
          itemCount: state.jadwalList.length,
          itemBuilder: (context, index) {
            final jadwal = state.jadwalList[index];
            return Container(
              margin: EdgeInsets.only(bottom: 10.h),
              decoration: BoxDecoration(
                color: isDarkMode ? const Color(0xFF1E1E2E) : Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      Container(
                        width: 6.w,
                        color: const Color(0xFF6366F1),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(16.w),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      jadwal.hari,
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                        color: isDarkMode ? Colors.white : const Color(0xFF1F2937),
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Row(
                                      children: [
                                        Icon(Icons.access_time_rounded, size: 14.sp, color: Colors.grey),
                                        SizedBox(width: 4.w),
                                        Text(
                                          '${_formatTime(jadwal.jamMulai)} - ${_formatTime(jadwal.jamSelesai)}',
                                          style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
                                        ),
                                        SizedBox(width: 12.w),
                                        Icon(Icons.room_rounded, size: 14.sp, color: Colors.grey),
                                        SizedBox(width: 4.w),
                                        Text(
                                          jadwal.ruangan,
                                          style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: Icon(Icons.edit_rounded, size: 20.sp, color: const Color(0xFF6366F1)),
                                    onPressed: () => _showEditJadwalDialog(context, jadwal),
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete_outline_rounded, size: 20.sp, color: Colors.red),
                                    onPressed: () => _showDeleteConfirmation(context, jadwal),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(String title, String subtitle, IconData icon) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 48.sp, color: const Color(0xFF6366F1).withOpacity(0.5)),
          ),
          SizedBox(height: 16.h),
          Text(
            title,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.grey[700]),
          ),
          SizedBox(height: 8.h),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.sp, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  // --- TAB 2: PERTEMUAN ---

  Widget _buildPertemuanTab(bool isDarkMode) {
    return BlocConsumer<AdminPortalBloc, AdminState>(
      listener: (context, state) {
        if (state.status == AdminStatus.success && state.message != null) {
          // Success handled by main BlocListener
        }
      },
      builder: (context, state) {
        if (state.status == AdminStatus.loading && state.pertemuanList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (state.pertemuanList.isEmpty) {
           return _buildEmptyState(
            'Belum ada data pertemuan',
            'Gunakan bulk generate untuk membuat pertemuan semester.',
            Icons.history,
           );
        }

        return RefreshIndicator(
          onRefresh: () async {
            if (_selectedKelas != null) {
              context.read<AdminPortalBloc>().add(LoadPertemuanList(kelasId: _selectedKelas!.kelasId));
            }
          },
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 80.h),
            itemCount: state.pertemuanList.length,
            separatorBuilder: (_, __) => SizedBox(height: 10.h),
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
    IconData statusIcon;
    switch (pertemuan.status) {
      case 'Scheduled': statusColor = const Color(0xFF6366F1); statusIcon = Icons.schedule_rounded; break;
      case 'Ongoing': statusColor = const Color(0xFF10B981); statusIcon = Icons.play_circle_outline_rounded; break;
      case 'Completed': statusColor = const Color(0xFF6B7280); statusIcon = Icons.check_circle_outline_rounded; break;
      case 'Cancelled': statusColor = const Color(0xFFEF4444); statusIcon = Icons.cancel_outlined; break;
      default: statusColor = Colors.grey; statusIcon = Icons.help_outline_rounded;
    }

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E2E) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
            leading: Container(
              width: 44.w,
              height: 44.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [statusColor.withOpacity(0.2), statusColor.withOpacity(0.05)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: Text(
                '${pertemuan.pertemuanKe}',
                style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  color: statusColor, 
                  fontSize: 16.sp,
                ),
              ),
            ),
            title: Text(
              pertemuan.topikMateri ?? 'Topik belum diisi',
              style: TextStyle(
                fontWeight: FontWeight.bold, 
                fontSize: 15.sp,
                color: isDarkMode ? Colors.white : const Color(0xFF1F2937),
              ),
            ),
            subtitle: Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Wrap(
                spacing: 12.w,
                runSpacing: 4.h,
                children: [
                  _buildMeetingInfoItem(
                    icon: Icons.calendar_today_rounded,
                    text: _formatDate(pertemuan.tanggalPertemuan),
                    isDarkMode: isDarkMode,
                  ),
                  _buildMeetingStatusBadge(
                    text: pertemuan.status,
                    color: statusColor,
                    icon: statusIcon,
                  ),
                ],
              ),
            ),
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.black.withOpacity(0.1) : Colors.grey[50],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _buildMeetingDetailItem(
                          icon: Icons.access_time_rounded,
                          label: 'Waktu',
                          value: (pertemuan.waktuMulai != null && pertemuan.waktuSelesai != null)
                              ? '${_formatTime(pertemuan.waktuMulai!)} - ${_formatTime(pertemuan.waktuSelesai!)}'
                              : (pertemuan.jamTerjadwal != null && pertemuan.jamTerjadwal!.contains(' - '))
                                  ? '${_formatTime(pertemuan.jamTerjadwal!.split(' - ')[0])} - ${_formatTime(pertemuan.jamTerjadwal!.split(' - ')[1])}'
                                  : pertemuan.jamTerjadwal ?? '-',
                          isDarkMode: isDarkMode,
                        ),
                        SizedBox(width: 24.w),
                        _buildMeetingDetailItem(
                          icon: Icons.room_rounded,
                          label: 'Ruangan',
                          value: pertemuan.ruanganNama ?? '-',
                          isDarkMode: isDarkMode,
                        ),
                      ],
                    ),

                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                         // Actions... (using same logic but better styling)
                         _buildMeetingActions(context, pertemuan),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMeetingInfoItem({required IconData icon, required String text, required bool isDarkMode}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14.sp, color: Colors.grey[500]),
        SizedBox(width: 4.w),
        Text(
          text,
          style: TextStyle(fontSize: 12.sp, color: isDarkMode ? Colors.grey[400] : Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildMeetingStatusBadge({required String text, required Color color, required IconData icon}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12.sp, color: color),
          SizedBox(width: 4.w),
          Text(
            text,
            style: TextStyle(color: color, fontSize: 11.sp, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildMeetingDetailItem({required IconData icon, required String label, required String value, required bool isDarkMode}) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: const Color(0xFF6366F1).withOpacity(0.7)),
          SizedBox(width: 12.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 11.sp, color: Colors.grey[500])),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13.sp, 
                  fontWeight: FontWeight.w600,
                  color: isDarkMode ? Colors.white : const Color(0xFF374151),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMeetingActions(BuildContext context, AdminPertemuanModel pertemuan) {
    return Wrap(
      spacing: 8.w,
      children: [
        if (pertemuan.status != 'Completed')
          _buildActionButton(
            label: 'Edit',
            icon: Icons.edit_rounded,
            color: const Color(0xFF6366F1),
            onPressed: () => _showEditPertemuanDialog(context, pertemuan),
          ),
        if (pertemuan.status != 'Cancelled' && pertemuan.status != 'Completed')
          _buildActionButton(
            label: 'Batal',
            icon: Icons.cancel_rounded,
            color: Colors.red,
            onPressed: () => _showCancelPertemuanDialog(context, pertemuan),
          ),
        if (pertemuan.status == 'Cancelled' || pertemuan.status == 'Completed')
          _buildActionButton(
            label: 'Mulai Ulang',
            icon: Icons.refresh_rounded,
            color: Colors.orange,
            onPressed: () => _showRestartPertemuanDialog(context, pertemuan),
          ),
      ],
    );
  }

  Widget _buildActionButton({required String label, required IconData icon, required Color color, required VoidCallback onPressed}) {
    return TextButton.icon(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        backgroundColor: color.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      ),
      icon: Icon(icon, size: 16.sp),
      label: Text(label, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold)),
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
                      _showModernAlert(
                        context,
                        title: 'Peringatan',
                        message: 'Ruangan harus dipilih',
                        type: 'warning',
                      );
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
                        ));
                      } else if (selectedType == 'Pertemuan Tunggal') {
                        final pKe = int.tryParse(pertemuanKeController.text);
                        if (pKe == null) {
                          _showModernAlert(
                            context,
                            title: 'Peringatan',
                            message: 'Nomor pertemuan tidak valid',
                            type: 'warning',
                          );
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
                          _showModernAlert(
                            context,
                            title: 'Peringatan',
                            message: 'Nomor pertemuan tidak valid',
                            type: 'warning',
                          );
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
                      _showModernAlert(
                        context,
                        title: 'Kesalahan',
                        message: 'Terjadi kesalahan: $e',
                        type: 'error',
                      );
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
                        _showModernAlert(
                          context,
                          title: 'Peringatan',
                          message: 'Ruangan harus dipilih',
                          type: 'warning',
                        );
                        return;
                      }
                      bloc.add(UpdateJadwal(
                        jadwalId: jadwal.jadwalId,
                        kelasId: _selectedKelas!.kelasId,
                        hari: selectedHari,
                        jamMulai: jamMulaiController.text,
                        jamSelesai: jamSelesaiController.text,
                        ruanganId: selectedRuanganId!,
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

  void _showModernAlert(BuildContext context, {required String title, required String message, required String type}) {
    Color primaryColor;
    IconData icon;
    
    switch (type) {
      case 'success':
        primaryColor = const Color(0xFF10B981);
        icon = Icons.check_circle_outline_rounded;
        break;
      case 'error':
        primaryColor = const Color(0xFFEF4444);
        icon = Icons.error_outline_rounded;
        break;
      case 'warning':
        primaryColor = const Color(0xFFF59E0B);
        icon = Icons.warning_amber_rounded;
        break;
      default:
        primaryColor = const Color(0xFF6366F1);
        icon = Icons.info_outline_rounded;
    }

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF1E1E2E) : Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: primaryColor, size: 40.sp),
              ),
              SizedBox(height: 16.h),
              Text(
                title,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).brightness == Brightness.dark ? Colors.white : const Color(0xFF1F2937),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),
              SizedBox(height: 24.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                    elevation: 0,
                  ),
                  child: Text(
                    'Tutup',
                    style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String label;
  final String value;

  _InfoItem(this.icon, this.label, this.value);
}
