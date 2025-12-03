#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Safe line-by-line editor for student_dashboard_page.dart
"""

file_path = r'c:\flutterproject\siakadapp\lib\features\student_portal\presentation\pages\student_dashboard_page.dart'

# Read all lines
with open(file_path, 'r', encoding='utf-8') as f:
    lines = f.readlines()

# Track what we've done
changes_made = []

# 1. Add imports after line 4 (after go_router import)
for i, line in enumerate(lines):
    if "import 'package:go_router/go_router.dart';" in line:
        # Insert get_it import after this line
        lines.insert(i + 1, "import 'package:get_it/get_it.dart';\n")
        changes_made.append(f"✅ Added get_it import at line {i+2}")
        break

# 2. Add jadwal imports after mahasiswa_bloc import
for i, line in enumerate(lines):
    if "import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';" in line:
        lines.insert(i + 1, "import '../../../jadwal/presentation/bloc/jadwal_bloc.dart';\n")
        lines.insert(i + 2, "import '../../../jadwal/data/models/jadwal_model.dart';\n")
        changes_made.append(f"✅ Added jadwal imports at lines {i+2}-{i+3}")
        break

# 3. Add helper function before @override Widget build
helper_lines = '''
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
        # Insert helper function before @override
        for j, helper_line in enumerate(helper_lines):
            lines.insert(i + j, helper_line + '\n')
        changes_made.append(f"✅ Added helper function before line {i+1}")
        break

# 4. Wrap Scaffold with BlocProvider
for i, line in enumerate(lines):
    if '    return Scaffold(' in line:
        lines[i] = '    return BlocProvider(\n'
        lines.insert(i + 1, '      create: (context) => GetIt.I<JadwalBloc>()..add(LoadJadwal()),\n')
        lines.insert(i + 2, '      child: Scaffold(\n')
        changes_made.append(f"✅ Added BlocProvider wrapper at line {i+1}")
        break

# 5. Change "Jadwal Hari Ini" to "Jadwal Terdekat"
for i, line in enumerate(lines):
    if '"Jadwal Hari Ini"' in line:
        lines[i] = line.replace('"Jadwal Hari Ini"', '"Jadwal Terdekat"')
        changes_made.append(f"✅ Changed title at line {i+1}")
        break

# 6. Add closing bracket for BlocProvider before final }
# Find the line with "    );" near end of build method (before void _showLogoutDialog)
for i in range(len(lines) - 1, 0, -1):
    if '  void _showLogoutDialog(BuildContext context) {' in lines[i]:
        # Go back to find the closing brackets
        for j in range(i - 1, 0, -1):
            if '    );' in lines[j] and '  }' in lines[j + 1]:
                # Insert closing bracket for BlocProvider child
                lines.insert(j + 1, '      ),\n')
                changes_made.append(f"✅ Added BlocProvider closing bracket at line {j+2}")
                break
        break

# Write back
with open(file_path, 'w', encoding='utf-8') as f:
    f.writelines(lines)

print("=" * 60)
print("FILE UPDATED SUCCESSFULLY!")
print("=" * 60)
for change in changes_made:
    print(change)
print("=" * 60)
print(f"Total changes: {len(changes_made)}")
print("=" * 60)
