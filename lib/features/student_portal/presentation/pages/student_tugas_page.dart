import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:get_it/get_it.dart';
import '../../../tugas/presentation/bloc/tugas_bloc.dart';
import '../../../tugas/domain/entities/tugas.dart';
import '../../../krs/domain/entities/krs.dart';

class StudentTugasPage extends StatelessWidget {
  const StudentTugasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<TugasBloc>()..add(const LoadStudentClasses()),
      child: const _TugasPageContent(),
    );
  }
}

class _TugasPageContent extends StatefulWidget {
  const _TugasPageContent();

  @override
  State<_TugasPageContent> createState() => _TugasPageContentState();
}

class _TugasPageContentState extends State<_TugasPageContent> {
  String _selectedFilter = 'Semua';
  final Set<int> _expandedClasses = {};

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Theme.of(context).textTheme.displayLarge?.color,
            size: 20.sp,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Tugas',
          style: TextStyle(
            color: Theme.of(context).textTheme.displayLarge?.color,
            fontWeight: FontWeight.w900,
            fontSize: 24.sp,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: false,
      ),
      body: BlocBuilder<TugasBloc, TugasState>(
        builder: (context, state) {
          if (state.status == TugasStatus.loading && state.krsList.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == TugasStatus.failure && state.krsList.isEmpty) {
            return _buildErrorState(isDark, state.message);
          }

          final krsList = state.krsList;
          if (krsList.isEmpty) {
            return _buildEmptyState(isDark);
          }

          return Column(
            children: [
              // Filter selector
              _buildFilterSelector(isDark),

              // Class list with lazy loading tasks
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<TugasBloc>().add(const LoadStudentClasses());
                  },
                  child: ListView.builder(
                    padding: EdgeInsets.all(16.w),
                    itemCount: krsList.length,
                    itemBuilder: (context, index) {
                      final krs = krsList[index];
                      final kelasId = krs.kelasId;
                      final isExpanded = _expandedClasses.contains(kelasId);
                      final classTasks = state.tugasByKelas[kelasId] ?? [];
                      final classStatus = state.classStatus[kelasId] ?? TugasStatus.initial;

                      return _buildClassSection(
                        context,
                        krs,
                        isExpanded,
                        classTasks,
                        classStatus,
                        isDark,
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildClassSection(
    BuildContext context,
    Krs krs,
    bool isExpanded,
    List<Tugas> tasks,
    TugasStatus status,
    bool isDark,
  ) {
    final mataKuliah = krs.mataKuliah?.namaMk ?? 'Mata Kuliah';
    final filteredTasks = _getFilteredTugas(tasks);

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(
              mataKuliah,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
                color: Theme.of(context).textTheme.displayLarge?.color,
              ),
            ),
            subtitle: Text(
              krs.kelas?.namaKelas ?? '',
              style: TextStyle(
                fontSize: 12.sp,
                color: isDark ? Colors.white70 : Colors.grey.shade600,
              ),
            ),
            trailing: Icon(
              isExpanded ? Icons.expand_less : Icons.expand_more,
              color: const Color(0xFF6366F1),
            ),
            onTap: () {
              setState(() {
                if (isExpanded) {
                  _expandedClasses.remove(krs.kelasId);
                } else {
                  _expandedClasses.add(krs.kelasId);
                  if (status == TugasStatus.initial) {
                    context.read<TugasBloc>().add(LoadTugasForClass(krs.kelasId));
                  }
                }
              });
            },
          ),
          if (isExpanded) ...[
            if (status == TugasStatus.loading)
              Padding(
                padding: EdgeInsets.all(16.w),
                child: const Center(child: CircularProgressIndicator()),
              )
            else if (status == TugasStatus.failure)
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Text(
                  'Gagal memuat tugas',
                  style: TextStyle(color: Colors.red, fontSize: 12.sp),
                ),
              )
            else if (filteredTasks.isEmpty)
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Text(
                  'Tidak ada tugas',
                  style: TextStyle(
                    color: isDark ? Colors.white70 : Colors.grey.shade600,
                    fontSize: 12.sp,
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: filteredTasks.length,
                itemBuilder: (context, index) {
                  return _buildTugasCard(
                    context,
                    filteredTasks[index],
                    isDark,
                  );
                },
              ),
          ],
        ],
      ),
    );
  }

  List<Tugas> _getFilteredTugas(List<Tugas> allTugas) {
    if (_selectedFilter == 'Semua') return allTugas;
    if (_selectedFilter == 'Belum Selesai') {
      return allTugas.where((t) => t.fileTugas == null || t.fileTugas!.isEmpty).toList();
    }
    return allTugas.where((t) => t.fileTugas != null && t.fileTugas!.isNotEmpty).toList();
  }

  Widget _buildFilterSelector(bool isDark) {
    final filters = ['Semua', 'Belum Selesai', 'Selesai'];
    
    return Container(
      height: 50.h,
      margin: EdgeInsets.symmetric(vertical: 8.h),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = _selectedFilter == filter;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedFilter = filter;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: isSelected
                    ? (isDark ? Colors.white : Colors.black)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Text(
                filter,
                style: TextStyle(
                  color: isSelected
                      ? (isDark ? Colors.black : Colors.white)
                      : (isDark ? Colors.grey.shade500 : Colors.grey.shade600),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 12.sp,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTugasCard(BuildContext context, Tugas tugas, bool isDark) {
    final isCompleted = tugas.fileTugas != null && tugas.fileTugas!.isNotEmpty;
    final deadline = DateTime.parse(tugas.deadline);
    final isOverdue = deadline.isBefore(DateTime.now()) && !isCompleted;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isOverdue
              ? Colors.red.withOpacity(0.5)
              : (isDark ? Colors.white.withOpacity(0.1) : const Color(0xFFE5E7EB)),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status and type
          Row(
            children: [
              _buildStatusChip(isCompleted, isOverdue, isDark),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF6366F1).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  tugas.jenis,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: const Color(0xFF6366F1),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height:12.h),

          // Title
          Text(
            tugas.judul,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).textTheme.displayLarge?.color,
            ),
          ),
          SizedBox(height: 8.h),

          // Description
          Text(
            tugas.deskripsi,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13.sp,
              color: isDark ? const Color(0xFFCBD5E1) : Colors.grey.shade600,
            ),
          ),
          SizedBox(height: 12.h),

          // Deadline
          Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                size: 16.sp,
                color: isOverdue ? Colors.red : const Color(0xFF6366F1),
              ),
              SizedBox(width: 6.w),
              Text(
                'Deadline: ${DateFormat('dd MMM yyyy, HH:mm').format(deadline)}',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isOverdue ? Colors.red : (isDark ? Colors.white70 : Colors.grey.shade700),
                  fontWeight: isOverdue ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),

          if (tugas.nilai != null) ...[
            SizedBox(height: 12.h),
            Row(
              children: [
                Icon(
                  Icons.grade_rounded,
                  size: 16.sp,
                  color: Colors.amber,
                ),
                SizedBox(width: 6.w),
                Text(
                  'Nilai: ${tugas.nilai}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.amber,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatusChip(bool isCompleted, bool isOverdue, bool isDark) {
    String status;
    Color bgColor;
    Color textColor;

    if (isCompleted) {
      status = 'Selesai';
      bgColor = Colors.green.withOpacity(0.1);
      textColor = Colors.green;
    } else if (isOverdue) {
      status = 'Terlambat';
      bgColor = Colors.red.withOpacity(0.1);
      textColor = Colors.red;
    } else {
      status = 'Belum Selesai';
      bgColor = Colors.orange.withOpacity(0.1);
      textColor = Colors.orange;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10.sp,
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 80.sp,
              color: isDark ? Colors.grey.shade600 : Colors.grey,
            ),
            SizedBox(height: 16.h),
            Text(
              'Belum Ada Tugas',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              _selectedFilter == 'Semua'
                  ? 'Belum ada tugas yang tersedia'
                  : 'Belum ada tugas dengan status ${_selectedFilter.toLowerCase()}',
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

  Widget _buildErrorState(bool isDark, String? message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64.sp, color: Colors.red),
            SizedBox(height: 16.h),
            Text(
              'Gagal Memuat Tugas',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              message ?? 'Terjadi kesalahan',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark ? const Color(0xFFCBD5E1) : Colors.grey,
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: () {
                context.read<TugasBloc>().add(const LoadStudentTugas());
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
}
