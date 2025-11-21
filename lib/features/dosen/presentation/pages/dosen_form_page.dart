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
      _emailController.text = widget.dosen!.email;
      _telpController.text = widget.dosen!.noTelp;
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
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Dosen' : 'Tambah Dosen'),
      ),
      body: BlocConsumer<DosenBloc, DosenState>(
        listener: (context, state) {
          if (state is DosenOperationSuccess) {
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          final isLoading = state is DosenLoading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (state is DosenFormReady)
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
                    ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'NIDN',
                    hint: 'Contoh: 0812345678',
                    controller: _nidnController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.badge),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'NIDN harus diisi';
                      }
                      if (value.length != 10) {
                        return 'NIDN harus 10 digit';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Nama Dosen',
                    hint: 'Contoh: Dr. Ahmad Fauzi, M.Kom',
                    controller: _namaController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.person),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama harus diisi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Email',
                    hint: 'Contoh: ahmad.fauzi@example.com',
                    controller: _emailController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.email),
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
