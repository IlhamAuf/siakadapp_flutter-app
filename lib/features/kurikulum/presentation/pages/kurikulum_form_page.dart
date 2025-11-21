import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/models/kurikulum_model.dart';
import '../bloc/kurikulum_bloc.dart';

class KurikulumFormPage extends StatefulWidget {
  final KurikulumModel? kurikulum;

  const KurikulumFormPage({this.kurikulum, super.key});

  @override
  State<KurikulumFormPage> createState() => _KurikulumFormPageState();
}

class _KurikulumFormPageState extends State<KurikulumFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _tahunController = TextEditingController();
  int? _selectedProdiId;
  bool _statusAktif = true;

  bool get isEdit => widget.kurikulum != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      _kodeController.text = widget.kurikulum!.kodeKurikulum;
      _namaController.text = widget.kurikulum!.namaKurikulum;
      _tahunController.text = widget.kurikulum!.tahunMulai.toString();
      _selectedProdiId = widget.kurikulum!.prodiId;
      _statusAktif = widget.kurikulum!.statusKurikulum;
    }
    context.read<KurikulumBloc>().add(LoadProdiList());
  }

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _tahunController.dispose();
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
        context.read<KurikulumBloc>().add(
              UpdateKurikulum(
                id: widget.kurikulum!.kurikulumId,
                prodiId: _selectedProdiId!,
                kodeKurikulum: _kodeController.text.trim(),
                namaKurikulum: _namaController.text.trim(),
                tahunMulai: int.parse(_tahunController.text),
                statusKurikulum: _statusAktif,
              ),
            );
      } else {
        context.read<KurikulumBloc>().add(
              CreateKurikulum(
                prodiId: _selectedProdiId!,
                kodeKurikulum: _kodeController.text.trim(),
                namaKurikulum: _namaController.text.trim(),
                tahunMulai: int.parse(_tahunController.text),
                statusKurikulum: _statusAktif,
              ),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Kurikulum' : 'Tambah Kurikulum'),
      ),
      body: BlocConsumer<KurikulumBloc, KurikulumState>(
        listener: (context, state) {
          if (state is KurikulumOperationSuccess) {
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          final isLoading = state is KurikulumLoading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (state is KurikulumFormReady)
                    DropdownButtonFormField<int>(
                      value: _selectedProdiId,
                      decoration: const InputDecoration(
                        labelText: 'Program Studi',
                        prefixIcon: Icon(Icons.school),
                        border: OutlineInputBorder(),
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
                    label: 'Kode Kurikulum',
                    hint: 'Contoh: K2020',
                    controller: _kodeController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.code),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Kode harus diisi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Nama Kurikulum',
                    hint: 'Contoh: Kurikulum 2020',
                    controller: _namaController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.book),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama harus diisi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Tahun Mulai',
                    hint: 'Contoh: 2020',
                    controller: _tahunController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.calendar_today),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Tahun harus diisi';
                      }
                      final tahun = int.tryParse(value);
                      if (tahun == null || tahun < 2000 || tahun > 2100) {
                        return 'Tahun tidak valid';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  SwitchListTile(
                    title: const Text('Status Aktif'),
                    subtitle: Text(_statusAktif ? 'Aktif' : 'Tidak Aktif'),
                    value: _statusAktif,
                    onChanged: isLoading
                        ? null
                        : (value) => setState(() => _statusAktif = value),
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
