import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import '../../../nilai/presentation/bloc/nilai_bloc.dart';
import '../../../nilai/presentation/bloc/nilai_event.dart';
import '../../../nilai/presentation/bloc/nilai_state.dart';
import '../../../nilai/domain/entities/nilai.dart';

class StudentNilaiPage extends StatelessWidget {
  const StudentNilaiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<NilaiBloc>()..add(const LoadTranskrip()),
      child: const _NilaiPageContent(),
    );
  }
}

class _NilaiPageContent extends StatelessWidget {
  const _NilaiPageContent();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.school_rounded, 
                size: 18.sp,
                color: Theme.of(context).textTheme.displayLarge?.color,
              ),
              SizedBox(width: 8.w),
              Text(
                'Nilai & Transkrip',
                style: TextStyle(
                  color: Theme.of(context).textTheme.displayLarge?.color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: Theme.of(context).textTheme.displayLarge?.color,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          bottom: TabBar(
            tabs: const [
              Tab(text: 'Transkrip'),
              Tab(text: 'Per Semester'),
            ],
            labelColor: isDark ? Colors.blue.shade300 : const Color(0xFF6366F1),
            unselectedLabelColor: isDark ? Colors.grey.shade500 : Colors.grey.shade600,
            indicatorColor: isDark ? Colors.blue.shade300 : const Color(0xFF6366F1),
            indicatorWeight: 3,
          ),
          actions: [
            BlocBuilder<NilaiBloc, NilaiState>(
              builder: (context, state) {
                return IconButton(
                  icon: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.refresh, 
                      size: 18.sp,
                      color: isDark ? Colors.blue.shade300 : Colors.blue,
                    ),
                  ),
                  onPressed: state.status == NilaiStatus.loading
                      ? null
                      : () {
                          context.read<NilaiBloc>().add(const LoadTranskrip());
                        },
                );
              },
            ),
            SizedBox(width: 8.w),
          ],
        ),
        body: const TabBarView(
          children: [
            _TranskripTab(),
            _PerSemesterTab(),
          ],
        ),
      ),
    );
  }
}

// Transkrip Tab
class _TranskripTab extends StatelessWidget {
  const _TranskripTab();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<NilaiBloc, NilaiState>(
      builder: (context, state) {
        if (state.status == NilaiStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == NilaiStatus.failure) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64.sp, color: Colors.red),
                  SizedBox(height: 16.h),
                  Text(
                    'Gagal Memuat Data',
                    style: TextStyle(
                      fontSize: 16.sp, 
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    state.message ?? 'Terjadi kesalahan',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isDark ? const Color(0xFFCBD5E1) : Colors.grey, 
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  ElevatedButton.icon(
                    onPressed: () {
                      context.read<NilaiBloc>().add(const LoadTranskrip());
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Coba Lagi'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? const Color(0xFF1E40AF) : null,
                      foregroundColor: isDark ? Colors.white : null,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final transkrip = state.transkrip;
        if (transkrip == null) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(32.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.school_outlined, 
                    size: 80.sp, 
                    color: isDark ? Colors.grey.shade600 : Colors.grey,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Belum Ada Data Transkrip',
                    style: TextStyle(
                      fontSize: 16.sp, 
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Transkrip nilai akan tersedia setelah Anda menyelesaikan semester',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isDark ? const Color(0xFFCBD5E1) : Colors.grey, 
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<NilaiBloc>().add(const LoadTranskrip());
            await Future.delayed(const Duration(seconds: 1));
          },
          child: ListView(
            padding: EdgeInsets.all(16.w),
            children: [
              // IPK Card
              _buildIPKCard(context, transkrip.ipk, transkrip.totalSksLulus),
              SizedBox(height: 20.h),

              // Per Semester List
              Text(
                'Riwayat Per Semester',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : const Color(0xFF111827),
                ),
              ),
              SizedBox(height: 12.h),

              ...transkrip.semesterList.map((semester) {
                return _buildSemesterCard(context, semester);
              }).toList(),

              SizedBox(height: 100.h),
            ],
          ),
        );
      },
    );
  }

  Widget _buildIPKCard(BuildContext context, double ipk, int totalSks) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
              : [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.black : const Color(0xFF6366F1)).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.school, color: Colors.white, size: 28.sp),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Indeks Prestasi Kumulatif',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 12.sp,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      ipk.toStringAsFixed(2),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      totalSks.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'SKS Lulus',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 40.h,
                  width: 1,
                  color: Colors.white.withOpacity(0.3),
                ),
                Column(
                  children: [
                    Text(
                      _getPredikat(ipk),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Predikat',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 10.sp,
                      ),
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

  Widget _buildSemesterCard(BuildContext context, SemesterData semester) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.transparent,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: (isDark ? Colors.blue.shade400 : const Color(0xFF6366F1)).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  semester.tahunAkademik,
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.blue.shade300 : const Color(0xFF6366F1),
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'IP: ${semester.ipSemester.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: _getGradeColor(semester.ipSemester),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            '${semester.sks} SKS',
            style: TextStyle(
              fontSize: 12.sp,
              color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  String _getPredikat(double ipk) {
    if (ipk >= 3.50) return 'Cum Laude';
    if (ipk >= 3.00) return 'Sangat Memuaskan';
    if (ipk >= 2.75) return 'Memuaskan';
    return 'Cukup';
  }

  Color _getGradeColor(double ip) {
    if (ip >= 3.50) return const Color(0xFF10B981);
    if (ip >= 3.00) return const Color(0xFF3B82F6);
    if (ip >= 2.50) return const Color(0xFFF59E0B);
    return const Color(0xFFEF4444);
  }
}

// Per Semester Tab
class _PerSemesterTab extends StatelessWidget {
  const _PerSemesterTab();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<NilaiBloc, NilaiState>(
      builder: (context, state) {
        final transkrip = state.transkrip;
        if (transkrip == null || transkrip.semesterList.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(32.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.list_alt, 
                    size: 80.sp, 
                    color: isDark ? Colors.grey.shade600 : Colors.grey,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Pilih Semester',
                    style: TextStyle(
                      fontSize: 16.sp, 
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Belum ada data nilai tersedia',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isDark ? const Color(0xFFCBD5E1) : Colors.grey, 
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: transkrip.semesterList.length,
          itemBuilder: (context, index) {
            final semester = transkrip.semesterList[index];
            return _buildDetailedSemesterCard(context, semester);
          },
        );
      },
    );
  }

  Widget _buildDetailedSemesterCard(BuildContext context, SemesterData semester) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.transparent,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)]
                    : [_getGradeColor(semester.ipSemester), _getGradeColor(semester.ipSemester).withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        semester.tahunAkademik,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '${semester.sks} SKS',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'IP',
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      Text(
                        semester.ipSemester.toStringAsFixed(2),
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Nilai List
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: semester.nilaiList.map((nilai) {
                return _buildNilaiRow(context, nilai);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNilaiRow(BuildContext context, Nilai nilai) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nilai.namaMk,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : const Color(0xFF111827),
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Text(
                      nilai.kodeMk,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      '${nilai.sks} SKS',
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: _getNilaiHurufColor(nilai.nilaiHuruf ?? '-'),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              nilai.nilaiHuruf ?? '-',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getGradeColor(double ip) {
    if (ip >= 3.50) return const Color(0xFF10B981);
    if (ip >= 3.00) return const Color(0xFF3B82F6);
    if (ip >= 2.50) return const Color(0xFFF59E0B);
    return const Color(0xFFEF4444);
  }

  Color _getNilaiHurufColor(String huruf) {
    switch (huruf) {
      case 'A':
        return const Color(0xFF10B981);
      case 'AB':
      case 'B':
        return const Color(0xFF3B82F6);
      case 'BC':
      case 'C':
        return const Color(0xFFF59E0B);
      case 'D':
      case 'E':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF6B7280);
    }
  }
}
