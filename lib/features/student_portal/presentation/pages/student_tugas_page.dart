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
      create: (context) => GetIt.I<TugasBloc>()..add(const LoadStudentTugas()),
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
  String _searchQuery = '';
  final Set<int> _expandedClasses = {};
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColor = const Color(0xFF6366F1);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocBuilder<TugasBloc, TugasState>(
        builder: (context, state) {
          final isLoadingTasks = state.classStatus.values.any((status) => status == TugasStatus.loading);

          if (state.status == TugasStatus.loading && state.krsList.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == TugasStatus.failure && state.krsList.isEmpty) {
            return _buildErrorState(isDark, state.message);
          }

          final krsList = state.krsList;
          
          // Flatten all tasks for the list
          List<Map<String, dynamic>> allTasksWithClass = [];
          for (var krs in krsList) {
            final tasks = state.tugasByKelas[krs.kelasId] ?? [];
            for (var task in tasks) {
              allTasksWithClass.add({
                'tugas': task,
                'krs': krs,
              });
            }
          }

          // Logic for Featured Card (Deadline Terdekat)
          Map<String, dynamic>? featuredItem;
          final uncompletedFutureTasks = allTasksWithClass.where((item) {
            final tugas = item['tugas'] as Tugas;
            final isCompleted = tugas.fileTugas != null && tugas.fileTugas!.isNotEmpty;
            final deadline = DateTime.parse(tugas.deadline);
            return !isCompleted && deadline.isAfter(DateTime.now());
          }).toList();

          if (uncompletedFutureTasks.isNotEmpty) {
            uncompletedFutureTasks.sort((a, b) {
              final deadlineA = DateTime.parse((a['tugas'] as Tugas).deadline);
              final deadlineB = DateTime.parse((b['tugas'] as Tugas).deadline);
              return deadlineA.compareTo(deadlineB);
            });
            featuredItem = uncompletedFutureTasks.first;
          }

          // Apply filters and search
          final filteredItems = allTasksWithClass.where((item) {
            final tugas = item['tugas'] as Tugas;
            final krs = item['krs'] as Krs;
            final mataKuliah = krs.mataKuliah?.namaMk ?? krs.kelas?.mataKuliah?.namaMk ?? '';
            
            final matchesSearch = tugas.judul.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                                mataKuliah.toLowerCase().contains(_searchQuery.toLowerCase());
            
            bool matchesFilter = true;
            if (_selectedFilter == 'Belum Selesai') {
              final deadline = DateTime.parse(tugas.deadline);
              matchesFilter = (tugas.fileTugas == null || tugas.fileTugas!.isEmpty) && deadline.isAfter(DateTime.now());
            } else if (_selectedFilter == 'Selesai') {
              matchesFilter = tugas.fileTugas != null && tugas.fileTugas!.isNotEmpty;
            } else if (_selectedFilter == 'Terlambat') {
              final deadline = DateTime.parse(tugas.deadline);
              matchesFilter = deadline.isBefore(DateTime.now()) && (tugas.fileTugas == null || tugas.fileTugas!.isEmpty);
            }

            return matchesSearch && matchesFilter;
          }).toList();

          // Sort by newest release (tugasId descending)
          filteredItems.sort((a, b) {
            final tugasA = a['tugas'] as Tugas;
            final tugasB = b['tugas'] as Tugas;
            return tugasB.tugasId.compareTo(tugasA.tugasId);
          });

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Modern Header & Search Bar
              SliverToBoxAdapter(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    _buildHeader(context, isDark),
                    Positioned(
                      bottom: -25.h,
                      left: 20.w,
                      right: 20.w,
                      child: _buildSearchBar(isDark),
                    ),
                  ],
                ),
              ),
              // Space for the overlapping search bar
              SliverToBoxAdapter(child: SizedBox(height: 25.h)),

              // Category Filters
              SliverToBoxAdapter(
                child: _buildFilterSelector(isDark),
              ),

              // Featured Card (Next Deadline)
              if (featuredItem != null && _selectedFilter == 'Semua' && _searchQuery.isEmpty)
                SliverToBoxAdapter(
                  child: _buildFeaturedCard(context, featuredItem, isDark),
                ),

              // Section Title
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 12.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Daftar Tugas',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.displayLarge?.color,
                        ),
                      ),
                      Text(
                        '${filteredItems.length} Tugas',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Task List
              if (filteredItems.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: isLoadingTasks 
                    ? const Center(child: CircularProgressIndicator())
                    : _buildEmptyState(isDark),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = filteredItems[index];
                        return _buildTugasCard(
                          context,
                          item['tugas'] as Tugas,
                          item['krs'] as Krs,
                          isDark,
                        );
                      },
                      childCount: filteredItems.length,
                    ),
                  ),
                ),
              
              SliverToBoxAdapter(child: SizedBox(height: 40.h)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 60.h, 20.w, 30.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark 
              ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)] 
              : [const Color(0xFF6366F1), const Color(0xFF818CF8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32.r),
          bottomRight: Radius.circular(32.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => context.pop(),
                  borderRadius: BorderRadius.circular(30.r),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 20.sp,
                    ),
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.more_horiz_rounded, color: Colors.white, size: 20.sp),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Text(
            'Tugas Kuliah',
            style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(bool isDark) {
    return Container(
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        decoration: InputDecoration(
          hintText: 'Cari tugas atau mata kuliah...',
          hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
          prefixIcon: Icon(Icons.search_rounded, color: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1), size: 22.sp),
          suffixIcon: _searchQuery.isNotEmpty 
            ? IconButton(
                icon: const Icon(Icons.clear_rounded, color: Colors.grey),
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _searchQuery = '';
                  });
                },
              )
            : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15.h),
        ),
      ),
    );
  }

  Widget _buildFilterSelector(bool isDark) {
    final filters = ['Semua', 'Belum Selesai', 'Selesai', 'Terlambat'];
    
    return Container(
      height: 45.h,
      margin: EdgeInsets.only(top: 24.h),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = _selectedFilter == filter;
          
          Color chipColor;
          if (isSelected) {
            chipColor = isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1);
          } else {
            chipColor = isDark ? const Color(0xFF2B2A2A) : Colors.white;
          }

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedFilter = filter;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: BoxDecoration(
                color: chipColor,
                borderRadius: BorderRadius.circular(15.r),
                border: Border.all(
                  color: isSelected ? Colors.transparent : (isDark ? Colors.white10 : Colors.grey.shade200),
                ),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1)).withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ] : null,
              ),
              alignment: Alignment.center,
              child: Text(
                filter,
                style: TextStyle(
                  color: isSelected ? Colors.white : (isDark ? Colors.grey.shade400 : Colors.grey.shade700),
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

  Widget _buildFeaturedCard(BuildContext context, Map<String, dynamic> item, bool isDark) {
    final tugas = item['tugas'] as Tugas;
    final krs = item['krs'] as Krs;
    final deadline = DateTime.parse(tugas.deadline);
    final diff = deadline.difference(DateTime.now());
    
    String timeRemaining;
    if (diff.inDays > 0) {
      timeRemaining = '${diff.inDays} hari lagi';
    } else if (diff.inHours > 0) {
      timeRemaining = '${diff.inHours} jam lagi';
    } else {
      timeRemaining = 'Segera berakhir';
    }

    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 0),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  'Deadline Terdekat',
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                timeRemaining,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            tugas.judul,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).textTheme.displayLarge?.color,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            krs.mataKuliah?.namaMk ?? krs.kelas?.mataKuliah?.namaMk ?? 'Mata Kuliah',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 20.h),
          Row(
            children: [
              ElevatedButton(
                onPressed: () {
                  context.push(
                    '/student/tugas/detail',
                    extra: {
                      'tugas': tugas,
                      'krs': krs,
                      'bloc': context.read<TugasBloc>(),
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                ),
                child: const Text('Kerjakan Sekarang'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTugasCard(BuildContext context, Tugas tugas, Krs krs, bool isDark) {
    final isCompleted = tugas.fileTugas != null && tugas.fileTugas!.isNotEmpty;
    final deadline = DateTime.parse(tugas.deadline);
    final isOverdue = deadline.isBefore(DateTime.now()) && !isCompleted;
    final mataKuliah = krs.mataKuliah?.namaMk ?? krs.kelas?.mataKuliah?.namaMk ?? 'Mata Kuliah';

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (isOverdue) {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
                  title: Text(
                    'Tugas Terlewat',
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  content: Text(
                    'Tugas sudah melewati waktu.',
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black87,
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => context.pop(),
                      child: const Text('Tutup'),
                    ),
                  ],
                ),
              );
              return;
            }
            context.push(
              '/student/tugas/detail',
              extra: {
                'tugas': tugas,
                'krs': krs,
                'bloc': context.read<TugasBloc>(),
              },
            );
          },
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Row(
              children: [
                // Icon Container
                Container(
                  width: 42.w,
                  height: 42.w,
                  decoration: BoxDecoration(
                    color: (isCompleted ? Colors.green : (isOverdue ? Colors.red : (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1)))).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    isCompleted ? Icons.check_circle_rounded : Icons.assignment_rounded,
                    color: isCompleted ? Colors.green : (isOverdue ? Colors.red : (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1))),
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tugas.judul,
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
                        mataKuliah,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded, 
                            size: 12.sp, 
                            color: isCompleted ? Colors.green : (isOverdue ? Colors.red : Colors.grey),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            DateFormat('dd MMM yyyy').format(deadline),
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: isCompleted ? Colors.green : (isOverdue ? Colors.red : Colors.grey),
                              fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Arrow
                Icon(Icons.arrow_forward_ios_rounded, size: 14.sp, color: Colors.grey.shade400),
              ],
            ),
          ),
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
            Container(
              padding: EdgeInsets.all(30.w),
              decoration: BoxDecoration(
                color: (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1)).withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.assignment_late_rounded,
                size: 80.sp,
                color: (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1)).withOpacity(0.5),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'Tidak Ada Tugas',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              _searchQuery.isNotEmpty 
                ? 'Tidak ditemukan tugas dengan kata kunci "$_searchQuery"'
                : 'Semua tugas kamu sudah selesai atau belum ada tugas baru.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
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
                color: Colors.grey,
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: () {
                context.read<TugasBloc>().add(const LoadStudentClasses());
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

