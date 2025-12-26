import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../berita/presentation/bloc/berita_bloc.dart';
import '../../../berita/domain/entities/berita.dart';
import '../../../notifikasi/presentation/bloc/notifikasi_bloc.dart';

class StudentBeritaPage extends StatelessWidget {
  const StudentBeritaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<BeritaBloc>()..add(const LoadBeritaList()),
      child: const RepaintBoundary(
        child: _BeritaPageContent(),
      ),
    );
  }
}

class _BeritaPageContent extends StatefulWidget {
  const _BeritaPageContent();

  @override
  State<_BeritaPageContent> createState() => _BeritaPageContentState();
}

class _BeritaPageContentState extends State<_BeritaPageContent> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();
  Timer? _debounce;
  String _selectedCategory = 'Semua';

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    
    // Mark news notifications as read when this page is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotifikasiBloc>().add(MarkNewsAsRead());
      context.read<NotifikasiBloc>().add(ClearLastNewNotification());
      context.read<BeritaBloc>().add(LoadBookmarks());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<BeritaBloc>().add(LoadMoreBerita(query: _searchController.text));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<BeritaBloc>().add(LoadBeritaList(query: query));
    });
  }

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
          'Berita',
          style: TextStyle(
            color: Theme.of(context).textTheme.displayLarge?.color,
            fontWeight: FontWeight.w900,
            fontSize: 24.sp,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: false,
        actions: [
          BlocBuilder<BeritaBloc, BeritaState>(
            builder: (context, state) {
              final isFilteringBookmarks = _selectedCategory == 'Tersimpan';
              return IconButton(
                icon: Icon(
                  isFilteringBookmarks ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: isFilteringBookmarks ? const Color(0xFF6366F1) : Theme.of(context).textTheme.displayLarge?.color,
                  size: 24.sp,
                ),
                onPressed: () {
                  setState(() {
                    _selectedCategory = isFilteringBookmarks ? 'Semua' : 'Tersimpan';
                  });
                },
              );
            },
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: BlocListener<BeritaBloc, BeritaState>(
        listenWhen: (previous, current) => previous.message != current.message && current.message != null,
        listener: (context, state) {
          if (state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                behavior: SnackBarBehavior.floating,
                backgroundColor: state.message!.contains('berhasil') || state.message!.contains('dihapus') 
                    ? const Color(0xFF6366F1) 
                    : Colors.red,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
              ),
            );
          }
        },
        child: BlocBuilder<BeritaBloc, BeritaState>(
        buildWhen: (previous, current) => 
            previous.status != current.status || 
            previous.beritaList != current.beritaList ||
            previous.isFetchingMore != current.isFetchingMore,
        builder: (context, state) {
          if (state.status == BeritaStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == BeritaStatus.failure) {
            return _buildErrorState(isDark, state.message);
          }

          final allBerita = state.beritaList;
          if (allBerita.isEmpty) {
            return _buildEmptyState(isDark);
          }

          // Memoize categories and filtered list
          final categories = _getCategories(allBerita);
          final filteredBerita = _getFilteredBerita(allBerita, state.bookmarkedIds);

          if (filteredBerita.isEmpty) {
            return Column(
              children: [
                _buildCategorySelector(isDark, categories),
                Expanded(child: _buildEmptyState(isDark)),
              ],
            );
          }

          // Separate trending and recent
          final trendingBerita = filteredBerita.first;
          final recentBerita = filteredBerita.skip(1).toList();

          return RepaintBoundary(
            child: CustomScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              slivers: [
                // Category Selector
                SliverToBoxAdapter(
                  child: _buildCategorySelector(isDark, categories),
                ),

                // Trending Section
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                    child: AnimationConfiguration.synchronized(
                      duration: const Duration(milliseconds: 500),
                      child: FadeInAnimation(
                        child: SlideAnimation(
                          verticalOffset: 20,
                          child: _TrendingCard(
                            berita: trendingBerita,
                            onTap: () => _showBeritaDetail(context, trendingBerita),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Recent News Header
                if (recentBerita.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 10.h),
                      child: Text(
                        'Berita Lainnya',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.displayLarge?.color,
                        ),
                      ),
                    ),
                  ),

                // Stacked Card Slice Animation List (Lazy Loaded)
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final berita = recentBerita[index];
                        return AnimationConfiguration.staggeredList(
                          position: index,
                          duration: const Duration(milliseconds: 400),
                          child: FadeInAnimation(
                            child: SlideAnimation(
                              verticalOffset: 30.0,
                              child: _StackedBeritaCard(
                                berita: berita,
                                index: index,
                                onTap: () => _showBeritaDetail(context, berita),
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: recentBerita.length,
                    ),
                  ),
                ),
                
                // Loading indicator at bottom
                if (state.isFetchingMore)
                  SliverToBoxAdapter(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 32.h),
                      alignment: Alignment.center,
                      child: const CircularProgressIndicator(),
                    ),
                  ),

                SliverToBoxAdapter(child: SizedBox(height: 100.h)),
              ],
            ),
          );
        },
      ),
    ),
  );
}

  List<String> _getCategories(List<Berita> allBerita) {
    return ['Semua', ...allBerita.map((e) => e.kategori).toSet().toList()];
  }

  List<Berita> _getFilteredBerita(List<Berita> allBerita, List<int> bookmarkedIds) {
    if (_selectedCategory == 'Tersimpan') {
      return allBerita.where((b) => bookmarkedIds.contains(b.id)).toList();
    }
    if (_selectedCategory == 'Semua') return allBerita;
    return allBerita.where((b) => b.kategori == _selectedCategory).toList();
  }

  Widget _buildCategorySelector(bool isDark, List<String> categories) {
    return Container(
      height: 50.h,
      margin: EdgeInsets.symmetric(vertical: 8.h),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = _selectedCategory == category;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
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
                category,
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
              'Gagal Memuat Berita',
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
                context.read<BeritaBloc>().add(const LoadBeritaList());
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

  Widget _buildEmptyState(bool isDark) {
    final isBookmarkFilter = _selectedCategory == 'Tersimpan';
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isBookmarkFilter ? Icons.bookmark_border_rounded : Icons.newspaper_outlined,
              size: 80.sp,
              color: isDark ? Colors.grey.shade600 : Colors.grey,
            ),
            SizedBox(height: 16.h),
            Text(
              isBookmarkFilter ? 'Belum Ada Simpanan' : 'Belum Ada Berita',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              isBookmarkFilter 
                  ? 'Berita yang Anda simpan akan muncul di sini'
                  : 'Belum ada berita atau pengumuman yang dipublikasikan',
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

  void _showBeritaDetail(BuildContext context, Berita berita) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final beritaBloc = context.read<BeritaBloc>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: beritaBloc,
        child: DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, controller) => Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: EdgeInsets.symmetric(vertical: 12.h),
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.2) : Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              Expanded(
                child: ListView(
                  controller: controller,
                  padding: EdgeInsets.all(24.w),
                  children: [
                    // Back button and title
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: EdgeInsets.all(8.w),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade100,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 16.sp,
                              color: Theme.of(context).textTheme.displayLarge?.color,
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Text(
                          berita.kategori,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 24.h),

                    // Title
                    Text(
                      berita.judul,
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.displayLarge?.color,
                        height: 1.3,
                        letterSpacing: -0.2,
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Author & Date
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 14.r,
                          backgroundColor: Colors.blue.shade100,
                          child: Icon(Icons.person, size: 14.sp, color: Colors.blue),
                        ),
                        SizedBox(width: 10.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              berita.penulis,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).textTheme.displayLarge?.color,
                              ),
                            ),
                            Text(
                              _formatDate(berita.tanggalTerbit),
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: Theme.of(context).textTheme.bodyMedium?.color,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.white : Colors.black,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Ikuti',
                            style: TextStyle(
                              color: isDark ? Colors.black : Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 24.h),

                    if (berita.gambarUrl != null && berita.gambarUrl!.isNotEmpty) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24.r),
                        child: Image.network(
                          _constructImageUrl(berita.gambarUrl),
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 200.h,
                              color: isDark ? Colors.grey.shade800 : Colors.grey[200],
                              child: Icon(Icons.image_not_supported, size: 48.sp),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 24.h),
                    ],

                    // Content
                    Text(
                      berita.konten,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                        height: 1.7,
                        letterSpacing: 0.1,
                      ),
                    ),

                    SizedBox(height: 40.h),
                    
                    // Interaction bar at bottom
                    BlocBuilder<BeritaBloc, BeritaState>(
                      builder: (context, state) {
                        final isBookmarked = state.bookmarkedIds.contains(berita.id);
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildDetailAction(Icons.thumb_up_outlined, '1.2rb', () {}),
                            _buildDetailAction(
                              isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                              isBookmarked ? 'Tersimpan' : 'Simpan',
                              () => context.read<BeritaBloc>().add(ToggleBookmark(berita.id)),
                              color: isBookmarked ? const Color(0xFF6366F1) : null,
                            ),
                            _buildDetailAction(Icons.share_outlined, 'Bagikan', () {}),
                          ],
                        );
                      },
                    ),
                    
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

  Widget _buildDetailAction(IconData icon, String label, VoidCallback onTap, {Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 24.sp, color: color),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  String _constructImageUrl(String? url) {
    if (url == null || url.isEmpty) return '';
    if (url.startsWith('http')) return url;
    final cleanPath = url.startsWith('/') ? url.substring(1) : url;
    return 'https://siakad.yusufsoftware.my.id/$cleanPath';
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd MMM yyyy', 'id_ID').format(date);
    } catch (e) {
      return dateString;
    }
  }
}

class _TrendingCard extends StatelessWidget {
  final Berita berita;
  final VoidCallback onTap;

  const _TrendingCard({required this.berita, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Theme-aware gradient colors matching AccountSummaryCard
    final List<Color> gradientColors = isDark
        ? [const Color(0xFF0F172A), const Color(0xFF1E40AF)] // Slate 900 to Blue 800
        : [const Color(0xFF9C2CF3), const Color(0xFF3A49F9)]; // Purple to blue

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30.r),
          boxShadow: [
            BoxShadow(
              color: gradientColors[1].withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    berita.judul,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'Terbaru',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  // Author Row
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16.r,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: Icon(Icons.person, size: 16.sp, color: Colors.white),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Diterbitkan oleh',
                              style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 10.sp),
                            ),
                            Text(
                              berita.penulis,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Ikuti',
                          style: TextStyle(
                            color: gradientColors[1],
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  // Content Snippet
                  Text(
                    berita.konten,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14.sp,
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 20.h),
                  // Interaction Row
                  Row(
                    children: [
                      Icon(Icons.thumb_up_outlined, size: 20.sp, color: Colors.white.withOpacity(0.8)),
                      SizedBox(width: 16.w),
                      Icon(Icons.bookmark_border_rounded, size: 20.sp, color: Colors.white.withOpacity(0.8)),
                      SizedBox(width: 16.w),
                      Icon(Icons.share_outlined, size: 20.sp, color: Colors.white.withOpacity(0.8)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StackedBeritaCard extends StatelessWidget {
  final Berita berita;
  final int index;
  final VoidCallback onTap;

  const _StackedBeritaCard({
    required this.berita,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.1) : const Color(0xFFE5E7EB),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              berita.judul,
              style: TextStyle(
                color: Theme.of(context).textTheme.displayLarge?.color,
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 12.h),
            Text(
              berita.konten,
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyMedium?.color,
                fontSize: 13.sp,
                height: 1.5,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
