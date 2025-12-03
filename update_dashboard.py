import re

# Read the original file
with open(r'c:\flutterproject\siakadapp\lib\features\student_portal\presentation\pages\student_dashboard_page.dart', 'r', encoding='utf-8') as f:
    content = f.read()

# 1. Add imports after line with go_router
content = content.replace(
    "import 'package:go_router/go_router.dart';",
    "import 'package:go_router/go_router.dart';\nimport 'package:get_it/get_it.dart';"
)

content = content.replace(
    "import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';",
    "import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';\nimport '../../../jadwal/presentation/bloc/jadwal_bloc.dart';\nimport '../../../jadwal/data/models/jadwal_model.dart';"
)

# 2. Add helper function before build method
helper_function = '''
  // Helper function to get nearest schedules
  List<JadwalModel> _getNearestSchedules(List<JadwalModel> jadwalList) {
    if (jadwalList.isEmpty) return [];
    
    final now = DateTime.now();
    final dayNames = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
    final todayName = dayNames[now.weekday - 1];
    
    // Filter schedules for today and sort by time
    final todaySchedules = jadwalList.where((jadwal) => jadwal.hari == todayName).toList();
    todaySchedules.sort((a, b) => a.jamMulai.compareTo(b.jamMulai));
    
    // If there are schedules today, return up to 3
    if (todaySchedules.isNotEmpty) {
      return todaySchedules.take(3).toList();
    }
    
    // Otherwise, get schedules from upcoming days
    final upcomingSchedules = <JadwalModel>[];
    for (int i = 1; i <= 7; i++) {
      final nextDay = dayNames[(now.weekday - 1 + i) % 7];
      final nextDaySchedules = jadwalList.where((jadwal) => jadwal.hari == nextDay).toList();
      if (nextDaySchedules.isNotEmpty) {
        nextDaySchedules.sort((a, b) => a.jamMulai.compareTo(b.jamMulai));
        upcomingSchedules.addAll(nextDaySchedules);
        if (upcomingSchedules.length >= 3) break;
      }
    }
    
    return upcomingSchedules.take(3).toList();
  }
'''

content = content.replace(
    "  @override\n  Widget build(BuildContext context) {",
   helper_function + "\n  @override\n  Widget build(BuildContext context) {"
)

# 3. Wrap Scaffold with BlocProvider
content = content.replace(
    "  Widget build(BuildContext context) {\n    return Scaffold(",
    "  Widget build(BuildContext context) {\n    return BlocProvider(\n      create: (context) => GetIt.I<JadwalBloc>()..add(LoadJadwal()),\n      child: Scaffold("
)

#4. Change title text
content = content.replace(
    '"Jadwal Hari Ini"',
    '"Jadwal Terdekat"'
)

# 5. Add closing bracket for BlocProvider before final closing
# Find pattern and add extra closing bracket
content = content.replace(
    "      },\n    ),\n    );\n  }\n\n  void _showLogoutDialog(BuildContext context) {",
    "      },\n    ),\n      ),\n    );\n  }\n\n  void _showLogoutDialog(BuildContext context) {"
)

# 6. Replace schedule grid section - this is the complex part
# Find the entire schedule grid section and replace it
old_schedule_section_pattern = r"// Schedule Grid\s+Row\(\s+children: \[\s+Expanded\(\s+child: ScheduleCard\(\s+title: 'Kuliah',\s+subtitle: 'Pemrograman Web'.*?// Quick Actions Section"

new_schedule_section = '''// Schedule Grid - Real Data
                        BlocBuilder<JadwalBloc, JadwalState>(
                          builder: (context, jadwalState) {
                            if (jadwalState.status == JadwalStatus.loading) {
                              return Center(
                                child: Padding(
                                  padding: EdgeInsets.all(32.w),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }

                            final nearestSchedules = _getNearestSchedules(jadwalState.jadwalList);
                            final totalSchedules = jadwalState.jadwalList.length;
                            final remainingCount = totalSchedules - nearestSchedules.length;

                            if (nearestSchedules.isEmpty) {
                              return Container(
                                padding: EdgeInsets.all(32.w),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  children: [
                                    Icon(Icons.calendar_today_outlined, size: 48.sp, color: Colors.grey),
                                    SizedBox(height: 12.h),
                                    Text('Belum ada jadwal', style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade600)),
                                  ],
                                ),
                              );
                            }

                            return Column(
                              children: [
                                // First row
                                if (nearestSchedules.isNotEmpty)
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ScheduleCard(
                                          title: 'Kuliah',
                                          subtitle: nearestSchedules[0].mataKuliah,
                                          time: '${nearestSchedules[0].jamMulai} - ${nearestSchedules[0].jamSelesai}',
                                          backgroundColor: const Color(0xFFFFF4E6),
                                          icon: Icons.school,
                                          onTap: () => context.go('/student/jadwal'),
                                        ),
                                      ),
                                      if (nearestSchedules.length >= 2) ...[
                                        SizedBox(width: 12.w),
                                        Expanded(
                                          child: ScheduleCard(
                                            title: 'Kuliah',
                                            subtitle: nearestSchedules[1].mataKuliah,
                                            time: '${nearestSchedules[1].jamMulai} - ${nearestSchedules[1].jamSelesai}',
                                            backgroundColor: const Color(0xFFFFF4E6),
                                            icon: Icons.school,
                                            onTap: () => context.go('/student/jadwal'),
                                          ),
                                        ),
                                      ] else ...[
                                        SizedBox(width: 12.w),
                                        Expanded(child: SizedBox()),
                                      ],
                                    ],
                                  ),
                                
                                // Second row
                                if (nearestSchedules.length >= 2) SizedBox(height: 12.h),
                                if (nearestSchedules.length >= 3)
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ScheduleCard(
                                          title: 'Kuliah',
                                          subtitle: nearestSchedules[2].mataKuliah,
                                          time: '${nearestSchedules[2].jamMulai} - ${nearestSchedules[2].jamSelesai}',
                                          backgroundColor: const Color(0xFFFFF4E6),
                                          icon: Icons.school,
                                          onTap: () => context.go('/student/jadwal'),
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: InkWell(
                                          onTap: () => context.go('/student/jadwal'),
                                          borderRadius: BorderRadius.circular(16),
                                          child: Container(
                                            padding: EdgeInsets.all(16.w),
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(
                                                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text('Klik untuk', style: TextStyle(fontSize: 13.sp, color: Colors.white.withOpacity(0.9))),
                                                Text('lihat lebih', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.white)),
                                                SizedBox(height: 8.h),
                                                Text(remainingCount > 0 ? '+$remainingCount jadwal' : 'Semua jadwal', 
                                                  style: TextStyle(fontSize: 11.sp, color: Colors.white.withOpacity(0.7))),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                else if (nearestSchedules.length == 2)
                                  Row(
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: () => context.go('/student/jadwal'),
                                          borderRadius: BorderRadius.circular(16),
                                          child: Container(
                                            padding: EdgeInsets.all(16.w),
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text('Klik untuk', style: TextStyle(fontSize: 13.sp, color: Colors.white.withOpacity(0.9))),
                                                Text('lihat lebih', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.white)),
                                                SizedBox(height: 8.h),
                                                Text(remainingCount > 0 ? '+$remainingCount jadwal' : 'Semua jadwal', 
                                                  style: TextStyle(fontSize: 11.sp, color: Colors.white.withOpacity(0.7))),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(child: SizedBox()),
                                    ],
                                  ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // Quick Actions Section'''

# Use regex with DOTALL flag to match across lines
content = re.sub(old_schedule_section_pattern, new_schedule_section, content, flags=re.DOTALL)

# Write the modified content back
with open(r'c:\flutterproject\siakadapp\lib\features\student_portal\presentation\pages\student_dashboard_page.dart', 'w', encoding='utf-8') as f:
    f.write(content)

print("File updated successfully!")
