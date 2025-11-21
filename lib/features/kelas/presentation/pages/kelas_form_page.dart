import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/kelas_bloc.dart';
import '../bloc/kelas_event.dart';
import '../bloc/kelas_state.dart';

class KelasFormPage extends StatefulWidget {
  final int? kelasId;

  const KelasFormPage({super.key, this.kelasId});

  @override
  State<KelasFormPage> createState() => _KelasFormPageState();
}

class _KelasFormPageState extends State<KelasFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaKelasController = TextEditingController();
  final _kuotaController = TextEditingController();
  
  // Dropdown values
  int? _selectedMataKuliahId;
  int? _selectedTahunAkademikId;
  int? _selectedDosenId;

  @override
  void dispose() {
    _namaKelasController.dispose();
    _kuotaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.kelasId != null ? 'Edit Kelas' : 'Tambah Kelas'),
      ),
      body: BlocListener<KelasBloc, KelasState>(
        listener: (context, state) {
          if (state is KelasOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
            context.pop();
          } else if (state is KelasError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // TODO: Add Dropdowns for Mata Kuliah, Tahun Akademik, Dosen
                // We need to fetch these lists first. For now, using placeholders.
                
                AppTextField(
                  controller: _namaKelasController,
                  label: 'Nama Kelas',
                  hint: 'Contoh: A',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama kelas tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                AppTextField(
                  controller: _kuotaController,
                  label: 'Kuota',
                  hint: 'Contoh: 40',
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Kuota tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 24.h),
                AppButton(
                  text: 'Simpan',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // TODO: Submit form
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
