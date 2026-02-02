import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/bubble_click_indicator.dart';

/// Quick action card for dashboard shortcuts - Soft UI Style
class QuickActionCard extends StatelessWidget {
  final IconData? icon;
  final String? imagePath;
  final String label;
  final VoidCallback onTap;
  final Color? color;
  final int? badge;

  const QuickActionCard({
    this.icon,
    this.imagePath,
    required this.label,
    required this.onTap,
    this.color,
    this.badge,
    super.key,
  }) : assert(icon != null || imagePath != null, 'Either icon or imagePath must be provided');

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final themeColor = color ?? Theme.of(context).primaryColor;
    
    return Material(
      color: Colors.transparent,
      child: BubbleClickIndicator(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20.r),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 2.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 44.w,
                      height: 44.w,
                      decoration: BoxDecoration(
                        color: isDarkMode 
                            ? themeColor.withOpacity(0.15) 
                            : themeColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(
                          color: themeColor.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: imagePath != null 
                        ? Padding(
                            padding: EdgeInsets.all(6.w), // Added padding for visibility
                            child: Image.asset(
                              imagePath!,
                              fit: BoxFit.contain, // Changed to contain to avoid clipping
                            ),
                          )
                        : Center(
                            child: Icon(
                              icon,
                              color: isDarkMode ? themeColor.withOpacity(0.9) : themeColor,
                              size: 18.sp,
                            ),
                          ),
                    ),
                    if (badge != null && badge! > 0)
                      Positioned(
                        top: -2.h,
                        right: -2.w,
                        child: Container(
                          padding: EdgeInsets.all(3.w),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF43F5E), // Rose 500
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isDarkMode ? const Color(0xFF1E293B) : Colors.white,
                              width: 1.5,
                            ),
                          ),
                          constraints: BoxConstraints(
                            minWidth: 14.w,
                            minHeight: 14.w,
                          ),
                          child: Text(
                            badge! > 9 ? '9+' : badge.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 7.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  label,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white70 : const Color(0xFF475569),
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.2,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
