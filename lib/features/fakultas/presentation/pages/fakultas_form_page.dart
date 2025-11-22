import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../data/models/fakultas_model.dart';
import '../bloc/fakultas_bloc.dart';

class FakultasFormPage extends StatefulWidget {
  final FakultasModel? fakultas;

  const FakultasFormPage({
    this.fakultas,
    super.key,
  });

  @override
  State<FakultasFormPage> createState() => _FakultasFormPageState();
}

class _FakultasFormPageState extends State<FakultasFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _kodeFakultasController = TextEditingController();
  final _namaFakultasController = TextEditingController();

  bool get isEdit => widget.fakultas != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      _kodeFakultasController.text = widget.fakultas!.kodeFakultas;
      _namaFakultasController.text = widget.fakultas!.namaFakultas;
    }
  }

  @override
  void dispose() {
    _kodeFakultasController.dispose();
    _namaFakultasController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (isEdit) {
        context.read<FakultasBloc>().add(
              UpdateFakultas(
                id: widget.fakultas!.fakultasId,
                kodeFakultas: _kodeFakultasController.text.trim(),
                namaFakultas: _namaFakultasController.text.trim(),
              ),
            );
      } else {
        context.read<FakultasBloc>().add(
              CreateFakultas(
                kodeFakultas: _kodeFakultasController.text.trim(),
                namaFakultas: _namaFakultasController.text.trim(),
              ),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? AppStrings.editFakultas : AppStrings.addFakultas),
      ),
      body: BlocConsumer<FakultasBloc, FakultasState>(
        listener: (context, state) {
          if (state is FakultasOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
            if (isEdit) {
              Navigator.pop(context);
            } else {
              // Create mode: Clear form
              _kodeFakultasController.clear();
              _namaFakultasController.clear();
            }
          }
        },
        builder: (context, state) {
          final isLoading = state is FakultasLoading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(
                    label: AppStrings.kodeFakultas,
                    hint: 'Contoh: FT',
                    controller: _kodeFakultasController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.code),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.errorFieldRequired;
                      }
                      if (value.length > 10) {
                        return 'Maksimal 10 karakter';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    label: AppStrings.namaFakultas,
                    hint: 'Contoh: Fakultas Teknik',
                    controller: _namaFakultasController,
                    enabled: !isLoading,
                    prefixIcon: const Icon(Icons.business),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.errorFieldRequired;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 32.h),
                  AppButton(
                    text: isEdit ? AppStrings.save : AppStrings.add,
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
