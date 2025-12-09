import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/models/dosen_model.dart';
import '../bloc/dosen_bloc.dart';

class DosenFormPage extends StatefulWidget {
  final DosenModel? dosen;

  const DosenFormPage({this.dosen, super.key});

  @override
  State<DosenFormPage> createState() => _DosenFormPageState();
}

class _DosenFormPageState extends State<DosenFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nidnController = TextEditingController();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _telpController = TextEditingController();
  int? _selectedProdiId;

  bool get isEdit => widget.dosen != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      _nidnController.text = widget.dosen!.nidn;
      _namaController.text = widget.dosen!.namaDosen;
      _emailController.text = widget.dosen!.email ?? '';
      _telpController.text = widget.dosen!.noTelp ?? '';
      _selectedProdiId = widget.dosen!.prodiId;
    }
    context.read<DosenBloc>().add(LoadProdiList());
  }

  @override
  void dispose() {
    _nidnController.dispose();
    _namaController.dispose();
    _emailController.dispose();
    _telpController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedProdiId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pilih Program Studi terlebih dahulu'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (isEdit) {
        context.read<DosenBloc>().add(
              UpdateDosen(
                id: widget.dosen!.dosenId,
                prodiId: _selectedProdiId!,
                nidn: _nidnController.text.trim(),
                namaDosen: _namaController.text.trim(),
                email: _emailController.text.trim(),
                noTelp: _telpController.text.trim(),
              ),
            );
      } else {
        context.read<DosenBloc>().add(
              CreateDosen(
                prodiId: _selectedProdiId!,
                nidn: _nidnController.text.trim(),
                namaDosen: _namaController.text.trim(),
                email: _emailController.text.trim(),
                noTelp: _telpController.text.trim(),
              ),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Dosen' : 'Tambah Dosen'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF10B981), Color(0xFF059669)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: BlocConsumer<DosenBloc, DosenState>(
        listener: (context, state) {
          if (state.status == DosenStatus.success && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.green,
              ),
            );
            if (isEdit) {
              Navigator.pop(context);
            } else {
              _nidnController.clear();
              _namaController.clear();
              _emailController.clear();
              _telpController.clear();
            }
          } else if (state.status == DosenStatus.failure && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == DosenStatus.loading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF10B981), Color(0xFF059669)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            isEdit ? Icons.edit : Icons.person_add,
                            color: Colors.white,
                            size: 24.sp,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          isEdit ? 'Edit Data Dosen' : 'Tambah Dosen Baru',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1F2937),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    // Divider
                    Divider(height: 1.h, color: Colors.grey.shade300),
                    SizedBox(height: 24.h),
                    DropdownButtonFormField<int>(
                      value: _selectedProdiId,
                      decoration: InputDecoration(
                        labelText: 'Program Studi',
                        prefixIcon: const Icon(Icons.school, color: Color(0xFF10B981)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFF10B981), width: 2),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      items: state.prodiList.map((prodi) {
                        return DropdownMenuItem(
                          value: prodi.prodiId,
                          child: Text(prodi.namaProdi),
                        );
                      }).toList(),
                      onChanged: isLoading
                          ? null
                          : (value) => setState(() => _selectedProdiId = value),
                      validator: (value) {
                        if (value == null) return 'Program Studi harus dipilih';
                        return null;
                      },
                    ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'NIDN',
                    controller: _nidnController,
                    enabled: !isLoading,
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Nama Dosen',
                    controller: _namaController,
                    enabled: !isLoading,
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Email',
                    controller: _emailController,
                    enabled: !isLoading,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email harus diisi';
                      }
                      if (!value.contains('@')) {
                        return 'Email tidak valid';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'No. Telepon',
                    hint: 'Contoh: 081234567890',
                    controller: _telpController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.phone),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'No. Telepon harus diisi';
                      }
                      return null;
                    },
                  ),
                    SizedBox(height: 32.h),
                    Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF10B981), Color(0xFF059669)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF10B981).withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: isLoading
                            ? SizedBox(
                                height: 20.h,
                                width: 20.w,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                isEdit ? 'Simpan Perubahan' : 'Tambah Dosen',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
