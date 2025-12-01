import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/models/mahasiswa_model.dart';
import '../bloc/mahasiswa_bloc.dart';

class MahasiswaFormPage extends StatefulWidget {
  final MahasiswaModel? mahasiswa;

  const MahasiswaFormPage({this.mahasiswa, super.key});

  @override
  State<MahasiswaFormPage> createState() => _MahasiswaFormPageState();
}

class _MahasiswaFormPageState extends State<MahasiswaFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nimController = TextEditingController();
  final _namaController = TextEditingController();
  final _angkatanController = TextEditingController();
  final _emailController = TextEditingController();
  final _telpController = TextEditingController();
  final _alamatController = TextEditingController();
  int? _selectedProdiId;
  int? _selectedDosenPaId = -1; // -1 means no selection
  String _selectedStatus = 'Aktif';

  final List<String> _statusList = [
    'Aktif',
    'Cuti',
    'Lulus',
    'DO',
    'Mengundurkan Diri',
  ];

  bool get isEdit => widget.mahasiswa != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      _nimController.text = widget.mahasiswa!.nim;
      _namaController.text = widget.mahasiswa!.namaMahasiswa;
      _angkatanController.text = widget.mahasiswa!.angkatan.toString();
      _emailController.text = widget.mahasiswa!.email;
      _telpController.text = widget.mahasiswa!.noTelp ?? '';
      _alamatController.text = widget.mahasiswa!.alamat ?? '';
      _selectedProdiId = widget.mahasiswa!.prodiId;
      _selectedDosenPaId = widget.mahasiswa!.dosenPaId ?? -1;
      _selectedStatus = widget.mahasiswa!.statusMahasiswa;
    }
    context.read<MahasiswaBloc>().add(LoadFormData());
  }

  @override
  void dispose() {
    _nimController.dispose();
    _namaController.dispose();
    _angkatanController.dispose();
    _emailController.dispose();
    _telpController.dispose();
    _alamatController.dispose();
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
        context.read<MahasiswaBloc>().add(
              UpdateMahasiswa(
                id: widget.mahasiswa!.mahasiswaId,
                prodiId: _selectedProdiId!,
                dosenPaId: _selectedDosenPaId == -1 ? null : _selectedDosenPaId,
                nim: _nimController.text.trim(),
                namaMahasiswa: _namaController.text.trim(),
                angkatan: int.parse(_angkatanController.text),
                email: _emailController.text.trim(),
                noTelp: _telpController.text.trim(),
                alamat: _alamatController.text.trim(),
                statusMahasiswa: _selectedStatus,
              ),
            );
      } else {
        context.read<MahasiswaBloc>().add(
              CreateMahasiswa(
                prodiId: _selectedProdiId!,
                dosenPaId: _selectedDosenPaId == -1 ? null : _selectedDosenPaId,
                nim: _nimController.text.trim(),
                namaMahasiswa: _namaController.text.trim(),
                angkatan: int.parse(_angkatanController.text),
                email: _emailController.text.trim(),
                noTelp: _telpController.text.trim(),
                alamat: _alamatController.text.trim(),
                statusMahasiswa: _selectedStatus,
              ),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Mahasiswa' : 'Tambah Mahasiswa'),
      ),
      body: BlocConsumer<MahasiswaBloc, MahasiswaState>(
        listener: (context, state) {
          if (state.status == MahasiswaStatus.success && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message!)),
            );
            if (isEdit) {
              Navigator.pop(context);
            } else {
              // Create mode: Clear form
              _nimController.clear();
              _namaController.clear();
              _angkatanController.clear();
              _emailController.clear();
              _telpController.clear();
              _alamatController.clear();
              // Keep dropdown selections
            }
          } else if (state.status == MahasiswaStatus.failure && state.message != null) {
             ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message!)),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == MahasiswaStatus.loading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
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
                  DropdownButtonFormField<int>(
                    value: _selectedDosenPaId,
                    decoration: const InputDecoration(
                      labelText: 'Dosen PA (Opsional)',
                      prefixIcon: Icon(Icons.supervisor_account),
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      const DropdownMenuItem<int>(
                        value: -1,
                        child: Text('- Pilih Dosen PA -'),
                      ),
                      ...state.dosenList.map((dosen) {
                        return DropdownMenuItem(
                          value: dosen.dosenId,
                          child: Text(dosen.namaDosen),
                        );
                      }),
                    ],
                    onChanged: isLoading
                        ? null
                        : (value) =>
                            setState(() => _selectedDosenPaId = value),
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'NIM',
                    hint: 'Contoh: 2020110001',
                    controller: _nimController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.badge),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'NIM harus diisi';
                      }
                      if (value.length != 10) {
                        return 'NIM harus 10 digit';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Nama Mahasiswa',
                    hint: 'Contoh: Budi Santoso',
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
                    label: 'Angkatan',
                    hint: 'Contoh: 2020',
                    controller: _angkatanController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.calendar_today),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Angkatan harus diisi';
                      }
                      final angkatan = int.tryParse(value);
                      if (angkatan == null ||
                          angkatan < 2000 ||
                          angkatan > 2100) {
                        return 'Angkatan tidak valid';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Email',
                    hint: 'Contoh: budi@student.ac.id',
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
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Alamat',
                    hint: 'Contoh: Jl. Merdeka No. 123, Jakarta',
                    controller: _alamatController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.home),
                    maxLines: 3,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Alamat harus diisi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  DropdownButtonFormField<String>(
                    value: _selectedStatus,
                    decoration: const InputDecoration(
                      labelText: 'Status Mahasiswa',
                      prefixIcon: Icon(Icons.info),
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
                        : (value) => setState(() => _selectedStatus = value!),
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
