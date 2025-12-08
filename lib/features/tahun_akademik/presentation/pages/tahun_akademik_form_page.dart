import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/models/tahun_akademik_model.dart';
import '../bloc/tahun_akademik_bloc.dart';

class TahunAkademikFormPage extends StatefulWidget {
  final TahunAkademikModel? tahunAkademik;

  const TahunAkademikFormPage({this.tahunAkademik, super.key});

  @override
  State<TahunAkademikFormPage> createState() => _TahunAkademikFormPageState();
}

class _TahunAkademikFormPageState extends State<TahunAkademikFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  String _selectedSemester = 'Ganjil';
  String _selectedStatusKrs = 'Buka';
  String _selectedStatusPenilaian = 'Buka';

  final List<String> _semesterList = ['Ganjil', 'Genap'];
  final List<String> _statusList = ['Buka', 'Ditutup'];

  bool get isEdit => widget.tahunAkademik != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      _kodeController.text = widget.tahunAkademik!.kodeTahun;
      _namaController.text = widget.tahunAkademik!.namaTahun;
      _selectedSemester = widget.tahunAkademik!.semester;
      
      // Normalize status values - handle old "Dibuka" → "Buka"
      _selectedStatusKrs = widget.tahunAkademik!.statusKrs == 'Dibuka' 
          ? 'Buka' 
          : widget.tahunAkademik!.statusKrs;
      _selectedStatusPenilaian = widget.tahunAkademik!.statusPenilaian == 'Dibuka'
          ? 'Buka'
          : widget.tahunAkademik!.statusPenilaian;
    }
  }

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (isEdit) {
        context.read<TahunAkademikBloc>().add(
              UpdateTahunAkademik(
                id: widget.tahunAkademik!.tahunAkademikId,
                kodeTahun: _kodeController.text.trim(),
                namaTahun: _namaController.text.trim(),
                semester: _selectedSemester,
                statusKrs: _selectedStatusKrs,
                statusPenilaian: _selectedStatusPenilaian,
              ),
            );
      } else {
        context.read<TahunAkademikBloc>().add(
              CreateTahunAkademik(
                kodeTahun: _kodeController.text.trim(),
                namaTahun: _namaController.text.trim(),
                semester: _selectedSemester,
                statusKrs: _selectedStatusKrs,
                statusPenilaian: _selectedStatusPenilaian,
              ),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Tahun Akademik' : 'Tambah Tahun Akademik'),
      ),
      body: BlocConsumer<TahunAkademikBloc, TahunAkademikState>(
        listener: (context, state) {
          if (state is TahunAkademikOperationSuccess) {
            // Delay pop to prevent dropdown assertion error during widget rebuild
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted) {
                Navigator.pop(context, true);
              }
            });
          }
        },
        builder: (context, state) {
          final isLoading = state is TahunAkademikLoading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(
                    label: 'Kode Tahun',
                    hint: 'Contoh: 2024/2025',
                    controller: _kodeController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.code),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Kode tahun harus diisi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Nama Tahun',
                    hint: 'Contoh: Tahun Akademik 2024/2025',
                    controller: _namaController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.calendar_today),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama tahun harus diisi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  DropdownButtonFormField<String>(
                    value: _selectedSemester,
                    decoration: const InputDecoration(
                      labelText: 'Semester',
                      prefixIcon: Icon(Icons.school),
                      border: OutlineInputBorder(),
                    ),
                    items: _semesterList.map((semester) {
                      return DropdownMenuItem(
                        value: semester,
                        child: Text(semester),
                      );
                    }).toList(),
                    onChanged: isLoading
                        ? null
                        : (value) => setState(() => _selectedSemester = value!),
                  ),
                  SizedBox(height: 16.h),
                  DropdownButtonFormField<String>(
                    value: _selectedStatusKrs,
                    decoration: const InputDecoration(
                      labelText: 'Status KRS',
                      prefixIcon: Icon(Icons.assignment),
                      border: OutlineInputBorder(),
                    ),
                    items: _statusList.map((status) {
                      return DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                    onChanged: isLoading
                        ? null
                        : (value) => setState(() => _selectedStatusKrs = value!),
                  ),
                  SizedBox(height: 16.h),
                  DropdownButtonFormField<String>(
                    value: _selectedStatusPenilaian,
                    decoration: const InputDecoration(
                      labelText: 'Status Penilaian',
                      prefixIcon: Icon(Icons.grading),
                      border: OutlineInputBorder(),
                    ),
                    items: _statusList.map((status) {
                      return DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                    onChanged: isLoading
                        ? null
                        : (value) =>
                            setState(() => _selectedStatusPenilaian = value!),
                  ),
                  SizedBox(height: 32.h),
                  AppButton(
                    text: isEdit ? 'Simpan' : 'Tambah',
                    onPressed: isLoading ? null : _submit,
                    isLoading: isLoading,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
