import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenJadwalFormPage extends StatelessWidget {
  const DosenJadwalFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadDosenKelas()),
      child: const _DosenJadwalFormView(),
    );
  }
}

class _DosenJadwalFormView extends StatefulWidget {
  const _DosenJadwalFormView();

  @override
  State<_DosenJadwalFormView> createState() => _DosenJadwalFormViewState();
}

class _DosenJadwalFormViewState extends State<_DosenJadwalFormView> {
  final _formKey = GlobalKey<FormState>();
  int? _selectedKelasId;
  String? _selectedHari;
  final _jamMulaiController = TextEditingController();
  final _jamSelesaiController = TextEditingController();
  final _ruanganController = TextEditingController();

  final List<String> _hariList = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
  ];

  @override
  void dispose() {
    _jamMulaiController.dispose();
    _jamSelesaiController.dispose();
    _ruanganController.dispose();
    super.dispose();
  }

  Future<void> _selectTime(BuildContext context, TextEditingController controller) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        // Format as HH:mm
        final hour = picked.hour.toString().padLeft(2, '0');
        final minute = picked.minute.toString().padLeft(2, '0');
        controller.text = '$hour:$minute';
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedKelasId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih kelas terlebih dahulu')),
        );
        return;
      }
      if (_selectedHari == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih hari terlebih dahulu')),
        );
        return;
      }

      context.read<DosenPortalBloc>().add(CreateJadwal(
        kelasId: _selectedKelasId!,
        hari: _selectedHari!,
        jamMulai: _jamMulaiController.text,
        jamSelesai: _jamSelesaiController.text,
        ruangan: _ruanganController.text,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Jadwal Baru'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocConsumer<DosenPortalBloc, DosenState>(
        listener: (context, state) {
          if (state.status == DosenStatus.success && state.message == 'Jadwal berhasil dibuat') {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Jadwal berhasil dibuat')),
            );
            context.pop(); // Go back to list
          } else if (state.status == DosenStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message ?? 'Terjadi kesalahan')),
            );
          }
        },
        builder: (context, state) {
          if (state.status == DosenStatus.loading && state.dosenKelas.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<int>(
                    value: _selectedKelasId,
                    decoration: const InputDecoration(
                      labelText: 'Kelas',
                      border: OutlineInputBorder(),
                    ),
                    items: state.dosenKelas.map((kelas) {
                      return DropdownMenuItem<int>(
                        value: kelas.kelasId,
                        child: Text('${kelas.namaKelas} - ${kelas.mataKuliah?.namaMk ?? '-'}'),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedKelasId = value;
                      });
                    },
                    validator: (value) => value == null ? 'Wajib dipilih' : null,
                  ),
                  SizedBox(height: 16.h),
                  DropdownButtonFormField<String>(
                    value: _selectedHari,
                    decoration: const InputDecoration(
                      labelText: 'Hari',
                      border: OutlineInputBorder(),
                    ),
                    items: _hariList.map((hari) {
                      return DropdownMenuItem<String>(
                        value: hari,
                        child: Text(hari),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedHari = value;
                      });
                    },
                    validator: (value) => value == null ? 'Wajib dipilih' : null,
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _jamMulaiController,
                          label: 'Jam Mulai',
                          readOnly: true,
                          onTap: () => _selectTime(context, _jamMulaiController),
                          validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: AppTextField(
                          controller: _jamSelesaiController,
                          label: 'Jam Selesai',
                          readOnly: true,
                          onTap: () => _selectTime(context, _jamSelesaiController),
                          validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    controller: _ruanganController,
                    label: 'Ruangan',
                    validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
                  ),
                  SizedBox(height: 24.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state.status == DosenStatus.loading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                      child: state.status == DosenStatus.loading
                          ? const CircularProgressIndicator()
                          : const Text('Simpan Jadwal'),
                    ),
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
