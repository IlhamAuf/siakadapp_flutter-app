import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shimmer/shimmer.dart';
import '../../../jadwal/presentation/bloc/jadwal_bloc.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../../core/theme/app_colors.dart';

class StudentJadwalPage extends StatefulWidget {
  const StudentJadwalPage({super.key});

  @override
  State<StudentJadwalPage> createState() => _StudentJadwalPageState();
}

class _StudentJadwalPageState extends State<StudentJadwalPage> {
  DateTime _selectedDate = DateTime.now();
  late ScrollController _calendarScrollController;
  bool _isLocaleInitialized = false;
  
  static const int _infiniteCount = 3650;
  static const int _initialIndex = _infiniteCount ~/ 2;
  
  // Cached DateFormats for performance
  // Using 'id_ID' for Indonesian locale and 24-hour format (HH:mm)
  static final DateFormat _monthYearFormat = DateFormat('MMMM yyyy', 'id_ID');
  static final DateFormat _dayNameFormat = DateFormat('E', 'id_ID');
  static final DateFormat _hourFormat = DateFormat('HH', 'id_ID');
  static final DateFormat _timeRangeFormat = DateFormat('HH:mm', 'id_ID'); 

  @override
  void initState() {
    super.initState();
    _calendarScrollController = ScrollController();
    
    initializeDateFormatting('id_ID', null).then((_) {
      if (mounted) {
        setState(() {
          _isLocaleInitialized = true;
        });
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToDate(DateTime.now(), animate: false);
        });
      }
    });
  }

  @override
  void dispose() {
    _calendarScrollController.dispose();
    super.dispose();
  }

  void _scrollToDate(DateTime date, {bool animate = true}) {
    if (!_calendarScrollController.hasClients) return;

    final today = DateTime.now();
    final startOfToday = DateTime(today.year, today.month, today.day);
    final startOfTarget = DateTime(date.year, date.month, date.day);
    final diffDays = startOfTarget.difference(startOfToday).inDays;
    
    final targetIndex = _initialIndex + diffDays;
    
    final screenWidth = MediaQuery.of(context).size.width;
    final scaledItemWidth = 72.w; // Match itemExtent
    
    final offset = (targetIndex * scaledItemWidth) - (screenWidth / 2) + (scaledItemWidth / 2);

    if (animate) {
      _calendarScrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _calendarScrollController.jumpTo(offset);
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    try {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: _selectedDate,
        firstDate: DateTime(2020),
        lastDate: DateTime(2030),
        locale: const Locale('id', 'ID'),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF6B6BE7),
                onPrimary: Colors.white,
                onSurface: Color(0xFF1F2937),
              ),
            ),
            child: child!,
          );
        },
      );
      if (picked != null && picked != _selectedDate) {
        setState(() {
          _selectedDate = picked;
        });
        _scrollToDate(picked);
      }
    } catch (e) {
      debugPrint('Error showing date picker: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal membuka kalender: $e')),
      );
    }
  }

  String _getDayName(DateTime date) {
    const days = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu'
    ];
    return days[date.weekday - 1];
  }

  List<JadwalModel> _getSchedulesForDate(
      List<JadwalModel> allSchedules, DateTime date) {
    final dayName = _getDayName(date);
    final schedules =
        allSchedules.where((s) => s.hari.trim() == dayName).toList();
    schedules.sort((a, b) => a.jamMulai.compareTo(b.jamMulai));
    return schedules;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLocaleInitialized) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return BlocProvider(
      create: (context) => GetIt.I<JadwalBloc>()..add(LoadJadwal()),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: Text(
            'Jadwal Kuliah',
            style: TextStyle(
              color: Theme.of(context).textTheme.displayLarge?.color,
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.calendar_month_rounded, size: 20.sp, color: const Color(0xFF6B6BE7)),
              onPressed: () => _selectDate(context),
              tooltip: 'Pilih Tanggal',
            ),
            IconButton(
              icon: Icon(Icons.today_rounded, size: 20.sp, color: const Color(0xFF6B6BE7)),
              onPressed: () {
                final now = DateTime.now();
                setState(() {
                  _selectedDate = now;
                });
                _scrollToDate(now);
              },
              tooltip: 'Hari Ini',
            ),
            SizedBox(width: 8.w),
          ],
        ),
        body: Column(
          children: [
            // Calendar Strip
            Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              padding: EdgeInsets.only(bottom: 16.h),
              child: Column(
                children: [
                  // Month Year Header
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _monthYearFormat.format(_selectedDate),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).textTheme.displayLarge?.color,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Date List
                  SizedBox(
                    height: 90.h,
                    child: ListView.builder(
                      controller: _calendarScrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: _infiniteCount,
                      itemExtent: 72.w, 
                      itemBuilder: (context, index) {
                        final daysFromStart = index - _initialIndex;
                        final date = DateTime.now().add(Duration(days: daysFromStart));
                        final isSelected = DateUtils.isSameDay(date, _selectedDate);
                        
                        return _TimelineCalendarItem(
                          date: date,
                          isSelected: isSelected,
                          dayNameFormat: _dayNameFormat,
                          onTap: () {
                            setState(() {
                              _selectedDate = date;
                            });
                            _scrollToDate(date);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            
            // Schedule List
            Expanded(
              child: BlocBuilder<JadwalBloc, JadwalState>(
                builder: (context, state) {
                  if (state.status == JadwalStatus.loading) {
                    return ListView.separated(
                      padding: EdgeInsets.all(20.w),
                      itemCount: 5,
                      separatorBuilder: (context, index) => SizedBox(height: 24.h),
                      itemBuilder: (context, index) => const _ScheduleSkeleton(),
                    );
                  }

                  if (state.status == JadwalStatus.failure) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error_outline,
                              size: 48.sp, color: Colors.red),
                          SizedBox(height: 16.h),
                          Text('Gagal memuat jadwal',
                              style: TextStyle(color: Colors.grey[600])),
                          TextButton(
                            onPressed: () =>
                                context.read<JadwalBloc>().add(LoadJadwal()),
                            child: const Text('Coba Lagi'),
                          ),
                        ],
                      ),
                    );
                  }

                  final schedules =
                      _getSchedulesForDate(state.jadwalList, _selectedDate);

                  if (schedules.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.event_note_rounded,
                            size: 64.sp,
                            color: Colors.grey[300],
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            'Tidak Ada Jadwal',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                    itemCount: schedules.length,
                    itemBuilder: (context, index) {
                      return _TimelineRow(
                        jadwal: schedules[index],
                        isLast: index == schedules.length - 1,
                        index: index,
                        hourFormat: _hourFormat,
                        timeRangeFormat: _timeRangeFormat,
                        selectedDate: _selectedDate,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineCalendarItem extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final DateFormat dayNameFormat;
  final VoidCallback onTap;

  const _TimelineCalendarItem({
    required this.date,
    required this.isSelected,
    required this.dayNameFormat,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 6.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              dayNameFormat.format(date),
              style: TextStyle(
                fontSize: 11.sp,
                color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              width: 50.w,
              height: 50.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF6B6BE7) : Colors.transparent,
                borderRadius: BorderRadius.circular(20), // Pill/Squircle shape
              ),
              child: Text(
                date.day.toString(),
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : Theme.of(context).textTheme.displayLarge?.color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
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
    return timestamp;
  }
}

DateTime? _parseToDateTime(String timeStr) {
  try {
    if (timeStr.contains('T')) {
      return DateTime.parse(timeStr);
    }
    final parts = timeStr.split(':');
    if (parts.length >= 2) {
      final now = DateTime.now();
      return DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(parts[0]),
        int.parse(parts[1]),
      );
    }
    return null;
  } catch (e) {
    return null;
  }
}

class _TimelineRow extends StatelessWidget {
  final JadwalModel jadwal;
  final bool isLast;
  final int index;
  final DateFormat hourFormat;
  final DateFormat timeRangeFormat;
  final DateTime selectedDate;

  const _TimelineRow({
    required this.jadwal,
    required this.isLast,
    required this.index,
    required this.hourFormat,
    required this.timeRangeFormat,
    required this.selectedDate,
  });

  String _formatHour(String isoTimestamp) {
    final timeStr = _formatTime(isoTimestamp);
    if (timeStr.contains(':')) {
      return timeStr.split(':')[0];
    }
    return timeStr;
  }

  @override
  Widget build(BuildContext context) {
    final hour = _formatHour(jadwal.jamMulai);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Time Column
          SizedBox(
            width: 45.w,
            child: Column(
              children: [
                Text(
                  '${jadwal.pertemuanKe ?? (index + 1)}',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.displayLarge?.color,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Pert.',
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.5),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          
          // Timeline Line
          Column(
            children: [
              Container(
                width: 2.w,
                height: 20.h,
                color: const Color(0xFFE5E7EB),
              ),
              Expanded(
                child: Container(
                  width: 2.w,
                  color: isLast ? Colors.transparent : const Color(0xFFE5E7EB),
                ),
              ),
            ],
          ),
          
          SizedBox(width: 16.w),
          
          // Card
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 24.h),
              child: RepaintBoundary(
                child: _TimelineCard(
                  jadwal: jadwal, 
                  index: index,
                  timeRangeFormat: timeRangeFormat,
                  selectedDate: selectedDate,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum ScheduleStatus { ongoing, upcoming, finished }

class _TimelineCard extends StatelessWidget {
  final JadwalModel jadwal;
  final int index;
  final DateFormat timeRangeFormat;
  final DateTime selectedDate;

  const _TimelineCard({
    required this.jadwal, 
    required this.index,
    required this.timeRangeFormat,
    required this.selectedDate,
  });

  ScheduleStatus _getStatus() {
    final now = DateTime.now();
    
    // Check if selected date is today
    final isToday = DateUtils.isSameDay(now, selectedDate);
    
    if (!isToday) {
      // If selected date is in future -> Upcoming
      if (selectedDate.isAfter(now)) return ScheduleStatus.upcoming;
      // If selected date is in past -> Finished
      return ScheduleStatus.finished;
    }

    // If today, check time
    final start = _parseToDateTime(jadwal.jamMulai);
    final end = _parseToDateTime(jadwal.jamSelesai);

    if (start == null || end == null) return ScheduleStatus.finished;
    
    final startTime = DateTime(now.year, now.month, now.day, start.hour, start.minute);
    final endTime = DateTime(now.year, now.month, now.day, end.hour, end.minute);
    
    if (now.isAfter(startTime) && now.isBefore(endTime)) {
      return ScheduleStatus.ongoing;
    } else if (now.isBefore(startTime)) {
      return ScheduleStatus.upcoming;
    } else {
      return ScheduleStatus.finished;
    }
  }

  String _formatTimeRange(String startStr, String endStr) {
    return '${_formatTime(startStr)} - ${_formatTime(endStr)}';
  }

  Color _getStripColor(int index) {
    const colors = [
      Color(0xFFFF7D54), // Orange
      Color(0xFF6B6BE7), // Purple
      Color(0xFFFACC15), // Yellow
      Color(0xFF34D399), // Green
      Color(0xFFF472B6), // Pink
    ];
    return colors[index % colors.length];
  }

  void _showDetailDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.fromLTRB(
          24.w, 
          24.w, 
          24.w, 
          24.w + 80.h + MediaQuery.of(context).viewInsets.bottom // Added padding for nav bar
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'Detail Jadwal',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.displayLarge?.color,
              ),
            ),
            SizedBox(height: 24.h),
            _buildDetailItem(context, 'Mata Kuliah', jadwal.mataKuliah),
            _buildDetailItem(context, 'Kode MK', jadwal.kodeMk),
            _buildDetailItem(context, 'SKS', '${jadwal.sks} SKS'),
            _buildDetailItem(context, 'Kelas', jadwal.namaKelas),
            _buildDetailItem(context, 'Waktu', _formatTimeRange(jadwal.jamMulai, jadwal.jamSelesai)),
            _buildDetailItem(context, 'Ruangan', jadwal.ruangan),
            _buildDetailItem(context, 'Dosen', jadwal.dosen),
            if (jadwal.pertemuanKe != null)
              _buildDetailItem(context, 'Pertemuan', 'Ke-${jadwal.pertemuanKe}'),
            SizedBox(height: 24.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B6BE7),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Tutup'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(BuildContext context, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100.w,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).textTheme.displayLarge?.color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final status = _getStatus();
    final stripColor = _getStripColor(index);

    return GestureDetector(
      onTap: () => _showDetailDialog(context),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: IntrinsicHeight(
            child: Row(
              children: [
                // Colored Strip
                Container(
                  width: 6.w,
                  color: stripColor,
                ),
                
                // Content
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header: Title + Status/Join
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    jadwal.mataKuliah,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context).textTheme.displayLarge?.color,
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  // Status Badge
                                  if (status == ScheduleStatus.ongoing)
                                    _buildStatusBadge('Sedang Berlangsung', const Color(0xFFD1FAE5), const Color(0xFF10B981))
                                  else if (status == ScheduleStatus.upcoming)
                                    _buildStatusBadge('Akan Datang', const Color(0xFFDBEAFE), const Color(0xFF3B82F6))
                                  else
                                    _buildStatusBadge('Selesai', const Color(0xFFF3F4F6), const Color(0xFF9CA3AF)),
                                ],
                              ),
                            ),
                            if (status == ScheduleStatus.ongoing)
                              ElevatedButton(
                                onPressed: () {
                                   if (jadwal.krsId != 0) {
                                      context.push('/student/absensi/detail/${jadwal.krsId}', extra: jadwal);
                                   }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFFF7D54), // Orange
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 0),
                                  minimumSize: Size(0, 36.h),
                                ),
                                child: const Text('Join'),
                              ),
                          ],
                        ),
                        
                        SizedBox(height: 16.h),
                        
                        // Time Range & Meeting Number
                        Row(
                          children: [
                            Text(
                              _formatTimeRange(jadwal.jamMulai, jadwal.jamSelesai),
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
                              ),
                            ),
                            if (jadwal.pertemuanKe != null) ...[
                              SizedBox(width: 8.w),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                                decoration: BoxDecoration(
                                  color: stripColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'Pertemuan ${jadwal.pertemuanKe}',
                                  style: TextStyle(
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.bold,
                                    color: stripColor,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        
                        SizedBox(height: 12.h),
                        
                        // Footer: Location & Members (Dosen)
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 16.sp,
                              color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              jadwal.ruangan,
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: Theme.of(context).textTheme.bodyMedium?.color,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Spacer(),
                            Expanded(
                              child: Text(
                                'Dosen: ${jadwal.dosen.split(',')[0]}', // Shorten name
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: Theme.of(context).textTheme.bodyMedium?.color,
                                ),
                                textAlign: TextAlign.end,
                                overflow: TextOverflow.ellipsis,
                              ),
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
      ),
    );
  }

  Widget _buildStatusBadge(String text, Color bgColor, Color textColor) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 4.h,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }
}

class _ScheduleSkeleton extends StatelessWidget {
  const _ScheduleSkeleton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 58.w), // Offset for timeline
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          height: 120.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
