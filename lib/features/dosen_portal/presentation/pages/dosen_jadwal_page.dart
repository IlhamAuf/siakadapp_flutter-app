import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';
import 'dosen_jadwal_detail_page.dart';

class DosenJadwalPage extends StatelessWidget {
  const DosenJadwalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadDosenKelas()),
      child: const _DosenJadwalView(),
    );
  }
}

class _DosenJadwalView extends StatefulWidget {
  const _DosenJadwalView();

  @override
  State<_DosenJadwalView> createState() => _DosenJadwalViewState();
}

class _DosenJadwalViewState extends State<_DosenJadwalView> {
  final Set<int> _loadedKelas = {};
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _selectedDayIndex = DateTime.now().weekday - 1; // 0 for Monday, 6 for Sunday

  final List<String> _days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _selectedDayIndex = _selectedDate.weekday - 1;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      locale: const Locale('id', 'ID'),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor,
              onPrimary: Colors.white,
              onSurface: Theme.of(context).textTheme.displayLarge?.color ?? Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _selectedDayIndex = picked.weekday - 1;
      });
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
    final primaryColor = Theme.of(context).primaryColor;
    
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Jadwal Mengajar'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen'),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).textTheme.displayLarge?.color,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: () => _selectDate(context),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: BlocBuilder<DosenPortalBloc, DosenState>(
        builder: (context, state) {
          if (state.status == DosenStatus.loading && state.dosenKelas.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == DosenStatus.failure && state.dosenKelas.isEmpty) {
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

          // Auto-load jadwal for all classes
          for (final kelas in state.dosenKelas) {
            if (!_loadedKelas.contains(kelas.kelasId) && state.jadwalMap[kelas.kelasId] == null) {
              _loadedKelas.add(kelas.kelasId);
              context.read<DosenPortalBloc>().add(LoadJadwalKelas(kelas.kelasId));
              context.read<DosenPortalBloc>().add(CheckOngoingMeeting(kelas.kelasId));
            }
          }

          // Flatten and filter schedules
          final schedules = <Map<String, dynamic>>[];
          for (final kelas in state.dosenKelas) {
            final jadwalList = state.jadwalMap[kelas.kelasId];
            if (jadwalList != null && jadwalList.isNotEmpty) {
              for (final jadwal in jadwalList) {
                final courseName = (kelas.mataKuliah?.namaMk ?? '').toLowerCase();
                final className = (kelas.namaKelas ?? '').toLowerCase();
                final query = _searchQuery.toLowerCase();
                final dayMatch = jadwal.hari.trim().toLowerCase() == _days[_selectedDayIndex].toLowerCase();
                
                if ((courseName.contains(query) || className.contains(query)) && dayMatch) {
                  schedules.add({'kelas': kelas, 'jadwal': jadwal});
                }
              }
            }
          }

          // Sort schedules by start time
          schedules.sort((a, b) => a['jadwal'].jamMulai.compareTo(b['jadwal'].jamMulai));

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Cari mata kuliah...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),

              // Day Selector
              Container(
                height: 80.h,
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  itemCount: _days.length,
                  itemBuilder: (context, index) {
                    final isSelected = _selectedDayIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedDayIndex = index;
                          // Update selected date to the next occurrence of this day if needed, 
                          // but for now just changing the filter is enough
                        });
                      },
                      child: Container(
                        width: 50.w,
                        margin: EdgeInsets.symmetric(horizontal: 5.w),
                        decoration: BoxDecoration(
                          color: isSelected ? primaryColor : (isDarkMode ? const Color(0xFF2B2A2A) : Colors.white),
                          borderRadius: BorderRadius.circular(15.r),
                          boxShadow: [
                            if (!isSelected)
                              BoxShadow(
                                color: Colors.black.withOpacity(0.03),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _days[index].substring(0, 1),
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: isSelected ? Colors.white : Colors.grey,
                              ),
                            ),
                            if (isSelected)
                              Container(
                                margin: EdgeInsets.only(top: 4.h),
                                width: 4.w,
                                height: 4.w,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 5.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Jadwal Hari ${_days[_selectedDayIndex]}',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.displayLarge?.color,
                      ),
                    ),
                    Text(
                      _getIndonesianDate(_selectedDate),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: schedules.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.event_busy, size: 64.sp, color: Colors.grey.withOpacity(0.5)),
                            SizedBox(height: 16.h),
                            Text(
                              'Tidak ada jadwal untuk hari ini',
                              style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 20.h),
                        itemCount: schedules.length,
                        itemBuilder: (context, index) {
                          final item = schedules[index];
                          return _buildTimelineItem(context, item['kelas'], item['jadwal'], state, isDarkMode, index == schedules.length - 1);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTimelineItem(BuildContext context, dynamic kelas, dynamic jadwal, DosenState state, bool isDarkMode, bool isLast) {
    final activePertemuan = (state.ongoingMeetings ?? {})[kelas.kelasId];
    final isMeetingActive = activePertemuan != null;
    final isCompleted = (state.completedMeetings ?? {}).containsKey(kelas.kelasId);
    final primaryColor = Theme.of(context).primaryColor;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline Column
          SizedBox(
            width: 60.w,
            child: Column(
              children: [
                Text(
                  _extractHour(jadwal.jamMulai),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.displayLarge?.color,
                  ),
                ),
                Text(
                  _getTimeLabel(jadwal.jamMulai),
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: Colors.grey,
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 2.w,
                    margin: EdgeInsets.symmetric(vertical: 10.h),
                    color: isLast ? Colors.transparent : Colors.grey.withOpacity(0.2),
                  ),
                ),
              ],
            ),
          ),

          // Card Column
          Expanded(
            child: GestureDetector(
              onTap: () {
                final bloc = context.read<DosenPortalBloc>();
                Navigator.of(context, rootNavigator: true).push(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: bloc,
                      child: DosenJadwalDetailPage(jadwal: jadwal, kelas: kelas),
                    ),
                  ),
                );
              },
              child: Container(
                margin: EdgeInsets.only(bottom: 20.h),
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: isDarkMode ? const Color(0xFF2B2A2A) : Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Status Icon
                    Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: (isMeetingActive ? Colors.red : (isCompleted ? Colors.green : primaryColor)).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isMeetingActive ? Icons.play_arrow : (isCompleted ? Icons.check : Icons.school),
                        size: 20.sp,
                        color: isMeetingActive ? Colors.red : (isCompleted ? Colors.green : primaryColor),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            kelas.mataKuliah?.namaMk ?? 'Mata Kuliah',
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).textTheme.displayLarge?.color,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            '${kelas.namaKelas} • ${jadwal.ruangan}',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right, color: Colors.grey.withOpacity(0.5)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _extractHour(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      int hour = dateTime.hour;
      if (hour > 12) hour -= 12;
      if (hour == 0) hour = 12;
      return hour.toString().padLeft(2, '0');
    } catch (e) {
      return timestamp.split(':').first;
    }
  }

  String _getTimeLabel(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final hour = dateTime.hour;
      if (hour >= 4 && hour < 11) return 'Pagi';
      if (hour >= 11 && hour < 15) return 'Siang';
      if (hour >= 15 && hour < 18) return 'Sore';
      return 'Malam';
    } catch (e) {
      return 'Pagi';
    }
  }

  String _getIndonesianDate(DateTime date) {
    const months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}
