import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleCard extends StatelessWidget {
  final String title;
  final String time;
  final String? subtitle;
  final Color backgroundColor;
  final IconData? icon;
  final VoidCallback? onTap;

  const ScheduleCard({
    super.key,
    required this.title,
    required this.time,
    this.subtitle,
    this.backgroundColor = const Color(0xFFFFF4E6),
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: backgroundColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2D3748),
                    ),
                  ),
                  if (subtitle != null) ...[
                    SizedBox(height: 4.h),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFF718096),
                      ),
                    ),
                  ],
                  SizedBox(height: 8.h),
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: const Color(0xFF718096),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (icon != null) ...[
              SizedBox(width: 12.w),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF2D5F5D),
                  size: 24.sp,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ScheduleCardWithIllustration extends StatelessWidget {
  final String title;
  final String time;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const ScheduleCardWithIllustration({
    super.key,
    required this.title,
    required this.time,
    this.backgroundColor = const Color(0xFFFFF4E6),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: backgroundColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF2D3748),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              time,
              style: TextStyle(
                fontSize: 11.sp,
                color: const Color(0xFF718096),
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 12.h),
            // Simple illustration placeholder
            Container(
              height: 60.h,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  Icons.event_note,
                  size: 32.sp,
                  color: const Color(0xFF2D5F5D).withOpacity(0.3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
