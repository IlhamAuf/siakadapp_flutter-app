#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Replace schedule grid section with BlocBuilder
"""

file_path = r'c:\flutterproject\siakadapp\lib\features\student_portal\presentation\pages\student_dashboard_page.dart'

# Read all lines
with open(file_path, 'r', encoding='utf-8') as f:
    lines = f.readlines()

# New BlocBuilder section
new_schedule_section = '''                        // Schedule Grid - Real Data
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
                                                Text(remainingCount > 0 ? '+$remainingCount jadwal' : 'Semua jadwal', style: TextStyle(fontSize: 11.sp, color: Colors.white.withOpacity(0.7))),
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
                                                Text(remainingCount > 0 ? '+$remainingCount jadwal' : 'Semua jadwal', style: TextStyle(fontSize: 11.sp, color: Colors.white.withOpacity(0.7))),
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
'''

# Find and replace lines 313-401 (0-indexed: 312-400)
# Line 313 is "                        // Schedule Grid"
# Line 401 is "                  ),"

start_line = None
end_line = None

for i, line in enumerate(lines):
    if '                        // Schedule Grid' in line:
        start_line = i
    if start_line is not None and '                  ),' in line and i > start_line + 50:
        end_line = i
        break

if start_line is not None and end_line is not None:
    # Remove old lines and insert new section
    del lines[start_line:end_line + 1]
    lines.insert(start_line, new_schedule_section)
    
    print("=" * 60)
    print("SCHEDULE GRID REPLACED SUCCESSFULLY!")
    print("=" * 60)
    print(f"✅ Replaced lines {start_line + 1} to {end_line + 1}")
    print(f"✅ Old section: {end_line - start_line + 1} lines")
    print(f"✅ New section: BlocBuilder with real data")
    print("=" * 60)
    
    # Write back
    with open(file_path, 'w', encoding='utf-8') as f:
        f.writelines(lines)
else:
    print("ERROR: Could not find schedule grid section!")
    print(f"Start line: {start_line}")
    print(f"End line: {end_line}")
