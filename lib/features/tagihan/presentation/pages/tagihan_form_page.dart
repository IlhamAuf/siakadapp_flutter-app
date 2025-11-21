import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/tagihan_bloc.dart';
import '../bloc/tagihan_state.dart';

class TagihanFormPage extends StatefulWidget {
  const TagihanFormPage({super.key});

  @override
  State<TagihanFormPage> createState() => _TagihanFormPageState();
}

class _TagihanFormPageState extends State<TagihanFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _jumlahController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _tanggalJatuhTempoController = TextEditingController();

  @override
  void dispose() {
    _jumlahController.dispose();
    _deskripsiController.dispose();
    _tanggalJatuhTempoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Tagihan'),
      ),
      body: BlocListener<TagihanBloc, TagihanState>(
        listener: (context, state) {
          if (state is TagihanSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
            context.pop();
          } else if (state is TagihanError) {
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
                // TODO: Add Dropdowns for Mahasiswa and Tahun Akademik
                
                AppTextField(
                  controller: _jumlahController,
                  label: 'Jumlah Tagihan',
                  hint: 'Contoh: 5000000',
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Jumlah tagihan tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                AppTextField(
                  controller: _deskripsiController,
                  label: 'Deskripsi',
                  hint: 'Contoh: SPP Semester Ganjil',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Deskripsi tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                AppTextField(
                  controller: _tanggalJatuhTempoController,
                  label: 'Tanggal Jatuh Tempo',
                  hint: 'YYYY-MM-DD',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Tanggal jatuh tempo tidak boleh kosong';
                    }
                    return null;
                  },
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (date != null) {
                      _tanggalJatuhTempoController.text = date.toIso8601String().split('T')[0];
                    }
                  },
                  readOnly: true,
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
