import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/models/program_studi_model.dart';
import '../bloc/program_studi_bloc.dart';

class ProgramStudiFormPage extends StatefulWidget {
  final ProgramStudiModel? programStudi;

  const ProgramStudiFormPage({this.programStudi, super.key});

  @override
  State<ProgramStudiFormPage> createState() => _ProgramStudiFormPageState();
}

class _ProgramStudiFormPageState extends State<ProgramStudiFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _jenjangController = TextEditingController();
  int? _selectedFakultasId;

  bool get isEdit => widget.programStudi != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      _kodeController.text = widget.programStudi!.kodeProdi;
      _namaController.text = widget.programStudi!.namaProdi;
      _jenjangController.text = widget.programStudi!.jenjang;
      _selectedFakultasId = widget.programStudi!.fakultasId;
    }
    context.read<ProgramStudiBloc>().add(LoadFakultasOptions());
  }

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _jenjangController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedFakultasId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pilih Fakultas terlebih dahulu'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (isEdit) {
        context.read<ProgramStudiBloc>().add(
              UpdateProgramStudi(
                id: widget.programStudi!.prodiId,
                fakultasId: _selectedFakultasId!,
                kodeProdi: _kodeController.text.trim(),
                namaProdi: _namaController.text.trim(),
                jenjang: _jenjangController.text.trim(),
              ),
            );
      } else {
        context.read<ProgramStudiBloc>().add(
              CreateProgramStudi(
                fakultasId: _selectedFakultasId!,
                kodeProdi: _kodeController.text.trim(),
                namaProdi: _namaController.text.trim(),
                jenjang: _jenjangController.text.trim(),
              ),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Program Studi' : 'Tambah Program Studi'),
      ),
      body: BlocConsumer<ProgramStudiBloc, ProgramStudiState>(
        listener: (context, state) {
          if (state.status == ProgramStudiStatus.success && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.green,
              ),
            );
            if (isEdit) {
              Navigator.pop(context);
            } else {
              _kodeController.clear();
              _namaController.clear();
              _jenjangController.clear();
            }
          } else if (state.status == ProgramStudiStatus.failure && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == ProgramStudiStatus.loading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<int>(
                    value: _selectedFakultasId,
                    decoration: const InputDecoration(
                      labelText: 'Fakultas',
                      prefixIcon: Icon(Icons.apartment),
                      border: OutlineInputBorder(),
                    ),
                    items: state.fakultasList.map((fakultas) {
                      return DropdownMenuItem(
                        value: fakultas.fakultasId,
                        child: Text(fakultas.namaFakultas),
                      );
                    }).toList(),
                    onChanged: isLoading
                        ? null
                        : (value) => setState(() => _selectedFakultasId = value),
                    validator: (value) {
                      if (value == null) return 'Fakultas harus dipilih';
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Kode Prodi',
                    controller: _kodeController,
                    enabled: !isLoading,
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Nama Prodi',
                    controller: _namaController,
                    enabled: !isLoading,
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Jenjang',
                    controller: _jenjangController,
                    enabled: !isLoading,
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
