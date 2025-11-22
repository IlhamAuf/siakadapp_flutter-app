import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/krs.dart';
import '../bloc/krs_bloc.dart';
import '../bloc/krs_event.dart';
import '../bloc/krs_state.dart';

class KrsFormPage extends StatefulWidget {
  const KrsFormPage({super.key});

  @override
  State<KrsFormPage> createState() => _KrsFormPageState();
}

class _KrsFormPageState extends State<KrsFormPage> {
  final _formKey = GlobalKey<FormState>();
  int? _selectedMahasiswaId;
  int? _selectedKelasId;
  int? _selectedTahunAkademikId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<KrsBloc>()..add(LoadKrsForm()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tambah KRS'),
        ),
        body: BlocConsumer<KrsBloc, KrsState>(
          listener: (context, state) {
            if (state.status == KrsStatus.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
              Navigator.pop(context, true); // Return true to refresh list
            } else if (state.status == KrsStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            if (state.status == KrsStatus.loading && state.mahasiswaList.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<int>(
                      value: _selectedMahasiswaId,
                      decoration: const InputDecoration(
                        labelText: 'Mahasiswa',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                      items: state.mahasiswaList.map((m) {
                        return DropdownMenuItem(
                          value: m.mahasiswaId,
                          child: Text('${m.namaMahasiswa} (${m.nim})'),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _selectedMahasiswaId = value),
                      validator: (value) => value == null ? 'Pilih Mahasiswa' : null,
                    ),
                    SizedBox(height: 16.h),
                    DropdownButtonFormField<int>(
                      value: _selectedKelasId,
                      decoration: InputDecoration(
                        labelText: 'Kelas',
                        prefixIcon: const Icon(Icons.class_),
                        border: const OutlineInputBorder(),
                        helperText: _selectedTahunAkademikId == null
                            ? 'Pilih Tahun Akademik terlebih dahulu'
                            : null,
                      ),
                      items: state.kelasList
                          .where((k) =>
                              _selectedTahunAkademikId != null &&
                              k.tahunAkademikId == _selectedTahunAkademikId)
                          .map((k) {
                        return DropdownMenuItem(
                          value: k.kelasId,
                          child: Text(k.namaKelas),
                        );
                      }).toList(),
                      onChanged: _selectedTahunAkademikId == null
                          ? null
                          : (value) => setState(() => _selectedKelasId = value),
                      validator: (value) => value == null ? 'Pilih Kelas' : null,
                    ),
                    SizedBox(height: 16.h),
                    DropdownButtonFormField<int>(
                      value: _selectedTahunAkademikId,
                      decoration: const InputDecoration(
                        labelText: 'Tahun Akademik',
                        prefixIcon: Icon(Icons.calendar_today),
                        border: OutlineInputBorder(),
                      ),
                      items: state.tahunAkademikList.map((t) {
                        return DropdownMenuItem(
                          value: t.tahunAkademikId,
                          child: Text('${t.namaTahun} ${t.semester}'),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() {
                        _selectedTahunAkademikId = value;
                        _selectedKelasId = null; // Reset kelas selection
                      }),
                      validator: (value) => value == null ? 'Pilih Tahun Akademik' : null,
                    ),
                    SizedBox(height: 32.h),
                    AppButton(
                      text: 'Simpan',
                      onPressed: state.status == KrsStatus.loading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                context.read<KrsBloc>().add(
                                      CreateKrsEvent(
                                        Krs(
                                          krsId: 0, // Ignored by backend
                                          mahasiswaId: _selectedMahasiswaId!,
                                          kelasId: _selectedKelasId!,
                                          tahunAkademikId: _selectedTahunAkademikId!,
                                          statusPersetujuan: 'Diajukan',
                                          disetujuiOlehDosenPa: false,
                                          waktuPengambilan: DateTime.now().toIso8601String(),
                                        ),
                                      ),
                                    );
                              }
                            },
                      isLoading: state.status == KrsStatus.loading,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
