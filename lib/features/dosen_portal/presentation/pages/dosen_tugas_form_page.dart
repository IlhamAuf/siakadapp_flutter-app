import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../kelas/domain/entities/kelas.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenTugasFormPage extends StatefulWidget {
  final int kelasId;
  final Kelas? kelas;

  const DosenTugasFormPage({
    super.key,
    required this.kelasId,
    this.kelas,
  });

  @override
  State<DosenTugasFormPage> createState() => _DosenTugasFormPageState();
}

class _DosenTugasFormPageState extends State<DosenTugasFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _fileSoalController = TextEditingController();
  
  String _selectedJenis = 'Tugas';
  DateTime? _selectedDeadline;

  final List<String> _jenisTugas = ['Tugas', 'UTS', 'UAS', 'Kuis', 'Proyek'];

  @override
  void dispose() {
    _judulController.dispose();
    _deskripsiController.dispose();
    _fileSoalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>(),
      child: Builder(
        builder: (context) => Scaffold(
          backgroundColor: const Color(0xFFF8F9FD),
          appBar: AppBar(
            elevation: 0,
            backgroundColor: const Color(0xFF6366F1),
            title: const Text(
              'Buat Tugas Baru',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: BlocConsumer<DosenPortalBloc, DosenState>(
            listener: (context, state) {
              if (state.status == DosenStatus.success && state.message != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message!),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                context.pop(); // Go back to tugas list
              } else if (state.status == DosenStatus.failure && state.message != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message!),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            builder: (context, state) {
              final isLoading = state.status == DosenStatus.loading;


            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Kelas Info Card
                    if (widget.kelas != null)
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.kelas!.mataKuliah?.namaMk ?? '',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              '${widget.kelas!.mataKuliah?.kodeMk ?? ''} • ${widget.kelas!.namaKelas}',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 13.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    SizedBox(height: 24.h),

                    // Judul Field
                    AppTextField(
                      controller: _judulController,
                      label: 'Judul Tugas',
                      hint: 'Masukkan judul tugas',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Judul tugas harus diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),

                    // Jenis Dropdown
                    _buildLabel('Jenis Tugas'),
                    SizedBox(height: 8.h),
                    DropdownButtonFormField<String>(
                      value: _selectedJenis,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                      ),
                      items: _jenisTugas
                          .map((jenis) => DropdownMenuItem(
                                value: jenis,
                                child: Text(jenis),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedJenis = value!;
                        });
                      },
                    ),
                    SizedBox(height: 16.h),

                    // Deskripsi Field
                    AppTextField(
                      controller: _deskripsiController,
                      label: 'Deskripsi',
                      hint: 'Masukkan deskripsi tugas',
                      maxLines: 4,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Deskripsi harus diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),

                    // Deadline Picker
                    _buildLabel('Deadline'),
                    SizedBox(height: 8.h),
                    InkWell(
                      onTap: () => _selectDeadline(context),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_today, color: const Color(0xFF6366F1), size: 20.sp),
                            SizedBox(width: 12.w),
                            Text(
                              _selectedDeadline != null
                                  ? DateFormat('dd MMMM yyyy, HH:mm').format(_selectedDeadline!)
                                  : 'Pilih tanggal dan waktu deadline',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: _selectedDeadline != null ? Colors.black87 : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (_selectedDeadline == null)
                      Padding(
                        padding: EdgeInsets.only(top: 8.h, left: 16.w),
                        child: Text(
                          'Deadline harus diisi',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    SizedBox(height: 16.h),

                    // File Soal Field
                    AppTextField(
                      controller: _fileSoalController,
                      label: 'Link File Soal (Optional)',
                      hint: 'https://drive.google.com/...',
                    ),
                    SizedBox(height: 32.h),

                    // Submit Button
                    ElevatedButton(
                      onPressed: isLoading ? null : () => _submitForm(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6366F1),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: isLoading
                          ? SizedBox(
                              height: 20.h,
                              width: 20.w,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(
                              'Buat Tugas',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            );
        },
      ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF1F2937),
      ),
    );
  }

  Future<void> _selectDeadline(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (time != null) {
        setState(() {
          _selectedDeadline = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  void _submitForm(BuildContext blocContext) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedDeadline == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Deadline harus diisi'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // Get dosen ID from auth state
    final authState = context.read<AuthBloc>().state;
    int? dosenId;
    if (authState is AuthSuccess) {
      dosenId = authState.user.userId;
    }

    if (dosenId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal mendapatkan ID dosen'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // Format deadline as YYYY-MM-DD HH:mm:ss
    final formattedDeadline = DateFormat('yyyy-MM-dd HH:mm:ss').format(_selectedDeadline!);

    blocContext.read<DosenPortalBloc>().add(
          CreateTugas(
            kelasId: widget.kelasId,
            judul: _judulController.text,
            deskripsi: _deskripsiController.text,
            jenis: _selectedJenis,
            deadline: formattedDeadline,
            fileSoal: _fileSoalController.text.isEmpty ? '-' : _fileSoalController.text,
            dibuatOleh: dosenId,
          ),
        );
  }
}
