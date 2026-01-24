import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/berita.dart';

class BeritaDetailPage extends StatelessWidget {
  final Berita berita;

  const BeritaDetailPage({super.key, required this.berita});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Berita'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              berita.judul,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(
                    berita.kategori,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Icon(Icons.calendar_today_outlined, size: 14.sp, color: Colors.grey),
                SizedBox(width: 4.w),
                Text(
                  berita.tanggalTerbit.split('T')[0],
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(width: 12.w),
                Icon(Icons.person_outline, size: 14.sp, color: Colors.grey),
                SizedBox(width: 4.w),
                Text(
                  berita.penulis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            if (berita.gambarUrl != null && berita.gambarUrl!.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.network(
                  berita.gambarUrl!,
                  width: double.infinity,
                  height: 200.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 200.h,
                      color: Colors.grey[200],
                      child: Icon(Icons.broken_image, size: 50.sp, color: Colors.grey),
                    );
                  },
                ),
              ),
              SizedBox(height: 16.h),
            ],
            Text(
              berita.konten,
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 14.sp,
                height: 1.7,
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
