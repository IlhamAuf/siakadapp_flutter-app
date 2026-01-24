import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../bloc/notifikasi_bloc.dart';
import '../../domain/entities/notifikasi.dart';


class NotifikasiPage extends StatefulWidget {
  const NotifikasiPage({super.key});

  @override
  State<NotifikasiPage> createState() => _NotifikasiPageState();
}

class _NotifikasiPageState extends State<NotifikasiPage> {
  @override
  void initState() {
    super.initState();
    // Clear the last new notification flag when this page is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotifikasiBloc>().add(ClearLastNewNotification());
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Notifikasi',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.black87,
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDarkMode ? Colors.white : Colors.black87,
          ),
          onPressed: () => context.pop(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<NotifikasiBloc>().add(MarkAllNotificationsAsRead());
            },
            child: Text(
              'Tandai semua dibaca',
              style: TextStyle(
                fontSize: 12.sp,
                color: const Color(0xFF6366F1),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<NotifikasiBloc, NotifikasiState>(
        builder: (context, state) {
          if (state.status == NotifikasiStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.notifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 64.sp,
                    color: Colors.grey.withOpacity(0.5),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Belum ada notifikasi',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: state.notifications.length,
            separatorBuilder: (context, index) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final notifikasi = state.notifications[index];
              return _NotifikasiTile(notifikasi: notifikasi);
            },
          );
        },
      ),
    );
  }
}

class _NotifikasiTile extends StatelessWidget {
  final Notifikasi notifikasi;

  const _NotifikasiTile({required this.notifikasi});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: () {
        if (!notifikasi.isRead) {
          context.read<NotifikasiBloc>().add(MarkNotificationAsRead(notifikasi.id));
        }
        // Navigate to detail if it's a news notification
        if (notifikasi.tipe == NotifikasiType.berita && notifikasi.dataId != null) {
          // We might need to fetch the full news object or just pass ID
          // For now, let's just go to berita page or detail if we have the object
          // Since we don't have the full object here, maybe just go to berita page
          context.push('/student/berita');
        }
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: notifikasi.isRead
              ? (isDarkMode ? const Color(0xFF2B2A2A) : Colors.white)
              : (isDarkMode ? const Color(0xFF3730A3).withOpacity(0.2) : const Color(0xFFEEF2FF)),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: notifikasi.isRead
                ? Colors.transparent
                : const Color(0xFF6366F1).withOpacity(0.3),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: _getIconColor(notifikasi.tipe).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getIcon(notifikasi.tipe),
                color: _getIconColor(notifikasi.tipe),
                size: 20.sp,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notifikasi.judul,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: notifikasi.isRead ? FontWeight.w600 : FontWeight.bold,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                      if (!notifikasi.isRead)
                        Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: const BoxDecoration(
                            color: Color(0xFF6366F1),
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    notifikasi.konten,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    DateFormat('dd MMM yyyy, HH:mm').format(notifikasi.tanggal),
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIcon(NotifikasiType tipe) {
    switch (tipe) {
      case NotifikasiType.berita:
        return Icons.newspaper_rounded;
      case NotifikasiType.pengumuman:
        return Icons.campaign_rounded;
      case NotifikasiType.info:
        return Icons.info_rounded;
    }
  }

  Color _getIconColor(NotifikasiType tipe) {
    switch (tipe) {
      case NotifikasiType.berita:
        return const Color(0xFF06B6D4);
      case NotifikasiType.pengumuman:
        return const Color(0xFFF59E0B);
      case NotifikasiType.info:
        return const Color(0xFF6366F1);
    }
  }
}
