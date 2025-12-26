import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../tugas/domain/entities/tugas.dart';
import '../../../krs/domain/entities/krs.dart';
import '../../../tugas/presentation/bloc/tugas_bloc.dart';

class StudentTugasDetailPage extends StatefulWidget {
  final Tugas tugas;
  final Krs krs;
  final TugasBloc tugasBloc;

  const StudentTugasDetailPage({
    super.key,
    required this.tugas,
    required this.krs,
    required this.tugasBloc,
  });

  @override
  State<StudentTugasDetailPage> createState() => _StudentTugasDetailPageState();
}

class _StudentTugasDetailPageState extends State<StudentTugasDetailPage> {
  final TextEditingController _linkController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _linkController.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final deadline = DateTime.parse(widget.tugas.deadline);
    final isOverdue = deadline.isBefore(DateTime.now());
    final isCompleted = widget.tugas.fileTugas != null && widget.tugas.fileTugas!.isNotEmpty;
    final mataKuliah = widget.krs.mataKuliah?.namaMk ?? widget.krs.kelas?.mataKuliah?.namaMk ?? 'Mata Kuliah';

    return BlocProvider.value(
      value: widget.tugasBloc,
      child: BlocListener<TugasBloc, TugasState>(
        listenWhen: (previous, current) => previous.submissionStatus != current.submissionStatus,
        listener: (context, state) {
        if (state.submissionStatus == TugasStatus.success) {
          // Close loading dialog
          Navigator.of(context, rootNavigator: true).pop();
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: Colors.white),
                  SizedBox(width: 10.w),
                  const Text('Jawaban berhasil dikirim!'),
                ],
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              margin: EdgeInsets.all(20.w),
            ),
          );
          context.pop(); // Close detail page
        } else if (state.submissionStatus == TugasStatus.failure) {
          // Close loading dialog
          Navigator.of(context, rootNavigator: true).pop();
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message ?? 'Gagal mengirim jawaban'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              margin: EdgeInsets.all(20.w),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Container(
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
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Text(
                            'Detail Tugas',
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      widget.tugas.judul,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      mataKuliah,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding: EdgeInsets.all(20.w),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Status Card
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: (isCompleted 
                                ? Colors.green 
                                : (isOverdue ? Colors.red : (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1)))
                            ).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isCompleted ? Icons.check_circle_rounded : Icons.access_time_filled_rounded,
                            color: isCompleted 
                                ? Colors.green 
                                : (isOverdue ? Colors.red : (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1))),
                            size: 24.sp,
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Deadline',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                DateFormat('EEEE, dd MMMM yyyy, HH:mm', 'id_ID').format(deadline),
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).textTheme.displayLarge?.color,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),

                  // Description
                  Text(
                    'Deskripsi Tugas',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.displayLarge?.color,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: isDark ? Colors.white10 : Colors.grey.shade200,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.tugas.deskripsi,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Theme.of(context).textTheme.bodyMedium?.color,
                            height: 1.5,
                          ),
                        ),
                        if (widget.tugas.fileSoal.isNotEmpty) ...[
                          SizedBox(height: 16.h),
                          InkWell(
                            onTap: () => _launchUrl(widget.tugas.fileSoal),
                            borderRadius: BorderRadius.circular(8.r),
                            child: Container(
                              padding: EdgeInsets.all(12.w),
                              decoration: BoxDecoration(
                                color: (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1)).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1)).withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.attach_file_rounded,
                                    size: 20.sp,
                                    color: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    'Lihat Lampiran Soal',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),

                  // Submission Section
                  Text(
                    'Jawaban Anda',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.displayLarge?.color,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isCompleted) ...[
                          Container(
                            padding: EdgeInsets.all(12.w),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(color: Colors.green.withOpacity(0.3)),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.check_circle, color: Colors.green, size: 20.sp),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Sudah Dikumpulkan',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                      if (widget.tugas.fileTugas != null)
                                        Text(
                                          widget.tugas.fileTugas!,
                                          style: TextStyle(
                                            color: Colors.green.shade700,
                                            fontSize: 12.sp,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (widget.tugas.nilai != null) ...[
                            SizedBox(height: 16.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Nilai:',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Theme.of(context).textTheme.bodyMedium?.color,
                                  ),
                                ),
                                Text(
                                  '${widget.tugas.nilai}',
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).textTheme.displayLarge?.color,
                                  ),
                                ),
                              ],
                            ),
                          ],
                          if (widget.tugas.komentarDosen != null) ...[
                            SizedBox(height: 12.h),
                            Text(
                              'Komentar Dosen:',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).textTheme.bodyMedium?.color,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              widget.tugas.komentarDosen!,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Theme.of(context).textTheme.bodyMedium?.color,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ] else ...[
                          Text(
                            'Link Jawaban',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: Theme.of(context).textTheme.bodyMedium?.color,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          TextField(
                            controller: _linkController,
                            decoration: InputDecoration(
                              hintText: 'https://...',
                              hintStyle: TextStyle(color: Colors.grey),
                              filled: true,
                              fillColor: isDark ? const Color(0xFF1A1A1A) : Colors.grey.shade50,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide(
                                  color: isDark ? Colors.white10 : Colors.grey.shade300,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide(
                                  color: isDark ? Colors.white10 : Colors.grey.shade300,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide(
                                  color: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _isSubmitting ? null : () {
                                if (_linkController.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Mohon masukkan link jawaban')),
                                  );
                                  return;
                                }
                                
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
                                    title: Text(
                                      'Konfirmasi Jawaban',
                                      style: TextStyle(
                                        color: isDark ? Colors.white : Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    content: Text(
                                      'Apakah sudah yakin dengan jawabanmu?',
                                      style: TextStyle(
                                        color: isDark ? Colors.white70 : Colors.black87,
                                      ),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => context.pop(),
                                        child: const Text('Batal'),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          context.pop(); // Close confirmation dialog
                                          
                                          // Show cool loading dialog
                                          showDialog(
                                            context: context,
                                            barrierDismissible: false,
                                            builder: (context) => Dialog(
                                              backgroundColor: Colors.transparent,
                                              elevation: 0,
                                              child: Container(
                                                padding: EdgeInsets.all(20.w),
                                                decoration: BoxDecoration(
                                                  color: isDark ? const Color(0xFF1E293B) : Colors.white,
                                                  borderRadius: BorderRadius.circular(20.r),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black.withOpacity(0.2),
                                                      blurRadius: 20,
                                                      offset: const Offset(0, 10),
                                                    ),
                                                  ],
                                                ),
                                                child: Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    SizedBox(
                                                      height: 60.w,
                                                      width: 60.w,
                                                      child: CircularProgressIndicator(
                                                        valueColor: AlwaysStoppedAnimation<Color>(
                                                          isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                                                        ),
                                                        strokeWidth: 6,
                                                        backgroundColor: (isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1)).withOpacity(0.2),
                                                      ),
                                                    ),
                                                    SizedBox(height: 20.h),
                                                    Text(
                                                      'Mengirim Jawaban...',
                                                      style: TextStyle(
                                                        fontSize: 16.sp,
                                                        fontWeight: FontWeight.bold,
                                                        color: isDark ? Colors.white : Colors.black,
                                                      ),
                                                    ),
                                                    SizedBox(height: 8.h),
                                                    Text(
                                                      'Mohon tunggu sebentar',
                                                      style: TextStyle(
                                                        fontSize: 12.sp,
                                                        color: Colors.grey,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                          
                                          // Dispatch Submit Event
                                          context.read<TugasBloc>().add(
                                            SubmitTugas(
                                              tugasId: widget.tugas.tugasId,
                                              fileTugas: _linkController.text,
                                              catatan: '', // Optional note
                                            ),
                                          );
                                        },
                                        child: const Text('Ya, Kirim'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF6366F1),
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 16.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                elevation: 0,
                              ),
                              child: _isSubmitting
                                  ? SizedBox(
                                      height: 20.h,
                                      width: 20.h,
                                      child: const CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      'Kirim Jawaban',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),
                ]),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
