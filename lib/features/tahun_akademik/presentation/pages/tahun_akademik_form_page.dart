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
  bool _isKrsOpen = false;
  bool _isPenilaianOpen = false;

  final List<String> _semesterList = ['Ganjil', 'Genap'];

  bool get isEdit => widget.tahunAkademik != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      _kodeController.text = widget.tahunAkademik!.kodeTahun;
      _namaController.text = widget.tahunAkademik!.namaTahun;
      _selectedSemester = widget.tahunAkademik!.semester;
      _isKrsOpen = widget.tahunAkademik!.isKrsOpen;
      _isPenilaianOpen = widget.tahunAkademik!.isPenilaianOpen;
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
                isKrsOpen: _isKrsOpen,
                isPenilaianOpen: _isPenilaianOpen,
              ),
            );
      } else {
        context.read<TahunAkademikBloc>().add(
              CreateTahunAkademik(
                kodeTahun: _kodeController.text.trim(),
                namaTahun: _namaController.text.trim(),
                semester: _selectedSemester,
                isKrsOpen: _isKrsOpen,
                isPenilaianOpen: _isPenilaianOpen,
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
                    hint: 'Contoh: 20241',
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
                    hint: 'Contoh: 2024/2025 Ganjil',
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
                  SizedBox(height: 24.h),
                  Card(
                    child: Column(
                      children: [
                        SwitchListTile(
                          title: const Text('KRS Dibuka'),
                          subtitle: Text(_isKrsOpen 
                              ? 'Mahasiswa dapat mengisi KRS' 
                              : 'Periode pengisian KRS ditutup'),
                          value: _isKrsOpen,
                          activeColor: Colors.green,
                          onChanged: isLoading
                              ? null
                              : (value) => setState(() => _isKrsOpen = value),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Penilaian Dibuka'),
                          subtitle: Text(_isPenilaianOpen
                              ? 'Dosen dapat menginput nilai'
                              : 'Periode penilaian ditutup'),
                          value: _isPenilaianOpen,
                          activeColor: Colors.green,
                          onChanged: isLoading
                              ? null
                              : (value) => setState(() => _isPenilaianOpen = value),
                        ),
                      ],
                    ),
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
