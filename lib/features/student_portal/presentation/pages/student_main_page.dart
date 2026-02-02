import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/bubble_click_indicator.dart';

class StudentMainPage extends StatefulWidget {
  final Widget child;

  const StudentMainPage({
    required this.child,
    super.key,
  });

  @override
  State<StudentMainPage> createState() => _StudentMainPageState();
}

class _StudentMainPageState extends State<StudentMainPage> {
  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;
    if (location.startsWith('/student/jadwal')) {
      return 1;
    }
    if (location.startsWith('/student/nilai')) {
      return 2;
    }
    if (location.startsWith('/student/profile')) {
      return 3;
    }
    if (location.startsWith('/student')) {
      return 0;
    }
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/student');
        break;
      case 1:
        context.go('/student/jadwal');
        break;
      case 2:
        context.go('/student/nilai');
        break;
      case 3:
        context.go('/student/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _calculateSelectedIndex(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: RepaintBoundary(child: widget.child),
      extendBody: true,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 0.h, right: 10.w),
        child: Container(
          width: 45.w,
          height: 45.w,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6366F1).withOpacity(0.4),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => context.push('/student/chat'),
              borderRadius: BorderRadius.circular(28.w),
              child: Icon(
                Icons.chat_bubble_rounded,
                color: Colors.white,
                size: 23.sp,
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: RepaintBoundary(
        child: Container(
          margin: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.black.withOpacity(0.5)
                      : Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(32.r),
                  border: Border.all(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.white.withOpacity(0.5),
                    width: 1,
                  ),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildNavItem(context, 0, Icons.home_rounded, 'Beranda', currentIndex),
                    _buildNavItem(context, 1, Icons.calendar_today_rounded, 'Jadwal', currentIndex),
                    _buildNavItem(context, 2, Icons.grade_rounded, 'Nilai', currentIndex),
                    _buildNavItem(context, 3, Icons.person_rounded, 'Profil', currentIndex),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, int index, IconData icon, String label, int currentIndex) {
    final isSelected = currentIndex == index;
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    final Color selectedColor = isDarkMode 
        ? const Color(0xFF818CF8)
        : Theme.of(context).primaryColor;
    final Color unselectedColor = isDarkMode
        ? const Color(0xFF64748B)
        : Colors.grey;
    
    final color = isSelected ? selectedColor : unselectedColor;

    return InkWell(
      onTap: () => _onItemTapped(index, context),
      borderRadius: BorderRadius.circular(16.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: isSelected
            ? BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16.r),
              )
            : null,
        child: Row(
          children: [
            Icon(
              icon,
              color: color,
              size: 24.sp,
            ),
            if (isSelected) ...[
              SizedBox(width: 8.w),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
