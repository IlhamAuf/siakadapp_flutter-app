import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:go_router/go_router.dart';
import 'dart:math' as math;
import '../../../../core/utils/file_download.dart';
import 'package:gal/gal.dart';

class StudentProfileSharePage extends StatefulWidget {
  final String studentName;
  final String nim;
  final double ipk;
  final int totalSks;
  final String prodi;
  final int semester;

  const StudentProfileSharePage({
    super.key,
    required this.studentName,
    required this.nim,
    required this.ipk,
    required this.totalSks,
    required this.prodi,
    required this.semester,
  });

  @override
  State<StudentProfileSharePage> createState() => _StudentProfileSharePageState();
}

class _StudentProfileSharePageState extends State<StudentProfileSharePage> {
  final GlobalKey _globalKey = GlobalKey();
  bool _isCapturing = false;
  late bool _isDarkMode; // Toggle state, initialized from theme

  @override
  void initState() {
    super.initState();
    // Initialize _isDarkMode based on the current theme
    // We use a post-frame callback or just check the context if available
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Set initial dark mode state based on system/app theme
    _isDarkMode = Theme.of(context).brightness == Brightness.dark;
  }

  @override
  Widget build(BuildContext context) {
    // Theme configurations for the UI (not the capture card)
    final isAppDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = Theme.of(context).scaffoldBackgroundColor;
    final appBarColor = Theme.of(context).scaffoldBackgroundColor;
    final appBarTextColor = Theme.of(context).textTheme.displayLarge?.color;

    // Card configurations (based on internal toggle)
    final cardGradient = _isDarkMode
        ? const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF4F46E5), Color(0xFF818CF8)],
          );
    
    final textColor = Colors.white; // Both themes use white text for contrast in the card
    final trackColor = _isDarkMode ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.2);
    final buttonColor = isAppDark ? const Color(0xFF1E40AF) : const Color(0xFF4F46E5);

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: appBarColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, 
            color: appBarTextColor),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Pratinjau Profil',
          style: TextStyle(
            color: appBarTextColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          Row(
            children: [
              Icon(
                _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                color: _isDarkMode ? Colors.blue.shade300 : Colors.orange,
                size: 20,
              ),
              Switch(
                value: _isDarkMode,
                onChanged: (value) {
                  setState(() {
                    _isDarkMode = value;
                  });
                },
                activeColor: Colors.white,
                activeTrackColor: Colors.indigo,
              ),
              SizedBox(width: 16.w),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            // The Card to Capture
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: FittedBox(
                  child: RepaintBoundary(
                    key: _globalKey,
                    child: Container(
                    // Enforce 9:16 Aspect Ratio for the capture area
                    width: 1080, 
                    height: 1920, 
                    decoration: BoxDecoration(
                      gradient: cardGradient,
                      borderRadius: BorderRadius.circular(64), // Larger radius for high res
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 60,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        // Decorative Elements
                        Positioned(
                          top: -100,
                          right: -100,
                          child: Container(
                            width: 600,
                            height: 600,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.05),
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 200,
                          left: -100,
                          child: Container(
                            width: 450,
                            height: 450,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.05),
                            ),
                          ),
                        ),
                        // Additional decorative pattern
                        Positioned(
                          top: 400,
                          left: 100,
                          child: Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.03),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 500,
                          right: -50,
                          child: Container(
                            width: 300,
                            height: 300,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.03),
                            ),
                          ),
                        ),

                        // Content
                        Padding(
                          padding: EdgeInsets.all(80.w), // Scaled padding
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(height: 60.h),
                              Text(
                                'Academic Insight',
                                style: TextStyle(
                                  color: textColor.withOpacity(0.9),
                                  fontSize: 42.sp, // Scaled font size
                                  letterSpacing: 4,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 80.h),
                              
                              // Circular Progress Indicator (Custom Paint)
                              SizedBox(
                                width: 600.w,
                                height: 600.w,
                                child: CustomPaint(
                                  painter: _CircularProgressPainter(
                                    progress: widget.ipk / 4.0,
                                    gradientColors: [
                                      Colors.white,
                                      Colors.white.withOpacity(0.8),
                                    ],
                                    trackColor: trackColor,
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'IPK',
                                          style: TextStyle(
                                            color: textColor.withOpacity(0.8),
                                            fontSize: 42.sp,
                                          ),
                                        ),
                                        SizedBox(height: 12.h),
                                        Text(
                                          widget.ipk.toStringAsFixed(2),
                                          style: TextStyle(
                                            color: textColor,
                                            fontSize: 140.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 12.h),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 12.h),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(0.2),
                                            borderRadius: BorderRadius.circular(50),
                                          ),
                                          child: Text(
                                            _getPredicate(widget.ipk),
                                            style: TextStyle(
                                              color: textColor,
                                              fontSize: 28.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              const Spacer(),

                              // Student Info
                              Text(
                                widget.studentName,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 64.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 24.h),
                              Text(
                                '${widget.prodi} • ${widget.nim}',
                                style: TextStyle(
                                  color: textColor.withOpacity(0.8),
                                  fontSize: 36.sp,
                                ),
                              ),

                              SizedBox(height: 80.h),

                              // Stats Row
                              Container(
                                padding: EdgeInsets.all(48.w),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(60),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.2),
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    _buildStatItem('Total SKS', '${widget.totalSks}', textColor),
                                    Container(
                                      width: 2,
                                      height: 80.h,
                                      color: Colors.white.withOpacity(0.2),
                                    ),
                                    _buildStatItem('Semester', '${widget.semester}', textColor),
                                  ],
                                ),
                              ),
                              SizedBox(height: 60.h),

                              // QR Code & Verified Badge
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(16.w),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Icon(
                                      Icons.qr_code_2_rounded,
                                      color: Colors.black,
                                      size: 80, // Scaled size
                                    ),
                                  ),
                                  SizedBox(width: 24.w),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                                    decoration: BoxDecoration(
                                      color: Colors.green.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(50),
                                      border: Border.all(color: Colors.green.withOpacity(0.5)),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.verified_rounded, color: Colors.greenAccent, size: 32.sp),
                                        SizedBox(width: 12.w),
                                        Text(
                                          'Verified Student',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 24.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 120.h), // Add spacing for branding
                            ],
                          ),
                        ),
                        
                        Positioned(
                          bottom: 80.h,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.all(12.w),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.school_rounded,
                                  color: textColor,
                                  size: 40.sp,
                                ),
                              ),
                              SizedBox(width: 16.w),
                              Text(
                                'SIAKAD',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 32.sp,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            ),

            SizedBox(height: 40.h),

            // Share Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: ElevatedButton(
                onPressed: _isCapturing ? null : _captureAndSaveImage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  shadowColor: buttonColor.withOpacity(0.4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_isCapturing)
                      SizedBox(
                        width: 20.w,
                        height: 20.w,
                        child: const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    else ...[
                      const Icon(Icons.download_rounded),
                      SizedBox(width: 8.w),
                      const Text('Simpan Gambar (HD)'),
                    ],
                  ],
                ),
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: color.withOpacity(0.8),
            fontSize: 36.sp, // Scaled font size
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 48.sp, // Scaled font size
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Future<void> _captureAndSaveImage() async {
    setState(() {
      _isCapturing = true;
    });

    try {
      // 1. Capture the widget
      RenderRepaintBoundary boundary = _globalKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;
      
      // Capture at 1.0 pixel ratio since the widget is already sized to 1080x1920
      ui.Image image = await boundary.toImage(pixelRatio: 1.0);
      ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      
      if (byteData != null) {
        final Uint8List pngBytes = byteData.buffer.asUint8List();
        final String fileName = 'profile_share_${DateTime.now().millisecondsSinceEpoch}.png';

        if (kIsWeb) {
          // Web Download
          downloadFile(pngBytes, fileName);
          
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Gambar sedang diunduh...'),
                backgroundColor: Colors.green,
              ),
            );
          }
        } else {
          // Mobile Save to Gallery using Gal
          // 1. Save to temp file first
          final directory = await getTemporaryDirectory();
          final String filePath = '${directory.path}/$fileName';
          final File file = File(filePath);
          await file.writeAsBytes(pngBytes);

          // 2. Save to Gallery
          await Gal.putImage(filePath);

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Gambar berhasil disimpan ke Galeri!'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 3),
              ),
            );
          }
        }
      }

    } on GalException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menyimpan ke galeri: ${e.type.message}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Terjadi kesalahan: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isCapturing = false;
        });
      }
    }
  }

  String _getPredicate(double ipk) {
    if (ipk >= 3.51) return 'Sangat Memuaskan';
    if (ipk >= 3.00) return 'Memuaskan';
    if (ipk >= 2.50) return 'Cukup';
    return 'Kurang';
  }
}

class _CircularProgressPainter extends CustomPainter {
  final double progress;
  final List<Color> gradientColors;
  final Color trackColor;

  _CircularProgressPainter({
    required this.progress,
    required this.gradientColors,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    final strokeWidth = 36.0; // Scaled stroke width

    // Background Circle (Track)
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius - strokeWidth / 2, trackPaint);

    // Progress Arc
    final rect = Rect.fromCircle(center: center, radius: radius - strokeWidth / 2);
    final startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;

    final gradient = SweepGradient(
      startAngle: startAngle,
      endAngle: startAngle + sweepAngle,
      colors: gradientColors,
      tileMode: TileMode.clamp,
    );

    final progressPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepAngle, false, progressPaint);

    // Small dots/ticks decoration
    final tickPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.fill;
    
    final activeTickPaint = Paint()
      ..color = gradientColors.last
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 12; i++) {
      final angle = -math.pi / 2 + (i * 2 * math.pi / 12);
      final tickRadius = radius - 75; // Scaled tick radius
      final tickPos = Offset(
        center.dx + tickRadius * math.cos(angle),
        center.dy + tickRadius * math.sin(angle),
      );
      
      // Highlight ticks within progress
      final isCompleted = (i / 12) < progress;
      canvas.drawCircle(tickPos, 6, isCompleted ? activeTickPaint : tickPaint); // Scaled dot size
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
