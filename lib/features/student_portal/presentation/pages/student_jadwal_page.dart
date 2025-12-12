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
  static final DateFormat _monthYearFormat = DateFormat('MMMM yyyy', 'id_ID');
  static final DateFormat _dayNameFormat = DateFormat('E', 'id_ID');
  static final DateFormat _hourFormat = DateFormat('HH');
  static final DateFormat _timeRangeFormat = DateFormat('hh:mm a');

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
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Colors.white,
          title: Text(
            'Jadwal Kuliah',
            style: TextStyle(
              color: const Color(0xFF1F2937),
              fontWeight: FontWeight.bold,
              fontSize: 20.sp,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.calendar_month_rounded, size: 24.sp, color: const Color(0xFF6B6BE7)),
              onPressed: () => _selectDate(context),
              tooltip: 'Pilih Tanggal',
            ),
            IconButton(
              icon: Icon(Icons.today_rounded, size: 24.sp, color: const Color(0xFF6B6BE7)),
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
              color: Colors.white,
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
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1F2937),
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
                fontSize: 13.sp,
                color: const Color(0xFF9CA3AF),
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
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : const Color(0xFF1F2937),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final JadwalModel jadwal;
  final bool isLast;
  final int index;
  final DateFormat hourFormat;
  final DateFormat timeRangeFormat;

  const _TimelineRow({
    required this.jadwal,
    required this.isLast,
    required this.index,
    required this.hourFormat,
    required this.timeRangeFormat,
  });

  String _formatHour(String isoTimestamp) {
    try {
      final dateTime = DateTime.parse(isoTimestamp);
      return hourFormat.format(dateTime);
    } catch (e) {
      return '--';
    }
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
            width: 40.w,
            child: Padding(
              padding: EdgeInsets.only(top: 0.h),
              child: Text(
                hour,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF9CA3AF),
                ),
                textAlign: TextAlign.center,
              ),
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
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineCard extends StatelessWidget {
  final JadwalModel jadwal;
  final int index;
  final DateFormat timeRangeFormat;

  const _TimelineCard({
    required this.jadwal, 
    required this.index,
    required this.timeRangeFormat,
  });

  bool _isOngoing() {
    final now = TimeOfDay.now();
    try {
      final start = _parseTime(jadwal.jamMulai);
      final end = _parseTime(jadwal.jamSelesai);
      
      final nowMinutes = now.hour * 60 + now.minute;
      final startMinutes = start.hour * 60 + start.minute;
      final endMinutes = end.hour * 60 + end.minute;
      
      return nowMinutes >= startMinutes && nowMinutes <= endMinutes;
    } catch (e) {
      return false;
    }
  }

  TimeOfDay _parseTime(String isoTimestamp) {
     final dateTime = DateTime.parse(isoTimestamp);
     return TimeOfDay.fromDateTime(dateTime);
  }

  String _formatTimeRange(String startIso, String endIso) {
    try {
      final start = DateTime.parse(startIso);
      final end = DateTime.parse(endIso);
      final startStr = timeRangeFormat.format(start);
      final endStr = timeRangeFormat.format(end);
      return '$startStr - $endStr';
    } catch (e) {
      return '-';
    }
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

  @override
  Widget build(BuildContext context) {
    final isOngoing = _isOngoing();
    final stripColor = _getStripColor(index);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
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
                      // Header: Title + Join Button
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
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF1F2937),
                                  ),
                                ),
                                if (isOngoing)
                                  Container(
                                    margin: EdgeInsets.only(top: 6.h),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 4.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFD1FAE5), // Light Green
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      'On Going',
                                      style: TextStyle(
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF10B981), // Green
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (isOngoing)
                            ElevatedButton(
                              onPressed: () {
                                 // Action for Join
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
                      
                      // Time Range
                      Text(
                        _formatTimeRange(jadwal.jamMulai, jadwal.jamSelesai),
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                      
                      SizedBox(height: 12.h),
                      
                      // Footer: Location & Members (Dosen)
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 18.sp,
                            color: const Color(0xFF9CA3AF),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            jadwal.ruangan,
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xFF6B7280),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Dosen: ${jadwal.dosen.split(',')[0]}', // Shorten name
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
              ),
            ],
          ),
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
