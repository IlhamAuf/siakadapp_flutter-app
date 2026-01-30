import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../berita/domain/entities/berita.dart';

/// Latest News Card showing the most recent news articles
/// Replaces the Account Summary Card on the student dashboard
class LatestNewsCard extends StatelessWidget {
  final List<Berita> latestNews;
  final VoidCallback? onViewAllTap;

  const LatestNewsCard({
    required this.latestNews,
    this.onViewAllTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    // Softer, more modern gradient colors
    final List<Color> gradientColors = isDarkMode
        ? [const Color(0xFF1E293B), const Color(0xFF0F172A)] // Slate 800 to 900
        : [const Color(0xFFF8FAFC), const Color(0xFFF1F5F9)]; // Slate 50 to 100

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF64748B).withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: isDarkMode ? Colors.white.withOpacity(0.05) : const Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
            child: Row(
              children: [
                Container(
                  width: 36.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6366F1).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.rss_feed_rounded,
                    color: const Color(0xFF6366F1),
                    size: 18.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BERITA TERBARU',
                      style: TextStyle(
                        color: const Color(0xFF64748B),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      'Jangan Lewatkan Info Penting',
                      style: TextStyle(
                        color: isDarkMode ? Colors.white70 : const Color(0xFF1E293B),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // News List
          if (latestNews.isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 30.h),
                child: Text(
                  'Belum ada berita terbaru',
                  style: TextStyle(
                    color: const Color(0xFF94A3B8),
                    fontSize: 13.sp,
                  ),
                ),
              ),
            )
          else
            _buildNewsItem(context, latestNews.first),
        ],
      ),
    );
  }

  Widget _buildNewsItem(BuildContext context, Berita berita) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final dateFormat = DateFormat('dd MMMM yyyy', 'id_ID');
    String formattedDate = '';
    
    try {
      final date = DateTime.parse(berita.tanggalTerbit);
      formattedDate = dateFormat.format(date);
    } catch (e) {
      formattedDate = berita.tanggalTerbit;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onViewAllTap,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28.r)),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                berita.judul,
                style: TextStyle(
                  color: isDarkMode ? Colors.white : const Color(0xFF1E293B),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                  letterSpacing: -0.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              SizedBox(height: 16.h),
              
              // Bottom Row: Category and Date
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1).withOpacity(0.08),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      berita.kategori.toUpperCase(),
                      style: TextStyle(
                        color: const Color(0xFF6366F1),
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Icon(
                    Icons.access_time_rounded,
                    color: const Color(0xFF94A3B8),
                    size: 14.sp,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    formattedDate,
                    style: TextStyle(
                      color: const Color(0xFF64748B),
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: const Color(0xFF6366F1).withOpacity(0.5),
                    size: 18.sp,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showBeritaDetail(BuildContext context, Berita berita) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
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
                    // Back button and category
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
                  ],
                ),
              ),
            ],
          ),
        ),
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

  IconData _getCategoryIcon(String kategori) {
    switch (kategori.toLowerCase()) {
      case 'akademik':
        return Icons.school;
      case 'pengumuman':
        return Icons.campaign;
      case 'kegiatan':
        return Icons.event;
      case 'beasiswa':
        return Icons.card_giftcard;
      default:
        return Icons.article;
    }
  }
}
