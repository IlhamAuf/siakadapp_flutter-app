import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Account summary card showing student key metrics
/// Styled like the "Cloud Storage" card in the reference image
class AccountSummaryCard extends StatelessWidget {
  final String studentName;
  final String nim;
  final double ipk;
  final int totalSks;
  final String status;
  final VoidCallback? onProfileTap;

  const AccountSummaryCard({
    required this.studentName,
    required this.nim,
    required this.ipk,
    required this.totalSks,
    required this.status,
    this.onProfileTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Assuming S1 degree total SKS is around 144
    final double sksProgress = (totalSks / 144).clamp(0.0, 1.0);
    
    // Theme-aware gradient colors
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final List<Color> gradientColors = isDarkMode
        ? [const Color(0xFF1E3A8A), const Color(0xFF6B21A8)] // Dark blue to dark purple
        : [const Color(0xFF9C2CF3), const Color(0xFF3A49F9)]; // Purple to blue (light mode)

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: gradientColors[1].withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onProfileTap,
          borderRadius: BorderRadius.circular(30.r),
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and NIM
                
                // Name and NIM
                Text(
                  studentName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'NIM: $nim',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12.sp,
                  ),
                ),
                
                SizedBox(height: 24.h),
                
                // Progress Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$totalSks SKS Selesai',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'IPK: ${ipk.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                // Custom Progress Bar
                // Custom Progress Bar
                LayoutBuilder(
                  builder: (context, constraints) {
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: 8.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        Container(
                          height: 8.h,
                          width: constraints.maxWidth * sksProgress,
                          decoration: BoxDecoration(
                            color: const Color(0xFF6EE7B7), // Light green accent
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF6EE7B7).withOpacity(0.5),
                                blurRadius: 6,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                        ),
                        // Dot indicator on progress bar
                        Positioned(
                          left: (constraints.maxWidth * sksProgress) - 6.h,
                          top: -2.h,
                          child: Container(
                            width: 12.h,
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF6EE7B7),
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
