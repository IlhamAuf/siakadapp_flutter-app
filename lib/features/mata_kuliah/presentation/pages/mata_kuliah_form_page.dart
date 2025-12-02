import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/models/mata_kuliah_model.dart';
import '../bloc/mata_kuliah_bloc.dart';

class MataKuliahFormPage extends StatefulWidget {
  final MataKuliahModel? mataKuliah;

  const MataKuliahFormPage({this.mataKuliah, super.key});

  @override
  State<MataKuliahFormPage> createState() => _MataKuliahFormPageState();
}

class _MataKuliahFormPageState extends State<MataKuliahFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _kodeMkController = TextEditingController();
  final _namaMkController = TextEditingController();
  final _sksController = TextEditingController();
  final _semesterController = TextEditingController();
  final _deskripsiController = TextEditingController();
  int? _selectedKurikulumId;
  String _selectedTipeMk = 'Wajib';

  final List<String> _tipeMkList = ['Wajib', 'Pilihan'];

  bool get isEdit => widget.mataKuliah != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      _kodeMkController.text = widget.mataKuliah!.kodeMk;
      _namaMkController.text = widget.mataKuliah!.namaMk;
      _sksController.text = widget.mataKuliah!.sks.toString();
      _semesterController.text = widget.mataKuliah!.semesterWajib.toString();
      _deskripsiController.text = widget.mataKuliah!.deskripsi ?? '';
      _selectedKurikulumId = widget.mataKuliah!.kurikulumId;
      _selectedTipeMk = widget.mataKuliah!.tipeMk ?? 'Wajib';
    }
    context.read<MataKuliahBloc>().add(LoadKurikulumOptions());
  }

  @override
  void dispose() {
    _kodeMkController.dispose();
    _namaMkController.dispose();
    _sksController.dispose();
    _semesterController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedKurikulumId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pilih Kurikulum terlebih dahulu'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (isEdit) {
        context.read<MataKuliahBloc>().add(
              UpdateMataKuliah(
                id: widget.mataKuliah!.matakuliahId,
                kurikulumId: _selectedKurikulumId!,
                kodeMk: _kodeMkController.text.trim(),
                namaMk: _namaMkController.text.trim(),
                sks: int.parse(_sksController.text),
                semesterWajib: int.parse(_semesterController.text),
                tipeMk: _selectedTipeMk,
                deskripsi: _deskripsiController.text.trim().isEmpty
                    ? null
                    : _deskripsiController.text.trim(),
              ),
            );
      } else {
        context.read<MataKuliahBloc>().add(
              CreateMataKuliah(
                kurikulumId: _selectedKurikulumId!,
                kodeMk: _kodeMkController.text.trim(),
                namaMk: _namaMkController.text.trim(),
                sks: int.parse(_sksController.text),
                semesterWajib: int.parse(_semesterController.text),
                tipeMk: _selectedTipeMk,
                deskripsi: _deskripsiController.text.trim().isEmpty
                    ? null
                    : _deskripsiController.text.trim(),
              ),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Mata Kuliah' : 'Tambah Mata Kuliah'),
      ),
      body: BlocConsumer<MataKuliahBloc, MataKuliahState>(
        listener: (context, state) {
          if (state.status == MataKuliahStatus.success && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.green,
              ),
            );
            if (isEdit) {
              Navigator.pop(context);
            } else {
              _kodeMkController.clear();
              _namaMkController.clear();
              _sksController.clear();
              _semesterController.clear();
              _deskripsiController.clear();
            }
          } else if (state.status == MataKuliahStatus.failure && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == MataKuliahStatus.loading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<int>(
                    value: _selectedKurikulumId,
                    decoration: const InputDecoration(
                      labelText: 'Kurikulum',
                      prefixIcon: Icon(Icons.book),
                      border: OutlineInputBorder(),
                    ),
                    items: state.kurikulumList.map((kurikulum) {
                      return DropdownMenuItem(
                        value: kurikulum.kurikulumId,
                        child: Text(kurikulum.namaKurikulum),
                      );
                    }).toList(),
                    onChanged: isLoading
                        ? null
                        : (value) =>
                            setState(() => _selectedKurikulumId = value),
                    validator: (value) {
                      if (value == null) return 'Kurikulum harus dipilih';
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Kode Mata Kuliah',
                    controller: _kodeMkController,
                    enabled: !isLoading,
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Nama Mata Kuliah',
                    controller: _namaMkController,
                    enabled: !isLoading,
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          label: 'SKS',
                          controller: _sksController,
                          keyboardType: TextInputType.number,
                          enabled: !isLoading,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: AppTextField(
                          label: 'Semester',
                          controller: _semesterController,
                          keyboardType: TextInputType.number,
                          enabled: !isLoading,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  DropdownButtonFormField<String>(
                    value: _selectedTipeMk,
                    decoration: const InputDecoration(
                      labelText: 'Tipe Mata Kuliah',
                      border: OutlineInputBorder(),
                    ),
                    items: _tipeMkList.map((tipe) {
                      return DropdownMenuItem(
                        value: tipe,
                        child: Text(tipe),
                      );
                    }).toList(),
                    onChanged: isLoading
                        ? null
                        : (value) => setState(() => _selectedTipeMk = value!),
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: 'Deskripsi',
                    controller: _deskripsiController,
                    maxLines: 3,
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
