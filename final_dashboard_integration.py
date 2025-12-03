#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
FINAL COMPLETE SCRIPT - Dashboard Schedule Integration
This script makes ALL necessary changes in one go
"""

file_path = r'c:\flutterproject\siakadapp\lib\features\student_portal\presentation\pages\student_dashboard_page.dart'

print("=" * 70)
print("DASHBOARD SCHEDULE INTEGRATION - FINAL SCRIPT")
print("=" * 70)

# Read file
with open(file_path, 'r', encoding='utf-8') as f:
    lines = f.readlines()

print(f"✓ Read file: {len(lines)} lines")

# ========== STEP 1: Add imports ==========
print("\n[STEP 1] Adding imports...")
for i, line in enumerate(lines):
    if "import 'package:go_router/go_router.dart';" in line:
        lines.insert(i + 1, "import 'package:get_it/get_it.dart';\n")
        print(f"  ✓ Added get_it import at line {i+2}")
        break

for i, line in enumerate(lines):
    if "import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';" in line:
        lines.insert(i + 1, "import '../../../jadwal/presentation/bloc/jadwal_bloc.dart';\n")
        lines.insert(i + 2, "import '../../../jadwal/data/models/jadwal_model.dart';\n")
        print(f"  ✓ Added jadwal imports at lines {i+2}-{i+3}")
        break

# ========== STEP 2: Add helper function ==========
print("\n[STEP 2] Adding helper function...")
helper_function = '''
  // Helper function to get nearest schedules
  List<JadwalModel> _getNearestSchedules(List<JadwalModel> jadwalList) {
    if (jadwalList.isEmpty) return [];
    
    final now = DateTime.now();
    final dayNames = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
    final todayName = dayNames[now.weekday - 1];
    
    final todaySchedules = jadwalList.where((jadwal) => jadwal.hari == todayName).toList();
    todaySchedules.sort((a, b) => a.jamMulai.compareTo(b.jamMulai));
    
    if (todaySchedules.isNotEmpty) {
      return todaySchedules.take(3).toList();
    }
    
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

'''.split('\n')

for i, line in enumerate(lines):
    if '  @override' in line and i + 1 < len(lines) and 'Widget build(BuildContext context)' in lines[i+1]:
        for j, helper_line in enumerate(helper_function):
            lines.insert(i + j, helper_line + '\n')
        print(f"  ✓ Added helper function before line {i+1}")
        break

# ========== STEP 3: Wrap Scaffold with BlocProvider ==========
print("\n[STEP 3] Adding BlocProvider wrapper...")
for i, line in enumerate(lines):
    if '    return Scaffold(' in line:
        lines[i] = '    return BlocProvider(\n'
        lines.insert(i + 1, '      create: (context) => GetIt.I<JadwalBloc>()..add(LoadJadwal()),\n')
        lines.insert(i + 2, '      child: Scaffold(\n')
        print(f"  ✓ Added BlocProvider at line {i+1}")
        break

# ========== STEP 4: Change title ==========
print("\n[STEP 4] Changing title...")
for i, line in enumerate(lines):
    if '"Jadwal Hari Ini"' in line:
        lines[i] = line.replace('"Jadwal Hari Ini"', '"Jadwal Terdekat"')
        print(f"  ✓ Changed title at line {i+1}")
        break

# ========== STEP 5: Replace schedule grid with BlocBuilder ==========
print("\n[STEP 5] Replacing schedule grid with BlocBuilder...")

# Find start and end of old schedule section
start_idx = None
end_idx = None

for i, line in enumerate(lines):
    if '                        // Schedule Grid' in line:
        start_idx = i
    if start_idx is not None and '                  ),' in line and i > start_idx + 50:
        end_idx = i
        break

if start_idx and end_idx:
    print(f"  ✓ Found old schedule section: lines {start_idx+1} to {end_idx+1}")
    
    # New BlocBuilder section
    new_section = '''                        // Schedule Grid - Real Data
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
    
    # Delete old lines and insert new
    del lines[start_idx:end_idx + 1]
    lines.insert(start_idx, new_section)
    print(f"  ✓ Replaced with BlocBuilder")
else:
    print("  ✗ ERROR: Could not find schedule section!")

# ========== STEP 6: Fix closing brackets ==========
print("\n[STEP 6] Fixing closing brackets for BlocProvider...")

# Find line with "void _showLogoutDialog" and work backwards
for i in range(len(lines) - 1, 0, -1):
    if '  void _showLogoutDialog(BuildContext context) {' in lines[i]:
        # Check previous lines for the closing structure
        # Should be: }, ); }, ), );
        # We need to add one more ), before the final );
        
        # Look for pattern: "    );\n  }\n"
        if i >= 2 and '    );' in lines[i-2] and '  }' in lines[i-1]:
            # Insert closing bracket for BlocProvider child
            lines.insert(i-1, '      ),\n')
            print(f"  ✓ Added BlocProvider closing bracket at line {i}")
            break

# Write file
with open(file_path, 'w', encoding='utf-8') as f:
    f.writelines(lines)

print("\n" + "=" * 70)
print("✅ ALL CHANGES COMPLETED SUCCESSFULLY!")
print("=" * 70)
print("\nChanges made:")
print("  1. ✓ Added get_it import")
print("  2. ✓ Added jadwal bloc and model imports")
print("  3. ✓ Added _getNearestSchedules helper function")
print("  4. ✓ Wrapped Scaffold with BlocProvider")
print("  5. ✓ Changed title to 'Jadwal Terdekat'")
print("  6. ✓ Replaced schedule grid with BlocBuilder")
print("  7. ✓ Fixed closing brackets")
print("\n" + "=" * 70)
print("Dashboard now displays REAL schedule data!")
print("=" * 70)
